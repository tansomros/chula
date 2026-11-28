-- =============================================================================
-- CU-PPEP (chula_pps) Table: StudentSeniorProjectCoAdvisors
-- Supports multiple co-advisors (1:N) per StudentSeniorProject.
-- Naming convention: Clean PascalCase domain name (NO PFIS_ prefix).
-- =============================================================================

IF OBJECT_ID('dbo.StudentSeniorProjectCoAdvisors', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.StudentSeniorProjectCoAdvisors (
        CoAdvisorMapId      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        SeniorProjectId     INT               NOT NULL,
        PersonId            INT               NOT NULL,
        SortOrder           INT               NOT NULL CONSTRAINT DF_StudentSeniorProjectCoAdvisors_SortOrder DEFAULT (1),
        CreatedAt           DATETIME2(3)      NOT NULL CONSTRAINT DF_StudentSeniorProjectCoAdvisors_CreatedAt DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT FK_StudentSeniorProjectCoAdvisors_Project
            FOREIGN KEY (SeniorProjectId) REFERENCES dbo.StudentSeniorProjects(SeniorProjectId) ON DELETE CASCADE,
        CONSTRAINT UQ_StudentSeniorProjectCoAdvisors_Project_Person
            UNIQUE (SeniorProjectId, PersonId)
    );

    CREATE INDEX IX_StudentSeniorProjectCoAdvisors_PersonId
        ON dbo.StudentSeniorProjectCoAdvisors (PersonId);

    -- Migrate any existing single CoAdvisorPersonId values into the new 1:N table
    INSERT INTO dbo.StudentSeniorProjectCoAdvisors (SeniorProjectId, PersonId, SortOrder)
    SELECT sp.SeniorProjectId, sp.CoAdvisorPersonId, 1
    FROM dbo.StudentSeniorProjects AS sp
    WHERE sp.CoAdvisorPersonId IS NOT NULL
      AND sp.CoAdvisorPersonId > 0;
END
GO
