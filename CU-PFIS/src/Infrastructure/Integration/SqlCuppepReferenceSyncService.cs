using Chula.Application.Common.Interfaces;
using Chula.Domain.Entities.ReferenceData;
using Dapper;
using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;

namespace Chula.Infrastructure.Integration;

/// <summary>
/// Direct MS SQL Server adapter implementing <see cref="ICuppepReferenceSyncService"/>.
/// Performs safe, non-destructive idempotent upserts of master reference data from CU-PFIS
/// into CU-PPEP legacy tables (dbo.Prefixs, dbo.Departments, dbo.Major, dbo.Positions).
/// </summary>
public sealed class SqlCuppepReferenceSyncService : ICuppepReferenceSyncService
{
    private readonly IConfiguration _configuration;
    private readonly CuppepIntegrationOptions _options;
    private readonly ILogger<SqlCuppepReferenceSyncService> _logger;

    public SqlCuppepReferenceSyncService(
        IConfiguration configuration,
        IOptions<CuppepIntegrationOptions> options,
        ILogger<SqlCuppepReferenceSyncService> logger)
    {
        _configuration = configuration;
        _options = options.Value;
        _logger = logger;
    }

    public async Task<CuppepMasterSyncItemResult> SyncPrefixAsync(
        Prefix entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        var connectionString = ResolveConnectionString();
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            return NotConfigured(entity.CuppepRecordId);
        }

        var commandTimeout = ResolveTimeout();
        var isActiveInt = entity.IsActive && !entity.IsDeleted ? 1 : 0;
        var isStudentYn = entity.IsStudent ? "Y" : "N";
        var isTeacherYn = entity.IsTeacher ? "Y" : "N";
        var isPreceptorYn = entity.IsPreceptor ? "Y" : "N";
        var safeActor = Truncate(string.IsNullOrWhiteSpace(actor) ? "CU-PFIS" : actor.Trim(), 50);

        try
        {
            await using var connection = new SqlConnection(connectionString);
            await connection.OpenAsync(cancellationToken);

            var matchedId = await FindPrefixIdAsync(connection, entity, commandTimeout, cancellationToken);
            if (matchedId.HasValue)
            {
                const string updateSql = """
                    UPDATE dbo.Prefixs
                    SET PrefixName  = @NameTh,
                        isStudent   = @IsStudent,
                        isTeacher   = @IsTeacher,
                        isPreceptor = @IsPreceptor,
                        isActive    = @IsActive,
                        MUSER       = @Actor,
                        MWHEN       = GETDATE()
                    WHERE PrefixID = @Id;
                    """;

                await connection.ExecuteAsync(new CommandDefinition(
                    updateSql,
                    new
                    {
                        Id = matchedId.Value,
                        NameTh = Truncate(entity.NameTh, 100),
                        IsStudent = isStudentYn,
                        IsTeacher = isTeacherYn,
                        IsPreceptor = isPreceptorYn,
                        IsActive = isActiveInt,
                        Actor = safeActor
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));

                return new CuppepMasterSyncItemResult(true, matchedId.Value, "Updated");
            }

            var isIdentity = await IsIdentityColumnAsync(connection, "dbo.Prefixs", "PrefixID", commandTimeout, cancellationToken);
            int insertedId;
            if (isIdentity)
            {
                const string insertIdentitySql = """
                    INSERT INTO dbo.Prefixs (PrefixName, isStudent, isTeacher, isPreceptor, isActive, CUSER, CWHEN, MUSER, MWHEN)
                    VALUES (@NameTh, @IsStudent, @IsTeacher, @IsPreceptor, @IsActive, @Actor, GETDATE(), @Actor, GETDATE());
                    SELECT CAST(SCOPE_IDENTITY() AS INT);
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertIdentitySql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 100),
                        IsStudent = isStudentYn,
                        IsTeacher = isTeacherYn,
                        IsPreceptor = isPreceptorYn,
                        IsActive = isActiveInt,
                        Actor = safeActor
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }
            else
            {
                const string insertManualSql = """
                    DECLARE @NextId INT = ISNULL((SELECT MAX(PrefixID) FROM dbo.Prefixs), 0) + 1;
                    INSERT INTO dbo.Prefixs (PrefixID, PrefixName, isStudent, isTeacher, isPreceptor, isActive, CUSER, CWHEN, MUSER, MWHEN)
                    VALUES (@NextId, @NameTh, @IsStudent, @IsTeacher, @IsPreceptor, @IsActive, @Actor, GETDATE(), @Actor, GETDATE());
                    SELECT @NextId;
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertManualSql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 100),
                        IsStudent = isStudentYn,
                        IsTeacher = isTeacherYn,
                        IsPreceptor = isPreceptorYn,
                        IsActive = isActiveInt,
                        Actor = safeActor
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }

            return new CuppepMasterSyncItemResult(true, insertedId, "Inserted");
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "Best-effort sync of Prefix {Code} to CU-PPEP dbo.Prefixs failed.", entity.Code);
            return new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", ex.Message);
        }
    }

    public async Task<CuppepMasterSyncItemResult> SyncDepartmentAsync(
        Department entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        var connectionString = ResolveConnectionString();
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            return NotConfigured(entity.CuppepRecordId);
        }

        var commandTimeout = ResolveTimeout();
        var statusFlag = entity.IsActive && !entity.IsDeleted ? "A" : "I";

        try
        {
            await using var connection = new SqlConnection(connectionString);
            await connection.OpenAsync(cancellationToken);

            var matchedId = await FindDepartmentIdAsync(connection, entity, commandTimeout, cancellationToken);
            if (matchedId.HasValue)
            {
                const string updateSql = """
                    UPDATE dbo.Departments
                    SET DepartmentName = @NameTh,
                        StatusFlag     = @StatusFlag
                    WHERE DepartmentUID = @Id;
                    """;

                await connection.ExecuteAsync(new CommandDefinition(
                    updateSql,
                    new
                    {
                        Id = matchedId.Value,
                        NameTh = Truncate(entity.NameTh, 200),
                        StatusFlag = statusFlag
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));

                return new CuppepMasterSyncItemResult(true, matchedId.Value, "Updated");
            }

            var isIdentity = await IsIdentityColumnAsync(connection, "dbo.Departments", "DepartmentUID", commandTimeout, cancellationToken);
            int insertedId;
            if (isIdentity)
            {
                const string insertIdentitySql = """
                    INSERT INTO dbo.Departments (DepartmentName, StatusFlag)
                    VALUES (@NameTh, @StatusFlag);
                    SELECT CAST(SCOPE_IDENTITY() AS INT);
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertIdentitySql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 200),
                        StatusFlag = statusFlag
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }
            else
            {
                const string insertManualSql = """
                    DECLARE @NextId INT = ISNULL((SELECT MAX(DepartmentUID) FROM dbo.Departments), 0) + 1;
                    INSERT INTO dbo.Departments (DepartmentUID, DepartmentName, StatusFlag)
                    VALUES (@NextId, @NameTh, @StatusFlag);
                    SELECT @NextId;
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertManualSql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 200),
                        StatusFlag = statusFlag
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }

            return new CuppepMasterSyncItemResult(true, insertedId, "Inserted");
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "Best-effort sync of Department {Code} to CU-PPEP dbo.Departments failed.", entity.Code);
            return new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", ex.Message);
        }
    }

    public async Task<CuppepMasterSyncItemResult> SyncMajorAsync(
        Major entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        var connectionString = ResolveConnectionString();
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            return NotConfigured(entity.CuppepRecordId);
        }

        var commandTimeout = ResolveTimeout();

        try
        {
            await using var connection = new SqlConnection(connectionString);
            await connection.OpenAsync(cancellationToken);

            var matchedId = await FindMajorIdAsync(connection, entity, commandTimeout, cancellationToken);
            if (matchedId.HasValue)
            {
                const string updateSql = """
                    UPDATE dbo.Major
                    SET MajorName   = @NameTh,
                        MajorNameEN = @NameEn,
                        AliasName   = @Code
                    WHERE MajorID = @Id;
                    """;

                await connection.ExecuteAsync(new CommandDefinition(
                    updateSql,
                    new
                    {
                        Id = matchedId.Value,
                        NameTh = Truncate(entity.NameTh, 200),
                        NameEn = Truncate(entity.NameEn, 200),
                        Code = Truncate(entity.Code, 50)
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));

                return new CuppepMasterSyncItemResult(true, matchedId.Value, "Updated");
            }

            var isIdentity = await IsIdentityColumnAsync(connection, "dbo.Major", "MajorID", commandTimeout, cancellationToken);
            int insertedId;
            if (isIdentity)
            {
                const string insertIdentitySql = """
                    INSERT INTO dbo.Major (MajorName, MajorNameEN, AliasName)
                    VALUES (@NameTh, @NameEn, @Code);
                    SELECT CAST(SCOPE_IDENTITY() AS INT);
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertIdentitySql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 200),
                        NameEn = Truncate(entity.NameEn, 200),
                        Code = Truncate(entity.Code, 50)
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }
            else
            {
                const string insertManualSql = """
                    DECLARE @NextId INT = ISNULL((SELECT MAX(MajorID) FROM dbo.Major), 0) + 1;
                    INSERT INTO dbo.Major (MajorID, MajorName, MajorNameEN, AliasName)
                    VALUES (@NextId, @NameTh, @NameEn, @Code);
                    SELECT @NextId;
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertManualSql,
                    new
                    {
                        NameTh = Truncate(entity.NameTh, 200),
                        NameEn = Truncate(entity.NameEn, 200),
                        Code = Truncate(entity.Code, 50)
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }

            return new CuppepMasterSyncItemResult(true, insertedId, "Inserted");
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "Best-effort sync of Major {Code} to CU-PPEP dbo.Major failed.", entity.Code);
            return new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", ex.Message);
        }
    }

    public async Task<CuppepMasterSyncItemResult> SyncAcademicPositionAsync(
        AcademicPosition entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        var connectionString = ResolveConnectionString();
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            return NotConfigured(entity.CuppepRecordId);
        }

        var commandTimeout = ResolveTimeout();
        var isActiveInt = entity.IsActive && !entity.IsDeleted ? 1 : 0;

        try
        {
            await using var connection = new SqlConnection(connectionString);
            await connection.OpenAsync(cancellationToken);

            var matchedId = await FindPositionIdAsync(connection, entity, commandTimeout, cancellationToken);
            if (matchedId.HasValue)
            {
                const string updateSql = """
                    UPDATE dbo.Positions
                    SET PositionName = @TitleTh,
                        isActive     = @IsActive,
                        OrderSort    = @SortOrder
                    WHERE PositionID = @Id;
                    """;

                await connection.ExecuteAsync(new CommandDefinition(
                    updateSql,
                    new
                    {
                        Id = matchedId.Value,
                        TitleTh = Truncate(entity.TitleTh, 150),
                        IsActive = isActiveInt,
                        SortOrder = entity.SortOrder
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));

                return new CuppepMasterSyncItemResult(true, matchedId.Value, "Updated");
            }

            var isIdentity = await IsIdentityColumnAsync(connection, "dbo.Positions", "PositionID", commandTimeout, cancellationToken);
            int insertedId;
            if (isIdentity)
            {
                const string insertIdentitySql = """
                    INSERT INTO dbo.Positions (PositionName, isActive, OrderSort)
                    VALUES (@TitleTh, @IsActive, @SortOrder);
                    SELECT CAST(SCOPE_IDENTITY() AS INT);
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertIdentitySql,
                    new
                    {
                        TitleTh = Truncate(entity.TitleTh, 150),
                        IsActive = isActiveInt,
                        SortOrder = entity.SortOrder
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }
            else
            {
                const string insertManualSql = """
                    DECLARE @NextId INT = ISNULL((SELECT MAX(PositionID) FROM dbo.Positions), 0) + 1;
                    INSERT INTO dbo.Positions (PositionID, PositionName, isActive, OrderSort)
                    VALUES (@NextId, @TitleTh, @IsActive, @SortOrder);
                    SELECT @NextId;
                    """;

                insertedId = await connection.ExecuteScalarAsync<int>(new CommandDefinition(
                    insertManualSql,
                    new
                    {
                        TitleTh = Truncate(entity.TitleTh, 150),
                        IsActive = isActiveInt,
                        SortOrder = entity.SortOrder
                    },
                    commandTimeout: commandTimeout,
                    cancellationToken: cancellationToken));
            }

            return new CuppepMasterSyncItemResult(true, insertedId, "Inserted");
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "Best-effort sync of AcademicPosition {Code} to CU-PPEP dbo.Positions failed.", entity.Code);
            return new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", ex.Message);
        }
    }

    private static async Task<int?> FindPrefixIdAsync(
        SqlConnection connection,
        Prefix entity,
        int commandTimeout,
        CancellationToken cancellationToken)
    {
        if (entity.CuppepRecordId.HasValue)
        {
            var byId = await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
                "SELECT PrefixID FROM dbo.Prefixs WHERE PrefixID = @Id;",
                new { Id = entity.CuppepRecordId.Value },
                commandTimeout: commandTimeout,
                cancellationToken: cancellationToken));
            if (byId.HasValue)
            {
                return byId;
            }
        }

        return await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
            "SELECT TOP 1 PrefixID FROM dbo.Prefixs WHERE LTRIM(RTRIM(PrefixName)) = @NameTh ORDER BY PrefixID ASC;",
            new { NameTh = entity.NameTh.Trim() },
            commandTimeout: commandTimeout,
            cancellationToken: cancellationToken));
    }

    private static async Task<int?> FindDepartmentIdAsync(
        SqlConnection connection,
        Department entity,
        int commandTimeout,
        CancellationToken cancellationToken)
    {
        if (entity.CuppepRecordId.HasValue)
        {
            var byId = await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
                "SELECT DepartmentUID FROM dbo.Departments WHERE DepartmentUID = @Id;",
                new { Id = entity.CuppepRecordId.Value },
                commandTimeout: commandTimeout,
                cancellationToken: cancellationToken));
            if (byId.HasValue)
            {
                return byId;
            }
        }

        return await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
            "SELECT TOP 1 DepartmentUID FROM dbo.Departments WHERE LTRIM(RTRIM(DepartmentName)) = @NameTh ORDER BY DepartmentUID ASC;",
            new { NameTh = entity.NameTh.Trim() },
            commandTimeout: commandTimeout,
            cancellationToken: cancellationToken));
    }

    private static async Task<int?> FindMajorIdAsync(
        SqlConnection connection,
        Major entity,
        int commandTimeout,
        CancellationToken cancellationToken)
    {
        if (entity.CuppepRecordId.HasValue)
        {
            var byId = await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
                "SELECT MajorID FROM dbo.Major WHERE MajorID = @Id;",
                new { Id = entity.CuppepRecordId.Value },
                commandTimeout: commandTimeout,
                cancellationToken: cancellationToken));
            if (byId.HasValue)
            {
                return byId;
            }
        }

        return await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
            """
            SELECT TOP 1 MajorID
            FROM dbo.Major
            WHERE UPPER(LTRIM(RTRIM(ISNULL(AliasName, N'')))) = @Code
               OR LTRIM(RTRIM(ISNULL(MajorName, N''))) = @NameTh
               OR LTRIM(RTRIM(ISNULL(MajorNameEN, N''))) = @NameEn
            ORDER BY MajorID ASC;
            """,
            new
            {
                Code = entity.Code.Trim().ToUpperInvariant(),
                NameTh = entity.NameTh.Trim(),
                NameEn = entity.NameEn.Trim()
            },
            commandTimeout: commandTimeout,
            cancellationToken: cancellationToken));
    }

    private static async Task<int?> FindPositionIdAsync(
        SqlConnection connection,
        AcademicPosition entity,
        int commandTimeout,
        CancellationToken cancellationToken)
    {
        if (entity.CuppepRecordId.HasValue)
        {
            var byId = await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
                "SELECT PositionID FROM dbo.Positions WHERE PositionID = @Id;",
                new { Id = entity.CuppepRecordId.Value },
                commandTimeout: commandTimeout,
                cancellationToken: cancellationToken));
            if (byId.HasValue)
            {
                return byId;
            }
        }

        return await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
            """
            SELECT TOP 1 PositionID
            FROM dbo.Positions
            WHERE LTRIM(RTRIM(PositionName)) = @TitleTh
               OR LTRIM(RTRIM(PositionName)) = @ShortTitleTh
            ORDER BY PositionID ASC;
            """,
            new
            {
                TitleTh = entity.TitleTh.Trim(),
                ShortTitleTh = entity.ShortTitleTh.Trim()
            },
            commandTimeout: commandTimeout,
            cancellationToken: cancellationToken));
    }

    private static async Task<bool> IsIdentityColumnAsync(
        SqlConnection connection,
        string tableName,
        string columnName,
        int commandTimeout,
        CancellationToken cancellationToken)
    {
        var result = await connection.ExecuteScalarAsync<int?>(new CommandDefinition(
            "SELECT COLUMNPROPERTY(OBJECT_ID(@TableName), @ColumnName, 'IsIdentity');",
            new { TableName = tableName, ColumnName = columnName },
            commandTimeout: commandTimeout,
            cancellationToken: cancellationToken));

        return result == 1;
    }

    private string? ResolveConnectionString()
    {
        var key = string.IsNullOrWhiteSpace(_options.ConnectionStringName)
            ? "CuppepSqlServer"
            : _options.ConnectionStringName.Trim();

        return _configuration.GetConnectionString(key);
    }

    private int ResolveTimeout() => Math.Clamp(_options.CommandTimeoutSeconds, 5, 300);

    private CuppepMasterSyncItemResult NotConfigured(int? existingId) =>
        new(false, existingId, "Skipped", $"ConnectionStrings:{_options.ConnectionStringName} is not configured.");

    private static string Truncate(string value, int maxLength) =>
        value.Length <= maxLength ? value : value[..maxLength];
}
