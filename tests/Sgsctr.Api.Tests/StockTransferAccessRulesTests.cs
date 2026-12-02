using Xunit;
using Sgsctr.Api.PharmacyInventory;

namespace Sgsctr.Api.Tests;

public sealed class StockTransferAccessRulesTests
{
    [Fact]
    public void HasAccess_AllowsLocalDevelopmentWithoutAuthentication()
    {
        Assert.True(StockTransferAccessRules.HasAccess(localDevelopmentAccess: true, isAdministrator: false));
    }

    [Fact]
    public void HasAccess_AllowsAdministrator()
    {
        Assert.True(StockTransferAccessRules.HasAccess(localDevelopmentAccess: false, isAdministrator: true));
    }

    [Fact]
    public void HasAccess_DeniesAuthenticatedNonAdministrator()
    {
        Assert.False(StockTransferAccessRules.HasAccess(localDevelopmentAccess: false, isAdministrator: false));
    }
}
