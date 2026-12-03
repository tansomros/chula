using System;
using Microsoft.EntityFrameworkCore.Migrations;
using Npgsql.EntityFrameworkCore.PostgreSQL.Metadata;

#nullable disable

namespace Chula.Infrastructure.Data.Migrations
{
    /// <inheritdoc />
    public partial class AddMasterReferenceDataAndCuppepSync : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<int>(
                name: "cuppep_record_id",
                table: "majors",
                type: "integer",
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "last_synced_to_cuppep_at",
                table: "majors",
                type: "timestamp with time zone",
                nullable: true);

            migrationBuilder.AddColumn<int>(
                name: "cuppep_record_id",
                table: "departments",
                type: "integer",
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "last_synced_to_cuppep_at",
                table: "departments",
                type: "timestamp with time zone",
                nullable: true);

            migrationBuilder.AddColumn<int>(
                name: "cuppep_record_id",
                table: "academic_positions",
                type: "integer",
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "last_synced_to_cuppep_at",
                table: "academic_positions",
                type: "timestamp with time zone",
                nullable: true);

            migrationBuilder.CreateTable(
                name: "administrative_positions",
                columns: table => new
                {
                    id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    code = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    name_th = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false),
                    name_en = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false),
                    sort_order = table.Column<int>(type: "integer", nullable: false, defaultValue: 0),
                    is_active = table.Column<bool>(type: "boolean", nullable: false, defaultValue: true),
                    xmin = table.Column<uint>(type: "xid", rowVersion: true, nullable: false),
                    external_id = table.Column<Guid>(type: "uuid", nullable: false),
                    created_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    created_on = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: false),
                    last_modified_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    last_modified = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true),
                    is_deleted = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    deleted_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    deleted_on = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("pk_administrative_positions", x => x.id);
                });

            migrationBuilder.CreateTable(
                name: "prefixes",
                columns: table => new
                {
                    id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    code = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false),
                    name_th = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false),
                    name_en = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false),
                    is_student = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    is_teacher = table.Column<bool>(type: "boolean", nullable: false, defaultValue: true),
                    is_preceptor = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    sort_order = table.Column<int>(type: "integer", nullable: false, defaultValue: 0),
                    is_active = table.Column<bool>(type: "boolean", nullable: false, defaultValue: true),
                    cuppep_record_id = table.Column<int>(type: "integer", nullable: true),
                    last_synced_to_cuppep_at = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true),
                    xmin = table.Column<uint>(type: "xid", rowVersion: true, nullable: false),
                    external_id = table.Column<Guid>(type: "uuid", nullable: false),
                    created_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    created_on = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: false),
                    last_modified_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    last_modified = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true),
                    is_deleted = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    deleted_by = table.Column<string>(type: "character varying(150)", maxLength: 150, nullable: true),
                    deleted_on = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("pk_prefixes", x => x.id);
                });

            migrationBuilder.CreateIndex(
                name: "ix_majors_cuppep_record_id",
                table: "majors",
                column: "cuppep_record_id");

            migrationBuilder.CreateIndex(
                name: "ix_departments_cuppep_record_id",
                table: "departments",
                column: "cuppep_record_id");

            migrationBuilder.CreateIndex(
                name: "ix_academic_positions_cuppep_record_id",
                table: "academic_positions",
                column: "cuppep_record_id");

            migrationBuilder.CreateIndex(
                name: "ix_administrative_positions_code",
                table: "administrative_positions",
                column: "code",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "ix_administrative_positions_external_id",
                table: "administrative_positions",
                column: "external_id",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "ix_prefixes_code",
                table: "prefixes",
                column: "code",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "ix_prefixes_cuppep_record_id",
                table: "prefixes",
                column: "cuppep_record_id");

            migrationBuilder.CreateIndex(
                name: "ix_prefixes_external_id",
                table: "prefixes",
                column: "external_id",
                unique: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "administrative_positions");

            migrationBuilder.DropTable(
                name: "prefixes");

            migrationBuilder.DropIndex(
                name: "ix_majors_cuppep_record_id",
                table: "majors");

            migrationBuilder.DropIndex(
                name: "ix_departments_cuppep_record_id",
                table: "departments");

            migrationBuilder.DropIndex(
                name: "ix_academic_positions_cuppep_record_id",
                table: "academic_positions");

            migrationBuilder.DropColumn(
                name: "cuppep_record_id",
                table: "majors");

            migrationBuilder.DropColumn(
                name: "last_synced_to_cuppep_at",
                table: "majors");

            migrationBuilder.DropColumn(
                name: "cuppep_record_id",
                table: "departments");

            migrationBuilder.DropColumn(
                name: "last_synced_to_cuppep_at",
                table: "departments");

            migrationBuilder.DropColumn(
                name: "cuppep_record_id",
                table: "academic_positions");

            migrationBuilder.DropColumn(
                name: "last_synced_to_cuppep_at",
                table: "academic_positions");
        }
    }
}
