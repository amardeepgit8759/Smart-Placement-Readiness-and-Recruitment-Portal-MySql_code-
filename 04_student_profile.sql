USE SmartPlacementPortal;

-- ============================================================
-- MODULE 4 : STUDENT PROFILE
-- Tables:
-- 1. Skill
-- 2. StudentSkill
-- 3. Education
-- 4. Certification
-- 5. StudentProject
-- 6. Resume
-- 7. ResumeVersion
-- ============================================================

-- ============================================================
-- TABLE : Skill
-- ============================================================

CREATE TABLE Skill (
    SkillID INT AUTO_INCREMENT PRIMARY KEY,
    SkillName VARCHAR(100) NOT NULL UNIQUE,
    SkillCategory VARCHAR(100),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE : StudentSkill
-- ============================================================

CREATE TABLE StudentSkill (
    StudentSkillID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL,

    SkillID INT NOT NULL,

    SkillLevel ENUM('Beginner','Intermediate','Advanced','Expert')
    DEFAULT 'Beginner',

    ExperienceMonths INT DEFAULT 0,

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_studentskill_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_studentskill_skill
        FOREIGN KEY(SkillID)
        REFERENCES Skill(SkillID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT uq_student_skill
        UNIQUE(StudentID, SkillID)
);

-- ============================================================
-- TABLE : Education
-- ============================================================

CREATE TABLE Education (

    EducationID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL,

    Qualification ENUM(
        '10th',
        '12th',
        'Diploma',
        'UG',
        'PG'
    ) NOT NULL,

    InstituteName VARCHAR(150) NOT NULL,

    BoardOrUniversity VARCHAR(150),

    PassingYear YEAR,

    Percentage DECIMAL(5,2),

    CGPA DECIMAL(4,2),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_education_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Certification
-- ============================================================

CREATE TABLE Certification (

    CertificationID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL,

    CertificateName VARCHAR(200) NOT NULL,

    IssuingOrganization VARCHAR(150),

    IssueDate DATE,

    ExpiryDate DATE,

    CredentialID VARCHAR(100),

    CredentialURL VARCHAR(300),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_certification_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : StudentProject
-- ============================================================

CREATE TABLE StudentProject (

    ProjectID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL,

    ProjectTitle VARCHAR(200) NOT NULL,

    Description TEXT,

    TechnologiesUsed VARCHAR(300),

    GithubLink VARCHAR(300),

    LiveDemoLink VARCHAR(300),

    StartDate DATE,

    EndDate DATE,

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_project_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Resume
-- ============================================================

CREATE TABLE Resume (

    ResumeID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL UNIQUE,

    ResumeTitle VARCHAR(150),

    ResumeFile VARCHAR(300) NOT NULL,

    UploadedOn TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    IsActive BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_resume_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : ResumeVersion
-- ============================================================

CREATE TABLE ResumeVersion (

    VersionID INT AUTO_INCREMENT PRIMARY KEY,

    ResumeID INT NOT NULL,

    VersionNumber INT NOT NULL,

    ResumeFile VARCHAR(300) NOT NULL,

    UploadedOn TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    Remarks VARCHAR(200),

    CONSTRAINT fk_resumeversion_resume
        FOREIGN KEY(ResumeID)
        REFERENCES Resume(ResumeID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
SHOW TABLES;