using System.Net;
using System.Security.Claims;
using System.Text.Encodings.Web;
using System.Text.Json;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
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
                services.AddAuthentication(TestAuthenticationHandler.Scheme)
                    .AddScheme<AuthenticationSchemeOptions, TestAuthenticationHandler>(
                        TestAuthenticationHandler.Scheme, _ => { });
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
    public const string Scheme = "SgsctrTest";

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
        var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, Scheme));
        return Task.FromResult(AuthenticateResult.Success(new AuthenticationTicket(principal, Scheme)));
    }
}

public sealed class StockTransferAuthorizationTests : IClassFixture<PharmacyApiFixture>
{
    private readonly PharmacyApiFixture _fixture;

    public StockTransferAuthorizationTests(PharmacyApiFixture fixture) => _fixture = fixture;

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
        Assert.Empty(items.EnumerateArray());
    }
}
