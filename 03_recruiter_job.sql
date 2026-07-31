USE SmartPlacementPortal;

-- ============================================
-- TABLE 4 : Recruiter
-- ============================================

CREATE TABLE Recruiter
(
    RecruiterID INT AUTO_INCREMENT PRIMARY KEY,

    CompanyID INT NOT NULL,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50),

    Email VARCHAR(100) NOT NULL UNIQUE,

    Phone VARCHAR(15),

    Designation VARCHAR(100),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_recruiter_company
        FOREIGN KEY (CompanyID)
        REFERENCES Company(CompanyID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================
-- TABLE 5 : Job
-- ============================================

CREATE TABLE Job
(
    JobID INT AUTO_INCREMENT PRIMARY KEY,

    CompanyID INT NOT NULL,

    RecruiterID INT NOT NULL,

    JobTitle VARCHAR(100) NOT NULL,

    JobType ENUM('Full-Time','Internship','Intern + FTE') NOT NULL,

    Location VARCHAR(100),

    PackageLPA DECIMAL(5,2),

    JobDescription TEXT,

    Vacancy INT DEFAULT 1,

    ApplicationDeadline DATE,

    Status ENUM('Open','Closed') DEFAULT 'Open',

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_job_company
        FOREIGN KEY (CompanyID)
        REFERENCES Company(CompanyID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_job_recruiter
        FOREIGN KEY (RecruiterID)
        REFERENCES Recruiter(RecruiterID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
SHOW TABLES;