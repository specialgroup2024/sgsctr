using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Sgsctr.Api.Migrations.AppDb
{
    /// <inheritdoc />
    public partial class StockTransferRequestVersion : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<int>(
                name: "Version",
                table: "StockTransferRequests",
                type: "integer",
                nullable: false,
                defaultValue: 1);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Version",
                table: "StockTransferRequests");
        }
    }
}
