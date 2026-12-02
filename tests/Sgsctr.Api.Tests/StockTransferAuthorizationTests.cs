using System.Net;
using System.Net.Http.Json;
using System.Security.Claims;
using System.Text.Encodings.Web;
using System.Text.Json;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.Routing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Testcontainers.PostgreSql;
using Xunit;

namespace Sgsctr.Api.Tests;

/// <summary>
/// End-to-end HTTP fixture for the pharmacy inventory API. Starts a disposable
/// PostgreSQL 18 container, applies migrations and hosts the real application in
/// memory with a deterministic test authentication scheme. The owner's database,
/// containers and Identity login path are not exercised or modified; Docker must
/// be available.
/// </summary>
public sealed class PharmacyApiFixture : IAsyncLifetime
{
    private const string AdministratorRole = "Administrator";

    private readonly PostgreSqlContainer _container = new PostgreSqlBuilder()
        .WithImage("postgres:18-alpine")
        .Build();
    private WebApplicationFactory<Program>? _factory;

    public HttpClient CreateClient() => _factory!.CreateClient();
    public IServiceProvider Services => _factory!.Services;

    public static HttpClient AsAdministrator(HttpClient client)
    {
        client.DefaultRequestHeaders.Add("X-Test-Role", AdministratorRole);
        return client;
    }

    public static HttpClient AsViewer(HttpClient client)
    {
        client.DefaultRequestHeaders.Add("X-Test-Role", "Viewer");
        return client;
    }

    public async Task InitializeAsync()
    {
        try
        {
            await _container.StartAsync();
        }
        catch (Exception ex)
        {
            throw new InvalidOperationException(
                "Pharmacy API integration tests require an available Docker engine. " +
                "The disposable Testcontainers container could not be started.", ex);
        }

        var keysDirectory = Path.Combine(Path.GetTempPath(), "sgsctr-test-dp-" + Guid.NewGuid().ToString("N"));
        _factory = new WebApplicationFactory<Program>().WithWebHostBuilder(builder =>
        {
            builder.UseEnvironment("Development");
            // UseSetting is applied before the top-level Program reads configuration,
            // unlike ConfigureAppConfiguration which runs after those reads.
            builder.UseSetting("ConnectionStrings:DefaultConnection", _container.GetConnectionString());
            builder.UseSetting("Database:ApplyMigrations", "true");
            builder.UseSetting("Authentication:Enabled", "true");
            builder.UseSetting("DataProtection:KeysDirectory", keysDirectory);
            builder.ConfigureTestServices(services =>
            {
                services.AddAuthentication(TestAuthenticationHandler.SchemeName)
                    .AddScheme<AuthenticationSchemeOptions, TestAuthenticationHandler>(
                        TestAuthenticationHandler.SchemeName, _ => { });
            });
        });

        using var client = _factory.CreateClient();
        using var readiness = await client.GetAsync("/health/ready");
        readiness.EnsureSuccessStatusCode();
    }

    public async Task DisposeAsync()
    {
        if (_factory is not null) await _factory.DisposeAsync();
        await _container.DisposeAsync();
    }
}

/// <summary>
/// Deterministic authentication for HTTP tests. A request is authenticated only when
/// it carries an X-Test-Role header; no header yields an anonymous request.
/// </summary>
public sealed class TestAuthenticationHandler : AuthenticationHandler<AuthenticationSchemeOptions>
{
    public const string SchemeName = "SgsctrTest";

    public TestAuthenticationHandler(
        IOptionsMonitor<AuthenticationSchemeOptions> options,
        ILoggerFactory logger,
        UrlEncoder encoder)
        : base(options, logger, encoder)
    {
    }

    protected override Task<AuthenticateResult> HandleAuthenticateAsync()
    {
        if (!Request.Headers.TryGetValue("X-Test-Role", out var role) || string.IsNullOrWhiteSpace(role))
            return Task.FromResult(AuthenticateResult.NoResult());

        var claims = new[]
        {
            new Claim(ClaimTypes.NameIdentifier, "test-subject"),
            new Claim(ClaimTypes.Name, "test-subject"),
            new Claim(ClaimTypes.Role, role.ToString())
        };
        var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, SchemeName));
        return Task.FromResult(AuthenticateResult.Success(new AuthenticationTicket(principal, SchemeName)));
    }
}

public sealed class StockTransferHttpTests : IClassFixture<PharmacyApiFixture>
{
    private readonly PharmacyApiFixture _fixture;

    public StockTransferHttpTests(PharmacyApiFixture fixture) => _fixture = fixture;

    [Fact]
    public void IdentityCredentialEndpoints_AreAnonymous_WhileProtectedEndpoints_AreNot()
    {
        var endpoints = _fixture.Services.GetRequiredService<EndpointDataSource>()
            .Endpoints.OfType<RouteEndpoint>().ToArray();

        foreach (var path in new[]
        {
            "/api/v1/auth/login",
            "/api/v1/auth/register",
            "/api/v1/auth/refresh",
            "/api/v1/auth/confirmEmail",
            "/api/v1/auth/resendConfirmationEmail",
            "/api/v1/auth/forgotPassword",
            "/api/v1/auth/resetPassword"
        })
        {
            var endpoint = endpoints.Single(e => e.RoutePattern.RawText == path);
            Assert.Contains(endpoint.Metadata, m => m is AllowAnonymousAttribute);
        }

        var me = endpoints.Single(e => e.RoutePattern.RawText == "/api/v1/auth/me");
        Assert.DoesNotContain(me.Metadata, m => m is AllowAnonymousAttribute);

        var manage = endpoints.Where(e => e.RoutePattern.RawText == "/api/v1/auth/manage/info").ToArray();
        Assert.NotEmpty(manage);
        Assert.All(manage, e => Assert.DoesNotContain(e.Metadata, m => m is AllowAnonymousAttribute));
    }

    [Fact]
    public async Task Anonymous_ListTransfers_IsRejected()
    {
        using var client = _fixture.CreateClient();

        var response = await client.GetAsync("/api/v1/pharmacy/inventory/stock-transfers");

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task NonAdministrator_ListTransfers_IsForbidden()
    {
        using var client = PharmacyApiFixture.AsViewer(_fixture.CreateClient());

        var response = await client.GetAsync("/api/v1/pharmacy/inventory/stock-transfers");

        Assert.Equal(HttpStatusCode.Forbidden, response.StatusCode);
    }

    [Fact]
    public async Task Administrator_ListTransfers_ReturnsEmptyPage()
    {
        using var client = PharmacyApiFixture.AsAdministrator(_fixture.CreateClient());

        using var response = await client.GetAsync("/api/v1/pharmacy/inventory/stock-transfers?pageSize=10");

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        using var body = JsonDocument.Parse(await response.Content.ReadAsStringAsync());
        Assert.True(body.RootElement.TryGetProperty("items", out var items));
        Assert.Equal(JsonValueKind.Array, items.ValueKind);
    }

    [Fact]
    public async Task DraftTransfer_CanBeCreatedAndEdited_WithOptimisticConcurrency()
    {
        using var client = PharmacyApiFixture.AsAdministrator(_fixture.CreateClient());
        var (sourceId, destinationId) = await GetPharmacyLocationsAsync(client);
        var (productA, unitA) = await CreateReferenceDataAsync(client, "A");
        var (productB, unitB) = await CreateReferenceDataAsync(client, "B");

        using var created = await client.PostAsJsonAsync("/api/v1/pharmacy/inventory/stock-transfers", new
        {
            sourceLocationId = sourceId,
            destinationLocationId = destinationId,
            reason = "Test replenishment",
            lines = new object[]
            {
                new { productId = productA, unitId = unitA, quantity = 5m, lotNumber = "L-1", expiryDate = (string?)null }
            }
        });
        Assert.Equal(HttpStatusCode.Created, created.StatusCode);
        using var createdBody = JsonDocument.Parse(await created.Content.ReadAsStringAsync());
        var id = createdBody.RootElement.GetProperty("id").GetGuid();
        Assert.Equal(1, createdBody.RootElement.GetProperty("version").GetInt32());

        using var updated = await client.PutAsJsonAsync($"/api/v1/pharmacy/inventory/stock-transfers/{id}", new
        {
            sourceLocationId = sourceId,
            destinationLocationId = destinationId,
            reason = "Test replenishment revised",
            version = 1,
            lines = new object[]
            {
                new { productId = productA, unitId = unitA, quantity = 7m, lotNumber = "L-1", expiryDate = (string?)null },
                new { productId = productB, unitId = unitB, quantity = 2m, lotNumber = (string?)null, expiryDate = (string?)null }
            }
        });
        var updatedText = await updated.Content.ReadAsStringAsync();
        Assert.True(updated.StatusCode == HttpStatusCode.OK, $"update={(int)updated.StatusCode} body={updatedText}");
        using var updatedBody = JsonDocument.Parse(updatedText);
        Assert.Equal(2, updatedBody.RootElement.GetProperty("version").GetInt32());
        Assert.Equal(2, updatedBody.RootElement.GetProperty("lineCount").GetInt32());

        using var stale = await client.PutAsJsonAsync($"/api/v1/pharmacy/inventory/stock-transfers/{id}", new
        {
            sourceLocationId = sourceId,
            destinationLocationId = destinationId,
            reason = "Stale edit",
            version = 1,
            lines = new object[]
            {
                new { productId = productA, unitId = unitA, quantity = 1m, lotNumber = (string?)null, expiryDate = (string?)null }
            }
        });
        Assert.Equal(HttpStatusCode.Conflict, stale.StatusCode);

        using var submitted = await client.PostAsync($"/api/v1/pharmacy/inventory/stock-transfers/{id}/submit", null);
        Assert.Equal(HttpStatusCode.OK, submitted.StatusCode);

        using var editAfterSubmit = await client.PutAsJsonAsync($"/api/v1/pharmacy/inventory/stock-transfers/{id}", new
        {
            sourceLocationId = sourceId,
            destinationLocationId = destinationId,
            reason = "Late edit",
            version = 2,
            lines = new object[]
            {
                new { productId = productA, unitId = unitA, quantity = 1m, lotNumber = (string?)null, expiryDate = (string?)null }
            }
        });
        Assert.Equal(HttpStatusCode.Conflict, editAfterSubmit.StatusCode);
    }

    private static async Task<(Guid SourceId, Guid DestinationId)> GetPharmacyLocationsAsync(HttpClient client)
    {
        var organization = await client.GetFromJsonAsync<OrganizationResponse>("/api/v1/organization");
        var active = organization!.Locations
            .Where(x => x.SectorCode == "PHARMACIES" && x.IsActive)
            .ToArray();
        Assert.True(active.Length >= 2, "The seeded pharmacy location register must expose at least two active sites.");
        return (active[0].Id, active[1].Id);
    }

    private static async Task<(Guid ProductId, Guid UnitId)> CreateReferenceDataAsync(HttpClient client, string suffix)
    {
        using var product = await client.PostAsJsonAsync("/api/v1/pharmacy/catalogue/products",
            new { displayName = $"Transfer test product {suffix}-{Guid.NewGuid():N}" });
        Assert.Equal(HttpStatusCode.Created, product.StatusCode);
        var productBody = await product.Content.ReadFromJsonAsync<ProductResponse>();
        Assert.NotNull(productBody);

        using var unit = await client.PostAsJsonAsync("/api/v1/pharmacy/catalogue/units",
            new { code = $"TU{suffix}{Guid.NewGuid():N}"[..10], name = $"Test unit {suffix}" });
        Assert.Equal(HttpStatusCode.Created, unit.StatusCode);
        var unitBody = await unit.Content.ReadFromJsonAsync<UnitResponse>();
        Assert.NotNull(unitBody);

        return (productBody!.Id, unitBody!.Id);
    }

    private sealed record OrganizationResponse(List<LocationResponse> Locations);
    private sealed record LocationResponse(Guid Id, string Code, string Name, string SectorCode, string LocationType, string? Notes, string RecordStatus, bool IsActive, DateTimeOffset UpdatedAtUtc);
    private sealed record ProductResponse(Guid Id, string DisplayName, string Status, int Version, DateTimeOffset CreatedAtUtc, DateTimeOffset UpdatedAtUtc);
    private sealed record UnitResponse(Guid Id, string Code, string Name, string? Symbol);
}
