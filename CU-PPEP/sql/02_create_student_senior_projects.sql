-- =============================================================================
-- CU-PPEP (chula_pps) Table: StudentSeniorProjects (โครงการปริญญานิพนธ์ของนิสิต)
-- Naming convention: New tables in chula_pps use clean PascalCase domain names (NO PFIS_ prefix).
-- Supports student self-entry in Chula-PPS (req071169.pdf item 3, 7 & 4.2) and incremental sync to CU-PFIS.
-- Note: AdvisorPersonId is kept synchronized with dbo.Students.SeniorProjectID.
-- =============================================================================

IF OBJECT_ID('dbo.StudentSeniorProjects', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.StudentSeniorProjects (
        SeniorProjectId         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        StudentCode             NVARCHAR(30)   NOT NULL,
        AcademicYearBe          INT            NULL,
        AdvisorPersonId         INT            NULL,
        CoAdvisorPersonId       INT            NULL,
        ProjectType             NVARCHAR(50)   NULL,
        GroupMembers            NVARCHAR(1000) NULL,
        TitleTh                 NVARCHAR(500)  NOT NULL,
        TitleEn                 NVARCHAR(500)  NOT NULL,
        Remark                  NVARCHAR(1000) NULL,
        IsSelfConfirmed         BIT            NOT NULL CONSTRAINT DF_StudentSeniorProjects_IsSelfConfirmed DEFAULT (1),
        CreatedBy               NVARCHAR(50)   NULL,
        UpdatedBy               NVARCHAR(50)   NULL,
        CreatedAt               DATETIME2(3)   NOT NULL CONSTRAINT DF_StudentSeniorProjects_CreatedAt DEFAULT (SYSUTCDATETIME()),
        UpdatedAt               DATETIME2(3)   NOT NULL CONSTRAINT DF_StudentSeniorProjects_UpdatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT UQ_StudentSeniorProjects_StudentCode UNIQUE (StudentCode)
    );

    CREATE INDEX IX_StudentSeniorProjects_AcademicYear
        ON dbo.StudentSeniorProjects (AcademicYearBe DESC, StudentCode);

    CREATE INDEX IX_StudentSeniorProjects_Advisor
        ON dbo.StudentSeniorProjects (AdvisorPersonId);

    CREATE INDEX IX_StudentSeniorProjects_UpdatedAt
        ON dbo.StudentSeniorProjects (UpdatedAt);
END
GO
