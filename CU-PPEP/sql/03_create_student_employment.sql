-- =============================================================================
-- CU-PPEP (chula_pps) Table: StudentEmployment (ข้อมูลการได้งานทำของนิสิต/บัณฑิต)
-- Naming convention: New tables in chula_pps use clean PascalCase domain names (NO PFIS_ prefix).
-- One-way sync: Student self-entry stored in CU-PPEP -> synced to CU-PFIS for staff recheck & final confirmation.
-- =============================================================================

IF OBJECT_ID('dbo.StudentEmployment', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.StudentEmployment (
        EmploymentId            INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        StudentCode             NVARCHAR(30)   NOT NULL,
        GraduationYearBe        INT            NOT NULL,
        EmploymentStatus        NVARCHAR(100)  NOT NULL,
        JobTitle                NVARCHAR(300)  NULL,
        JobTitleEn              NVARCHAR(300)  NULL,
        WorkplaceName           NVARCHAR(300)  NULL,
        WorkplaceNameEn         NVARCHAR(300)  NULL,
        WorkplaceType           NVARCHAR(100)  NULL,
        WorkplaceProvince       NVARCHAR(100)  NULL,
        StartDate               DATE           NULL,
        SalaryRange             NVARCHAR(100)  NULL,
        WorkMatchMajor          BIT            NULL,
        FurtherStudyDetail      NVARCHAR(500)  NULL,
        UnemployedReason        NVARCHAR(500)  NULL,
        SupervisorName          NVARCHAR(200)  NULL,
        SupervisorEmail         NVARCHAR(200)  NULL,
        SupervisorPhone         NVARCHAR(50)   NULL,
        Remark                  NVARCHAR(1000) NULL,
        SurveyAnswersJson       NVARCHAR(MAX)  NULL,
        IsSelfConfirmed         BIT            NOT NULL CONSTRAINT DF_StudentEmployment_IsSelfConfirmed DEFAULT (1),
        CreatedBy               NVARCHAR(50)   NULL,
        UpdatedBy               NVARCHAR(50)   NULL,
        CreatedAt               DATETIME2(3)   NOT NULL CONSTRAINT DF_StudentEmployment_CreatedAt DEFAULT (SYSUTCDATETIME()),
        UpdatedAt               DATETIME2(3)   NOT NULL CONSTRAINT DF_StudentEmployment_UpdatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT UQ_StudentEmployment_StudentCode UNIQUE (StudentCode)
    );

    CREATE INDEX IX_StudentEmployment_GradYear
        ON dbo.StudentEmployment (GraduationYearBe DESC, StudentCode);

    CREATE INDEX IX_StudentEmployment_UpdatedAt
        ON dbo.StudentEmployment (UpdatedAt);
END
GO
