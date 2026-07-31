USE SmartPlacementPortal;

-- ============================================================
-- MODULE 5 : PLACEMENT PROCESS
-- Tables:
-- 1. PlacementDrive
-- 2. Eligibility
-- 3. Application
-- 4. ShortlistedStudent
-- 5. Interview
-- 6. InterviewRound
-- 7. Offer
-- ============================================================

-- ============================================================
-- TABLE : PlacementDrive
-- ============================================================

CREATE TABLE PlacementDrive (
    DriveID INT AUTO_INCREMENT PRIMARY KEY,

    CompanyID INT NOT NULL,

    DriveTitle VARCHAR(150) NOT NULL,

    DriveDate DATE NOT NULL,

    Venue VARCHAR(100),

    RegistrationDeadline DATE,

    Status ENUM('Upcoming','Ongoing','Completed','Cancelled')
    DEFAULT 'Upcoming',

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_drive_company
        FOREIGN KEY (CompanyID)
        REFERENCES Company(CompanyID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Eligibility
-- ============================================================

CREATE TABLE Eligibility (

    EligibilityID INT AUTO_INCREMENT PRIMARY KEY,

    JobID INT NOT NULL,

    MinimumCGPA DECIMAL(3,2) NOT NULL,

    MaximumBacklogs INT DEFAULT 0,

    GraduationYear YEAR,

    RequiredSkills TEXT,

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_eligibility_job
        FOREIGN KEY (JobID)
        REFERENCES Job(JobID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Application
-- ============================================================

CREATE TABLE Application (

    ApplicationID INT AUTO_INCREMENT PRIMARY KEY,

    StudentID INT NOT NULL,

    JobID INT NOT NULL,

    ResumeID INT NOT NULL,

    AppliedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    Status ENUM(
        'Applied',
        'Shortlisted',
        'Rejected',
        'Interview',
        'Selected',
        'Offered'
    ) DEFAULT 'Applied',

    CONSTRAINT fk_application_student
        FOREIGN KEY(StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_application_job
        FOREIGN KEY(JobID)
        REFERENCES Job(JobID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_application_resume
        FOREIGN KEY(ResumeID)
        REFERENCES Resume(ResumeID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT uq_student_job
        UNIQUE(StudentID, JobID)
);

-- ============================================================
-- TABLE : ShortlistedStudent
-- ============================================================

CREATE TABLE ShortlistedStudent (

    ShortlistID INT AUTO_INCREMENT PRIMARY KEY,

    ApplicationID INT NOT NULL,

    ShortlistedDate DATE,

    Remarks VARCHAR(300),

    CONSTRAINT fk_shortlist_application
        FOREIGN KEY(ApplicationID)
        REFERENCES Application(ApplicationID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Interview
-- ============================================================

CREATE TABLE Interview (

    InterviewID INT AUTO_INCREMENT PRIMARY KEY,

    ApplicationID INT NOT NULL,

    InterviewDate DATE,

    InterviewTime TIME,

    Mode ENUM(
        'Online',
        'Offline'
    ),

    Location VARCHAR(150),

    OverallStatus ENUM(
        'Scheduled',
        'Completed',
        'Cancelled'
    ) DEFAULT 'Scheduled',

    CONSTRAINT fk_interview_application
        FOREIGN KEY(ApplicationID)
        REFERENCES Application(ApplicationID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : InterviewRound
-- ============================================================

CREATE TABLE InterviewRound (

    RoundID INT AUTO_INCREMENT PRIMARY KEY,

    InterviewID INT NOT NULL,

    RoundNumber INT NOT NULL,

    RoundType ENUM(
        'Technical',
        'HR',
        'Managerial',
        'Coding',
        'Group Discussion'
    ),

    Result ENUM(
        'Pending',
        'Passed',
        'Failed'
    ) DEFAULT 'Pending',

    Feedback TEXT,

    CONSTRAINT fk_round_interview
        FOREIGN KEY(InterviewID)
        REFERENCES Interview(InterviewID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE : Offer
-- ============================================================

CREATE TABLE Offer (

    OfferID INT AUTO_INCREMENT PRIMARY KEY,

    ApplicationID INT NOT NULL UNIQUE,

    OfferDate DATE,

    PackageLPA DECIMAL(5,2),

    JoiningDate DATE,

    JobLocation VARCHAR(100),

    OfferStatus ENUM(
        'Accepted',
        'Rejected',
        'Pending'
    ) DEFAULT 'Pending',

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_offer_application
        FOREIGN KEY(ApplicationID)
        REFERENCES Application(ApplicationID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
SHOW TABLES;