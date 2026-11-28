Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient

Public Class StudentSeniorProjectController
    Inherits ApplicationBaseClass

    Private Shared _schemaEnsured As Boolean = False
    Private Shared ReadOnly _schemaLock As New Object()

    Private Sub EnsureSchema()
        If _schemaEnsured Then Exit Sub

        SyncLock _schemaLock
            If _schemaEnsured Then Exit Sub

            Const ddl As String =
                "IF OBJECT_ID('dbo.StudentSeniorProjects', 'U') IS NULL " &
                "BEGIN " &
                "    CREATE TABLE dbo.StudentSeniorProjects (" &
                "        SeniorProjectId INT IDENTITY(1,1) NOT NULL PRIMARY KEY," &
                "        StudentCode NVARCHAR(30) NOT NULL," &
                "        AcademicYearBe INT NULL," &
                "        AdvisorPersonId INT NULL," &
                "        CoAdvisorPersonId INT NULL," &
                "        ProjectType NVARCHAR(50) NULL," &
                "        GroupMembers NVARCHAR(1000) NULL," &
                "        TitleTh NVARCHAR(500) NOT NULL," &
                "        TitleEn NVARCHAR(500) NOT NULL," &
                "        Remark NVARCHAR(1000) NULL," &
                "        IsSelfConfirmed BIT NOT NULL CONSTRAINT DF_StudentSeniorProjects_IsSelfConfirmed DEFAULT (1)," &
                "        CreatedBy NVARCHAR(50) NULL," &
                "        UpdatedBy NVARCHAR(50) NULL," &
                "        CreatedAt DATETIME2(3) NOT NULL CONSTRAINT DF_StudentSeniorProjects_CreatedAt DEFAULT (SYSUTCDATETIME())," &
                "        UpdatedAt DATETIME2(3) NOT NULL CONSTRAINT DF_StudentSeniorProjects_UpdatedAt DEFAULT (SYSUTCDATETIME())," &
                "        CONSTRAINT UQ_StudentSeniorProjects_StudentCode UNIQUE (StudentCode)" &
                "    );" &
                "    CREATE INDEX IX_StudentSeniorProjects_AcademicYear ON dbo.StudentSeniorProjects (AcademicYearBe DESC, StudentCode);" &
                "    CREATE INDEX IX_StudentSeniorProjects_Advisor ON dbo.StudentSeniorProjects (AdvisorPersonId);" &
                "    CREATE INDEX IX_StudentSeniorProjects_UpdatedAt ON dbo.StudentSeniorProjects (UpdatedAt);" &
                "END; " &
                "IF OBJECT_ID('dbo.StudentSeniorProjectCoAdvisors', 'U') IS NULL " &
                "BEGIN " &
                "    CREATE TABLE dbo.StudentSeniorProjectCoAdvisors (" &
                "        CoAdvisorMapId INT IDENTITY(1,1) NOT NULL PRIMARY KEY," &
                "        SeniorProjectId INT NOT NULL," &
                "        PersonId INT NOT NULL," &
                "        SortOrder INT NOT NULL CONSTRAINT DF_StudentSeniorProjectCoAdvisors_SortOrder DEFAULT (1)," &
                "        CreatedAt DATETIME2(3) NOT NULL CONSTRAINT DF_StudentSeniorProjectCoAdvisors_CreatedAt DEFAULT (SYSUTCDATETIME())," &
                "        CONSTRAINT FK_StudentSeniorProjectCoAdvisors_Project FOREIGN KEY (SeniorProjectId) REFERENCES dbo.StudentSeniorProjects(SeniorProjectId) ON DELETE CASCADE," &
                "        CONSTRAINT UQ_StudentSeniorProjectCoAdvisors_Project_Person UNIQUE (SeniorProjectId, PersonId)" &
                "    );" &
                "    CREATE INDEX IX_StudentSeniorProjectCoAdvisors_PersonId ON dbo.StudentSeniorProjectCoAdvisors (PersonId);" &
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

    Public Function SeniorProject_GetByStudentCode(ByVal studentCode As String) As DataTable
        EnsureSchema()

        Dim dt As New DataTable()
        Const sqlText As String =
            "SELECT " &
            "    sp.SeniorProjectId, " &
            "    sp.StudentCode, " &
            "    sp.AcademicYearBe, " &
            "    sp.AdvisorPersonId, " &
            "    LTRIM(RTRIM(CONCAT(ISNULL(px1.PrefixName, N''), N' ', ISNULL(p1.FirstName, N''), N' ', ISNULL(p1.LastName, N'')))) AS AdvisorName, " &
            "    sp.CoAdvisorPersonId, " &
            "    LTRIM(RTRIM(CONCAT(ISNULL(px2.PrefixName, N''), N' ', ISNULL(p2.FirstName, N''), N' ', ISNULL(p2.LastName, N'')))) AS CoAdvisorName, " &
            "    ISNULL(sp.ProjectType, N'รายบุคคล') AS ProjectType, " &
            "    ISNULL(sp.GroupMembers, N'') AS GroupMembers, " &
            "    sp.TitleTh, " &
            "    sp.TitleEn, " &
            "    ISNULL(sp.Remark, N'') AS Remark, " &
            "    sp.IsSelfConfirmed, " &
            "    sp.CreatedBy, " &
            "    sp.UpdatedBy, " &
            "    sp.CreatedAt, " &
            "    sp.UpdatedAt " &
            "FROM dbo.StudentSeniorProjects AS sp " &
            "LEFT JOIN dbo.Persons AS p1 ON p1.PersonID = sp.AdvisorPersonId " &
            "LEFT JOIN dbo.Prefixs AS px1 ON px1.PrefixID = p1.PrefixID " &
            "LEFT JOIN dbo.Persons AS p2 ON p2.PersonID = sp.CoAdvisorPersonId " &
            "LEFT JOIN dbo.Prefixs AS px2 ON px2.PrefixID = p2.PrefixID " &
            "WHERE sp.StudentCode = @StudentCode;"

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

    Public Function SeniorProject_GetCoAdvisorIds(ByVal seniorProjectId As Integer) As List(Of Integer)
        EnsureSchema()

        Dim ids As New List(Of Integer)()
        If seniorProjectId <= 0 Then Return ids

        Const sqlText As String =
            "SELECT PersonId " &
            "FROM dbo.StudentSeniorProjectCoAdvisors " &
            "WHERE SeniorProjectId = @SeniorProjectId " &
            "ORDER BY SortOrder ASC, CoAdvisorMapId ASC;"

        Using conn As New SqlConnection(ConnectionString)
            conn.Open()
            Using cmd As New SqlCommand(sqlText, conn)
                cmd.Parameters.Add("@SeniorProjectId", SqlDbType.Int).Value = seniorProjectId
                Using rdr As SqlDataReader = cmd.ExecuteReader()
                    While rdr.Read()
                        If Not rdr.IsDBNull(0) Then
                            ids.Add(rdr.GetInt32(0))
                        End If
                    End While
                End Using
            End Using
        End Using

        Return ids
    End Function

    Public Function SeniorProject_GetSearch(
        Optional ByVal academicYearBe As Integer = 0,
        Optional ByVal keyword As String = "") As DataTable

        EnsureSchema()

        Dim dt As New DataTable()
        Const sqlText As String =
            "SELECT " &
            "    sp.SeniorProjectId, " &
            "    sp.StudentCode, " &
            "    LTRIM(RTRIM(CONCAT(ISNULL(st.Prefix, N''), ISNULL(st.FirstName, N''), N' ', ISNULL(st.LastName, N'')))) AS StudentName, " &
            "    ISNULL(m.MajorName, N'') AS MajorName, " &
            "    sp.AcademicYearBe, " &
            "    sp.AdvisorPersonId, " &
            "    LTRIM(RTRIM(CONCAT(ISNULL(px1.PrefixName, N''), N' ', ISNULL(p1.FirstName, N''), N' ', ISNULL(p1.LastName, N'')))) AS AdvisorName, " &
            "    ISNULL(STUFF((" &
            "        SELECT N', ' + LTRIM(RTRIM(CONCAT(ISNULL(pxc.PrefixName, N''), N' ', ISNULL(pc.FirstName, N''), N' ', ISNULL(pc.LastName, N'')))) " &
            "        FROM dbo.StudentSeniorProjectCoAdvisors AS ca " &
            "        INNER JOIN dbo.Persons AS pc ON pc.PersonID = ca.PersonId " &
            "        LEFT JOIN dbo.Prefixs AS pxc ON pxc.PrefixID = pc.PrefixID " &
            "        WHERE ca.SeniorProjectId = sp.SeniorProjectId " &
            "        ORDER BY ca.SortOrder ASC, ca.CoAdvisorMapId ASC " &
            "        FOR XML PATH(''), TYPE" &
            "    ).value('.', 'NVARCHAR(MAX)'), 1, 2, N''), N'') AS CoAdvisorNames, " &
            "    ISNULL(sp.ProjectType, N'รายบุคคล') AS ProjectType, " &
            "    sp.TitleTh, " &
            "    sp.TitleEn, " &
            "    sp.UpdatedAt " &
            "FROM dbo.StudentSeniorProjects AS sp " &
            "LEFT JOIN dbo.Students AS st ON LTRIM(RTRIM(st.Student_Code)) = sp.StudentCode " &
            "LEFT JOIN dbo.Major AS m ON m.MajorID = st.MajorID " &
            "LEFT JOIN dbo.Persons AS p1 ON p1.PersonID = sp.AdvisorPersonId " &
            "LEFT JOIN dbo.Prefixs AS px1 ON px1.PrefixID = p1.PrefixID " &
            "WHERE (@AcademicYearBe = 0 OR sp.AcademicYearBe = @AcademicYearBe) " &
            "  AND (" &
            "        @Keyword = N'' " &
            "        OR sp.StudentCode LIKE N'%' + @Keyword + N'%' " &
            "        OR sp.TitleTh LIKE N'%' + @Keyword + N'%' " &
            "        OR sp.TitleEn LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(st.FirstName, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(st.LastName, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(p1.FirstName, N'') LIKE N'%' + @Keyword + N'%' " &
            "        OR ISNULL(p1.LastName, N'') LIKE N'%' + @Keyword + N'%' " &
            "      ) " &
            "ORDER BY sp.AcademicYearBe DESC, sp.UpdatedAt DESC;"

        Using conn As New SqlConnection(ConnectionString)
            Using cmd As New SqlCommand(sqlText, conn)
                cmd.Parameters.Add("@AcademicYearBe", SqlDbType.Int).Value = academicYearBe
                cmd.Parameters.Add("@Keyword", SqlDbType.NVarChar, 200).Value = If(keyword, "").Trim()
                Using da As New SqlDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using

        Return dt
    End Function

    ''' <summary>
    ''' Upserts the student's senior project record, replaces 1:N co-advisors, and keeps dbo.Students.SeniorProjectID synchronized.
    ''' </summary>
    Public Function SeniorProject_Save(
        ByVal studentCode As String,
        ByVal academicYearBe As Nullable(Of Integer),
        ByVal advisorPersonId As Integer,
        ByVal coAdvisorPersonIds As IEnumerable(Of Integer),
        ByVal projectType As String,
        ByVal groupMembers As String,
        ByVal titleTh As String,
        ByVal titleEn As String,
        ByVal remark As String,
        ByVal isSelfConfirmed As Boolean,
        ByVal actor As String) As Integer

        EnsureSchema()

        Dim cleanCode As String = If(studentCode, "").Trim()
        If cleanCode = "" Then
            Throw New ArgumentException("StudentCode is required.", "studentCode")
        End If

        ' Deduplicate & filter valid co-advisor IDs (excluding primary advisor)
        Dim distinctCoIds As New List(Of Integer)()
        If coAdvisorPersonIds IsNot Nothing Then
            For Each pid As Integer In coAdvisorPersonIds
                If pid > 0 AndAlso pid <> advisorPersonId AndAlso Not distinctCoIds.Contains(pid) Then
                    distinctCoIds.Add(pid)
                End If
            Next
        End If
        Dim firstCoAdvisorId As Integer = If(distinctCoIds.Count > 0, distinctCoIds(0), 0)

        Using conn As New SqlConnection(ConnectionString)
            conn.Open()
            Using tx As SqlTransaction = conn.BeginTransaction()
                Try
                    Dim projectId As Integer = 0

                    Const upsertSql As String =
                        "IF EXISTS (SELECT 1 FROM dbo.StudentSeniorProjects WHERE StudentCode = @StudentCode) " &
                        "BEGIN " &
                        "    UPDATE dbo.StudentSeniorProjects SET " &
                        "        AcademicYearBe = @AcademicYearBe, " &
                        "        AdvisorPersonId = @AdvisorPersonId, " &
                        "        CoAdvisorPersonId = @CoAdvisorPersonId, " &
                        "        ProjectType = @ProjectType, " &
                        "        GroupMembers = @GroupMembers, " &
                        "        TitleTh = @TitleTh, " &
                        "        TitleEn = @TitleEn, " &
                        "        Remark = @Remark, " &
                        "        IsSelfConfirmed = @IsSelfConfirmed, " &
                        "        UpdatedBy = @Actor, " &
                        "        UpdatedAt = SYSUTCDATETIME() " &
                        "    WHERE StudentCode = @StudentCode; " &
                        "    SELECT SeniorProjectId FROM dbo.StudentSeniorProjects WHERE StudentCode = @StudentCode; " &
                        "END " &
                        "ELSE " &
                        "BEGIN " &
                        "    INSERT INTO dbo.StudentSeniorProjects (" &
                        "        StudentCode, AcademicYearBe, AdvisorPersonId, CoAdvisorPersonId, " &
                        "        ProjectType, GroupMembers, TitleTh, TitleEn, Remark, " &
                        "        IsSelfConfirmed, CreatedBy, UpdatedBy, CreatedAt, UpdatedAt" &
                        "    ) OUTPUT INSERTED.SeniorProjectId VALUES (" &
                        "        @StudentCode, @AcademicYearBe, @AdvisorPersonId, @CoAdvisorPersonId, " &
                        "        @ProjectType, @GroupMembers, @TitleTh, @TitleEn, @Remark, " &
                        "        @IsSelfConfirmed, @Actor, @Actor, SYSUTCDATETIME(), SYSUTCDATETIME()" &
                        "    ); " &
                        "END"

                    Using cmd As New SqlCommand(upsertSql, conn, tx)
                        cmd.Parameters.Add("@StudentCode", SqlDbType.NVarChar, 30).Value = cleanCode
                        cmd.Parameters.Add("@AcademicYearBe", SqlDbType.Int).Value = If(academicYearBe.HasValue AndAlso academicYearBe.Value > 0, CObj(academicYearBe.Value), DBNull.Value)
                        cmd.Parameters.Add("@AdvisorPersonId", SqlDbType.Int).Value = If(advisorPersonId > 0, CObj(advisorPersonId), DBNull.Value)
                        cmd.Parameters.Add("@CoAdvisorPersonId", SqlDbType.Int).Value = If(firstCoAdvisorId > 0, CObj(firstCoAdvisorId), DBNull.Value)
                        cmd.Parameters.Add("@ProjectType", SqlDbType.NVarChar, 50).Value = ToDbValue(projectType)
                        cmd.Parameters.Add("@GroupMembers", SqlDbType.NVarChar, 1000).Value = ToDbValue(groupMembers)
                        cmd.Parameters.Add("@TitleTh", SqlDbType.NVarChar, 500).Value = titleTh.Trim()
                        cmd.Parameters.Add("@TitleEn", SqlDbType.NVarChar, 500).Value = titleEn.Trim()
                        cmd.Parameters.Add("@Remark", SqlDbType.NVarChar, 1000).Value = ToDbValue(remark)
                        cmd.Parameters.Add("@IsSelfConfirmed", SqlDbType.Bit).Value = isSelfConfirmed
                        cmd.Parameters.Add("@Actor", SqlDbType.NVarChar, 50).Value = ToDbValue(actor)

                        Dim resultObj As Object = cmd.ExecuteScalar()
                        If resultObj IsNot Nothing AndAlso Not IsDBNull(resultObj) Then
                            projectId = Convert.ToInt32(resultObj)
                        End If
                    End Using

                    ' Replace 1:N co-advisor mappings
                    If projectId > 0 Then
                        Const delCoSql As String = "DELETE FROM dbo.StudentSeniorProjectCoAdvisors WHERE SeniorProjectId = @SeniorProjectId;"
                        Using cmdDel As New SqlCommand(delCoSql, conn, tx)
                            cmdDel.Parameters.Add("@SeniorProjectId", SqlDbType.Int).Value = projectId
                            cmdDel.ExecuteNonQuery()
                        End Using

                        Const insCoSql As String =
                            "INSERT INTO dbo.StudentSeniorProjectCoAdvisors (SeniorProjectId, PersonId, SortOrder) " &
                            "VALUES (@SeniorProjectId, @PersonId, @SortOrder);"
                        For i As Integer = 0 To distinctCoIds.Count - 1
                            Using cmdIns As New SqlCommand(insCoSql, conn, tx)
                                cmdIns.Parameters.Add("@SeniorProjectId", SqlDbType.Int).Value = projectId
                                cmdIns.Parameters.Add("@PersonId", SqlDbType.Int).Value = distinctCoIds(i)
                                cmdIns.Parameters.Add("@SortOrder", SqlDbType.Int).Value = i + 1
                                cmdIns.ExecuteNonQuery()
                            End Using
                        Next
                    End If

                    ' Keep legacy dbo.Students.SeniorProjectID synchronized so reports and CU-PFIS views remain consistent
                    Const syncStudentSql As String =
                        "UPDATE dbo.Students " &
                        "SET SeniorProjectID = @SeniorProjectID, LastUpdate = GETDATE(), UpdateBy = @Actor " &
                        "WHERE LTRIM(RTRIM(Student_Code)) = @StudentCode;"

                    Using cmdSync As New SqlCommand(syncStudentSql, conn, tx)
                        cmdSync.Parameters.Add("@SeniorProjectID", SqlDbType.Int).Value = If(advisorPersonId > 0, advisorPersonId, 0)
                        cmdSync.Parameters.Add("@Actor", SqlDbType.NVarChar, 50).Value = If(String.IsNullOrWhiteSpace(actor), "", actor.Trim())
                        cmdSync.Parameters.Add("@StudentCode", SqlDbType.NVarChar, 30).Value = cleanCode
                        cmdSync.ExecuteNonQuery()
                    End Using

                    tx.Commit()
                    Return projectId
                Catch
                    tx.Rollback()
                    Throw
                End Try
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
