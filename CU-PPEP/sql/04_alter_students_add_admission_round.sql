-- =============================================================================
-- CU-PPEP (chula_pps): Add AdmissionRound column to dbo.Students
-- Stores admission round code from Student_Reg.aspx (req071169.pdf item 3.1 #6)
-- Codes:
--   1  = Port โอลิมปิกวิชาการ
--   2  = Port ภาษาอังกฤษ
--   3  = Quota สาธิตจุฬาฯ
--   4  = Quota กีฬาชาติ
--   5  = Quota จุฬาชนบท
--   6  = Quota มหาดไทย
--   7  = Quota กำเนิดวิทย์
--   8  = รอบ กสพท.
--   99 = อื่นๆ
-- =============================================================================

IF COL_LENGTH('dbo.Students', 'AdmissionRound') IS NULL
BEGIN
    ALTER TABLE dbo.Students
        ADD AdmissionRound NVARCHAR(50) NULL;
END
GO

ALTER PROCEDURE [dbo].[Student_GetByCode]
    @STDCODE varchar(15)
AS
BEGIN
    SELECT
        S.Student_ID, S.Student_Code, S.Prefix, S.FirstName, S.LastName,
        (ISNULL(S.Prefix,'') + ' ' + S.FirstName + ' ' + S.LastName) AS StudentName,
        S.NickName, S.Gender, S.Email, S.Telephone, S.MobilePhone, S.BirthDate, S.BloodGroup,
        S.MajorID, S.MinorID, S.SubMinorID, S.AdvisorID, S.GPAX,
        S.Father_FirstName, S.Father_LastName, S.Father_Career, S.Father_Tel,
        S.Mother_FirstName, S.Mother_LastName, S.Mother_Career, S.Mother_Tel,
        S.Sibling, S.ChildNo, S.Address, S.District, S.City, S.ProvinceID, S.ProvinceName, S.ZipCode,
        S.CongenitalDisease, S.MedicineUsually, S.MedicalHistory, S.Hobby, S.Talent, S.Expectations,
        S.PrimarySchool, S.PrimaryProvince, S.PrimaryYear,
        S.SecondarySchool, S.SecondaryProvince, S.SecondaryYear,
        S.HighSchool, S.HighProvince, S.HighYear,
        S.ContactName, S.ContactAddress, S.ContactTel, S.ContactRelation,
        S.PicturePath, S.LastUpdate, S.CreateDate, S.UpdateBy,
        MJ.MajorName, MN.MinorName, SMN.SubMinorName,
        CONCAT(PF.PrefixName, PS.FirstName, ' ', PS.LastName) AS AdvisorName,
        (SELECT CONCAT(SN.PrefixName, SN.FirstName, ' ', SN.LastName) FROM Persons SN WHERE SN.PersonID = S.SeniorProjectID) AS SeniorProjectName,
        S.LevelClass, S.StatusFlag, S.StudentStatus, S.AddressLive, S.TelLive,
        SS.StatusName, S.FirstNameEN, S.LastNameEN, S.Religion,
        S.MedicalRecommend, S.HospitalName, S.DoctorName, S.Characteristic,
        S.FavoriteSubject, S.EduExperience, S.PayorID, S.PayorDetail,
        (SELECT PayorName FROM Payor WHERE PayorID = S.PayorID) AS PayorName,
        S.CVLink,
        S.SeniorProjectID,
        S.AdmissionRound
    FROM StudentStatus SS
    INNER JOIN Students S ON SS.StatusCode = S.StudentStatus
    LEFT OUTER JOIN Prefixs PF
    RIGHT OUTER JOIN Persons PS ON PF.PrefixID = PS.PrefixID ON S.AdvisorID = PS.PersonID
    LEFT OUTER JOIN SubMinor SMN ON S.SubMinorID = SMN.SubMinorID
    LEFT OUTER JOIN Minor MN ON S.MinorID = MN.MinorID
    LEFT OUTER JOIN Major MJ ON S.MajorID = MJ.MajorID
    WHERE Student_Code = @STDCODE;
END
GO

ALTER PROCEDURE [dbo].[Student_Update]
    @StudentCode varchar(20),
    @Prefix varchar(50),
    @FirstName varchar(100),
    @LastName varchar(100),
    @NickName varchar(50),
    @Gender varchar(1),
    @Email varchar(100),
    @Telephone varchar(100),
    @MobilePhone varchar(100),
    @BirthDate varchar(10),
    @BloodGroup varchar(2),
    @Father_FirstName varchar(50),
    @Father_LastName varchar(50),
    @Father_Career varchar(50),
    @Father_Tel varchar(50),
    @Mother_FirstName varchar(50),
    @Mother_LastName varchar(50),
    @Mother_Career varchar(50),
    @Mother_Tel varchar(50),
    @Sibling int,
    @ChildNo int,
    @Address varchar(100),
    @District varchar(50),
    @City varchar(50),
    @ProvinceID int,
    @ProvinceName varchar(50),
    @ZipCode varchar(5),
    @CongenitalDisease varchar(100),
    @MedicineUsually varchar(100),
    @MedicalHistory varchar(100),
    @Hobby varchar(100),
    @Talent varchar(100),
    @Expectations varchar(100),
    @PrimarySchool varchar(50),
    @PrimaryProvince varchar(50),
    @PrimaryYear int,
    @SecondarySchool varchar(50),
    @SecondaryProvince varchar(50),
    @SecondaryYear int,
    @HighSchool varchar(50),
    @HighProvince varchar(50),
    @HighYear int,
    @ContactName varchar(50),
    @ContactAddress varchar(255),
    @ContactTel varchar(50),
    @ContactRelation varchar(50),
    @PicturePath varchar(50),
    @UpdateBy varchar(50),
    @GPAX float,
    @AddressLive nvarchar(1000),
    @TelLive varchar(50),
    @FirstNameEN nvarchar(50),
    @LastNameEN nvarchar(50),
    @Religion nvarchar(50),
    @MedicalRecommend nvarchar(4000),
    @HospitalName nvarchar(50),
    @DoctorName nvarchar(50),
    @Character nvarchar(100),
    @FavoriteSubject nvarchar(100),
    @EduExperience nvarchar(4000),
    @PayorID int,
    @PayorDetail nvarchar(50),
    @CVLink varchar(1000),
    @MajorID int,
    @MinorID int,
    @AdvisorID int,
    @SeniorID int,
    @StudentStatus int,
    @LevelClass int,
    @AdmissionRound nvarchar(50) = NULL
AS
BEGIN
    UPDATE Students
    SET Prefix = @Prefix,
        FirstName = @FirstName,
        LastName = @LastName,
        NickName = @NickName,
        Gender = @Gender,
        Email = @Email,
        Telephone = @Telephone,
        MobilePhone = @MobilePhone,
        BirthDate = @BirthDate,
        BloodGroup = @BloodGroup,
        Father_FirstName = @Father_FirstName,
        Father_LastName = @Father_LastName,
        Father_Career = @Father_Career,
        Father_Tel = @Father_Tel,
        Mother_FirstName = @Mother_FirstName,
        Mother_LastName = @Mother_LastName,
        Mother_Career = @Mother_Career,
        Mother_Tel = @Mother_Tel,
        Sibling = @Sibling,
        ChildNo = @ChildNo,
        [Address] = @Address,
        District = @District,
        City = @City,
        ProvinceID = @ProvinceID,
        ProvinceName = @ProvinceName,
        ZipCode = @ZipCode,
        CongenitalDisease = @CongenitalDisease,
        MedicineUsually = @MedicineUsually,
        MedicalHistory = @MedicalHistory,
        Hobby = @Hobby,
        Talent = @Talent,
        Expectations = @Expectations,
        PrimarySchool = @PrimarySchool,
        PrimaryProvince = @PrimaryProvince,
        PrimaryYear = @PrimaryYear,
        SecondarySchool = @SecondarySchool,
        SecondaryProvince = @SecondaryProvince,
        SecondaryYear = @SecondaryYear,
        HighSchool = @HighSchool,
        HighProvince = @HighProvince,
        HighYear = @HighYear,
        ContactName = @ContactName,
        ContactAddress = @ContactAddress,
        ContactTel = @ContactTel,
        ContactRelation = @ContactRelation,
        PicturePath = @PicturePath,
        LastUpdate = GETDATE(),
        UpdateBy = @UpdateBy,
        GPAX = @GPAX,
        AddressLive = @AddressLive,
        TelLive = @TelLive,
        FirstNameEN = @FirstNameEN,
        LastNameEN = @LastNameEN,
        Religion = @Religion,
        MedicalRecommend = @MedicalRecommend,
        HospitalName = @HospitalName,
        DoctorName = @DoctorName,
        Characteristic = @Character,
        FavoriteSubject = @FavoriteSubject,
        EduExperience = @EduExperience,
        PayorID = @PayorID,
        PayorDetail = @PayorDetail,
        CVLink = @CVLink,
        MajorID = @MajorID,
        MinorID = @MinorID,
        AdvisorID = @AdvisorID,
        SeniorProjectID = @SeniorID,
        StudentStatus = @StudentStatus,
        LevelClass = @LevelClass,
        AdmissionRound = NULLIF(LTRIM(RTRIM(ISNULL(@AdmissionRound, N''))), N'')
    WHERE Student_Code = @StudentCode;

    SELECT SCOPE_IDENTITY();
END
GO
