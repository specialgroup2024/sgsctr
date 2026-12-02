namespace Sgsctr.Api.PharmacyInventory;

/// <summary>
/// Fail-closed access rule for stock-transfer reads and lifecycle commands.
/// Reads were previously open to any authenticated account while writes were
/// Administrator-only. Until an owner-approved, location-scoped permission
/// matrix exists (Q22/Q64), only the local Development authentication-disabled
/// path or the Administrator role may read transfer records.
/// </summary>
public static class StockTransferAccessRules
{
    public static bool HasAccess(bool localDevelopmentAccess, bool isAdministrator) =>
        localDevelopmentAccess || isAdministrator;
}
