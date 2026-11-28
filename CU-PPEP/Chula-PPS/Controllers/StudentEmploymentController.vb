Imports System.Data
Imports System.Data.SqlClient

Public Class StudentEmploymentController
    Inherits ApplicationBaseClass

    Private Shared _schemaEnsured As Boolean = False
    Private Shared ReadOnly _schemaLock As New Object()

    Private Sub EnsureSchema()
        If _schemaEnsured Then Exit Sub

        SyncLock _schemaLock
            If _schemaEnsured Then Exit Sub

            Const ddl As String =
                "IF OBJECT_ID('dbo.StudentEmployment', 'U') IS NULL " &
                "BEGIN " &
                "    CREATE TABLE dbo.StudentEmployment (" &
                "        EmploymentId INT IDENTITY(1,1) NOT NULL PRIMARY KEY," &
                "        StudentCode NVARCHAR(30) NOT NULL," &
                "        GraduationYearBe INT NOT NULL," &
                "        EmploymentStatus NVARCHAR(100) NOT NULL," &
                "        JobTitle NVARCHAR(300) NULL," &
                "        JobTitleEn NVARCHAR(300) NULL," &
                "        WorkplaceName NVARCHAR(300) NULL," &
                "        WorkplaceNameEn NVARCHAR(300) NULL," &
                "        WorkplaceType NVARCHAR(100) NULL," &
                "        WorkplaceProvince NVARCHAR(100) NULL," &
                "        StartDate DATE NULL," &
                "        SalaryRange NVARCHAR(100) NULL," &
                "        WorkMatchMajor BIT NULL," &
                "        FurtherStudyDetail NVARCHAR(500) NULL," &
                "        UnemployedReason NVARCHAR(500) NULL," &
                "        SupervisorName NVARCHAR(200) NULL," &
                "        SupervisorEmail NVARCHAR(200) NULL," &
                "        SupervisorPhone NVARCHAR(50) NULL," &
                "        Remark NVARCHAR(1000) NULL," &
                "        SurveyAnswersJson NVARCHAR(MAX) NULL," &
                "        IsSelfConfirmed BIT NOT NULL CONSTRAINT DF_StudentEmployment_IsSelfConfirmed DEFAULT (1)," &
                "        CreatedBy NVARCHAR(50) NULL," &
                "        UpdatedBy NVARCHAR(50) NULL," &
                "        CreatedAt DATETIME2(3) NOT NULL CONSTRAINT DF_StudentEmployment_CreatedAt DEFAULT (SYSUTCDATETIME())," &
                "        UpdatedAt DATETIME2(3) NOT NULL CONSTRAINT DF_StudentEmployment_UpdatedAt DEFAULT (SYSUTCDATETIME())," &
                "        CONSTRAINT UQ_StudentEmployment_StudentCode UNIQUE (StudentCode)" &
                "    );" &
                "    CREATE INDEX IX_StudentEmployment_GradYear ON dbo.StudentEmployment (GraduationYearBe DESC, StudentCode);" &
                "    CREATE INDEX IX_StudentEmployment_UpdatedAt ON dbo.StudentEmployment (UpdatedAt);" &
                "END"

            Try
                Using conn As New SqlConnection(ConnectionString)
                    conn.Open()
                    Using cmd As New SqlCommand(ddl, conn)
                        cmd.ExecuteNonQuery()
                    End Using
                End Using
                _schemaEnsured = True
            Catch
                ' Ignore if DB user lacks DDL permission and table was already provisioned by DBA script
            End Try
        End SyncLock
    End Sub

    Public Function Employment_GetByStudentCode(ByVal studentCode As String) As DataTable
        EnsureSchema()

        Dim dt As New DataTable()
        Const sqlText As String =
            "SELECT " &
            "    e.EmploymentId, " &
            "    e.StudentCode, " &
            "    e.GraduationYearBe, " &
            "    e.EmploymentStatus, " &
            "    ISNULL(e.JobTitle, N'') AS JobTitle, " &
            "    ISNULL(e.JobTitleEn, N'') AS JobTitleEn, " &
            "    ISNULL(e.WorkplaceName, N'') AS WorkplaceName, " &
            "    ISNULL(e.WorkplaceNameEn, N'') AS WorkplaceNameEn, " &
            "    ISNULL(e.WorkplaceType, N'') AS WorkplaceType, " &
            "    ISNULL(e.WorkplaceProvince, N'') AS WorkplaceProvince, " &
            "    e.StartDate, " &
            "    ISNULL(e.SalaryRange, N'') AS SalaryRange, " &
            "    e.WorkMatchMajor, " &
            "    ISNULL(e.FurtherStudyDetail, N'') AS FurtherStudyDetail, " &
            "    ISNULL(e.UnemployedReason, N'') AS UnemployedReason, " &
            "    ISNULL(e.SupervisorName, N'') AS SupervisorName, " &
            "    ISNULL(e.SupervisorEmail, N'') AS SupervisorEmail, " &
            "    ISNULL(e.SupervisorPhone, N'') AS SupervisorPhone, " &
            "    ISNULL(e.Remark, N'') AS Remark, " &
            "    ISNULL(e.SurveyAnswersJson, N'') AS SurveyAnswersJson, " &
            "    e.IsSelfConfirmed, " &
            "    e.CreatedBy, " &
            "    e.UpdatedBy, " &
            "    e.CreatedAt, " &
            "    e.UpdatedAt " &
            "FROM dbo.StudentEmployment AS e " &
            "WHERE e.StudentCode = @StudentCode;"

        Using conn As New SqlConnection(ConnectionString)
            Using cmd As New SqlCommand(sqlText, conn)
                cmd.Parameters.Add("@StudentCode", SqlDbType.NVarChar, 30).Value = If(studentCode, "").Trim()
                Using da As New SqlDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using

        Return dt
    End Function

    Public Function Employment_GetSearch(
        Optional ByVal graduationYearBe As Integer = 0,
        Optional ByVal keyword As String = "") As DataTable

        EnsureSchema()

        Dim dt As New DataTable()
        Const sqlText As String =
            "SELECT " &
            "    e.EmploymentId, " &
            "    e.StudentCode, " &
            "    LTRIM(RTRIM(CONCAT(ISNULL(st.Prefix, N''), ISNULL(st.FirstName, N''), N' ', ISNULL(st.LastName, N'')))) AS StudentName, " &
            "    ISNULL(m.MajorName, N'') AS MajorName, " &
            "    e.GraduationYearBe, " &
            "    e.EmploymentStatus, " &
            "    ISNULL(e.JobTitle, N'') AS JobTitle, " &
            "    ISNULL(e.WorkplaceName, N'') AS WorkplaceName, " &
            "    ISNULL(e.WorkplaceType, N'') AS WorkplaceType, " &
            "    e.UpdatedAt " &
            "FROM dbo.StudentEmployment AS e " &
            "LEFT JOIN dbo.Students AS st ON LTRIM(RTRIM(st.Student_Code)) = e.StudentCode " &
            "LEFT JOIN dbo.Major AS m ON m.MajorID = st.MajorID " &
            "WHERE (@GraduationYearBe = 0 OR e.GraduationYearBe = @GraduationYearBe) " &
            "  AND (" &
            "        @Keyword = N'' " &
            "        OR e.StudentCode LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(e.JobTitle, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(e.WorkplaceName, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(st.FirstName, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(st.LastName, N'') LIKE N'%' + @Keyword + N'%' " &
            "      ) " &
            "ORDER BY e.GraduationYearBe DESC, e.UpdatedAt DESC;"

        Using conn As New SqlConnection(ConnectionString)
            Using cmd As New SqlCommand(sqlText, conn)
                cmd.Parameters.Add("@GraduationYearBe", SqlDbType.Int).Value = graduationYearBe
                cmd.Parameters.Add("@Keyword", SqlDbType.NVarChar, 200).Value = If(keyword, "").Trim()
                Using da As New SqlDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using

        Return dt
    End Function

    Public Function Employment_Save(
        ByVal studentCode As String,
        ByVal graduationYearBe As Integer,
        ByVal employmentStatus As String,
        ByVal jobTitle As String,
        ByVal jobTitleEn As String,
        ByVal workplaceName As String,
        ByVal workplaceNameEn As String,
        ByVal workplaceType As String,
        ByVal workplaceProvince As String,
        ByVal startDate As Nullable(Of Date),
        ByVal salaryRange As String,
        ByVal workMatchMajor As Nullable(Of Boolean),
        ByVal furtherStudyDetail As String,
        ByVal unemployedReason As String,
        ByVal supervisorName As String,
        ByVal supervisorEmail As String,
        ByVal supervisorPhone As String,
        ByVal remark As String,
        ByVal surveyAnswersJson As String,
        ByVal isSelfConfirmed As Boolean,
        ByVal actor As String) As Integer

        EnsureSchema()

        Dim cleanCode As String = If(studentCode, "").Trim()
        If cleanCode = "" Then
            Throw New ArgumentException("StudentCode is required.", "studentCode")
        End If

        Const upsertSql As String =
            "IF EXISTS (SELECT 1 FROM dbo.StudentEmployment WHERE StudentCode = @StudentCode) " &
            "BEGIN " &
            "    UPDATE dbo.StudentEmployment SET " &
            "        GraduationYearBe = @GraduationYearBe, " &
            "        EmploymentStatus = @EmploymentStatus, " &
            "        JobTitle = @JobTitle, " &
            "        JobTitleEn = @JobTitleEn, " &
            "        WorkplaceName = @WorkplaceName, " &
            "        WorkplaceNameEn = @WorkplaceNameEn, " &
            "        WorkplaceType = @WorkplaceType, " &
            "        WorkplaceProvince = @WorkplaceProvince, " &
            "        StartDate = @StartDate, " &
            "        SalaryRange = @SalaryRange, " &
            "        WorkMatchMajor = @WorkMatchMajor, " &
            "        FurtherStudyDetail = @FurtherStudyDetail, " &
            "        UnemployedReason = @UnemployedReason, " &
            "        SupervisorName = @SupervisorName, " &
            "        SupervisorEmail = @SupervisorEmail, " &
            "        SupervisorPhone = @SupervisorPhone, " &
            "        Remark = @Remark, " &
            "        SurveyAnswersJson = @SurveyAnswersJson, " &
            "        IsSelfConfirmed = @IsSelfConfirmed, " &
            "        UpdatedBy = @Actor, " &
            "        UpdatedAt = SYSUTCDATETIME() " &
            "    WHERE StudentCode = @StudentCode; " &
            "    SELECT EmploymentId FROM dbo.StudentEmployment WHERE StudentCode = @StudentCode; " &
            "END " &
            "ELSE " &
            "BEGIN " &
            "    INSERT INTO dbo.StudentEmployment (" &
            "        StudentCode, GraduationYearBe, EmploymentStatus, " &
            "        JobTitle, JobTitleEn, WorkplaceName, WorkplaceNameEn, " &
            "        WorkplaceType, WorkplaceProvince, StartDate, SalaryRange, WorkMatchMajor, " &
            "        FurtherStudyDetail, UnemployedReason, " &
            "        SupervisorName, SupervisorEmail, SupervisorPhone, " &
            "        Remark, SurveyAnswersJson, IsSelfConfirmed, " &
            "        CreatedBy, UpdatedBy, CreatedAt, UpdatedAt" &
            "    ) OUTPUT INSERTED.EmploymentId VALUES (" &
            "        @StudentCode, @GraduationYearBe, @EmploymentStatus, " &
            "        @JobTitle, @JobTitleEn, @WorkplaceName, @WorkplaceNameEn, " &
            "        @WorkplaceType, @WorkplaceProvince, @StartDate, @SalaryRange, @WorkMatchMajor, " &
            "        @FurtherStudyDetail, @UnemployedReason, " &
            "        @SupervisorName, @SupervisorEmail, @SupervisorPhone, " &
            "        @Remark, @SurveyAnswersJson, @IsSelfConfirmed, " &
            "        @Actor, @Actor, SYSUTCDATETIME(), SYSUTCDATETIME()" &
            "    ); " &
            "END"

        Using conn As New SqlConnection(ConnectionString)
            conn.Open()
            Using cmd As New SqlCommand(upsertSql, conn)
                cmd.Parameters.Add("@StudentCode", SqlDbType.NVarChar, 30).Value = cleanCode
                cmd.Parameters.Add("@GraduationYearBe", SqlDbType.Int).Value = graduationYearBe
                cmd.Parameters.Add("@EmploymentStatus", SqlDbType.NVarChar, 100).Value = employmentStatus.Trim()
                cmd.Parameters.Add("@JobTitle", SqlDbType.NVarChar, 300).Value = ToDbValue(jobTitle)
                cmd.Parameters.Add("@JobTitleEn", SqlDbType.NVarChar, 300).Value = ToDbValue(jobTitleEn)
                cmd.Parameters.Add("@WorkplaceName", SqlDbType.NVarChar, 300).Value = ToDbValue(workplaceName)
                cmd.Parameters.Add("@WorkplaceNameEn", SqlDbType.NVarChar, 300).Value = ToDbValue(workplaceNameEn)
                cmd.Parameters.Add("@WorkplaceType", SqlDbType.NVarChar, 100).Value = ToDbValue(workplaceType)
                cmd.Parameters.Add("@WorkplaceProvince", SqlDbType.NVarChar, 100).Value = ToDbValue(workplaceProvince)
                cmd.Parameters.Add("@StartDate", SqlDbType.Date).Value = If(startDate.HasValue, CObj(startDate.Value.Date), DBNull.Value)
                cmd.Parameters.Add("@SalaryRange", SqlDbType.NVarChar, 100).Value = ToDbValue(salaryRange)
                cmd.Parameters.Add("@WorkMatchMajor", SqlDbType.Bit).Value = If(workMatchMajor.HasValue, CObj(workMatchMajor.Value), DBNull.Value)
                cmd.Parameters.Add("@FurtherStudyDetail", SqlDbType.NVarChar, 500).Value = ToDbValue(furtherStudyDetail)
                cmd.Parameters.Add("@UnemployedReason", SqlDbType.NVarChar, 500).Value = ToDbValue(unemployedReason)
                cmd.Parameters.Add("@SupervisorName", SqlDbType.NVarChar, 200).Value = ToDbValue(supervisorName)
                cmd.Parameters.Add("@SupervisorEmail", SqlDbType.NVarChar, 200).Value = ToDbValue(supervisorEmail)
                cmd.Parameters.Add("@SupervisorPhone", SqlDbType.NVarChar, 50).Value = ToDbValue(supervisorPhone)
                cmd.Parameters.Add("@Remark", SqlDbType.NVarChar, 1000).Value = ToDbValue(remark)
                cmd.Parameters.Add("@SurveyAnswersJson", SqlDbType.NVarChar, -1).Value = ToDbValue(surveyAnswersJson)
                cmd.Parameters.Add("@IsSelfConfirmed", SqlDbType.Bit).Value = isSelfConfirmed
                cmd.Parameters.Add("@Actor", SqlDbType.NVarChar, 50).Value = ToDbValue(actor)

                Dim resultObj As Object = cmd.ExecuteScalar()
                If resultObj IsNot Nothing AndAlso Not IsDBNull(resultObj) Then
                    Return Convert.ToInt32(resultObj)
                End If
                Return 0
            End Using
        End Using
    End Function

    Private Shared Function ToDbValue(ByVal value As String) As Object
        If String.IsNullOrWhiteSpace(value) Then
            Return DBNull.Value
        End If
        Return value.Trim()
    End Function
End Class
