USE SmartPlacementPortal;

-- ============================================================
-- MODULE 7 : VIEWS
-- Project : Smart Placement Readiness & Recruitment Portal
-- ============================================================

-- ============================================================
-- VIEW 1 : Student Profile
-- ============================================================

CREATE OR REPLACE VIEW vw_StudentProfile AS
SELECT
    s.StudentID,
    s.RollNo,
    CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    d.DepartmentName,
    s.Email,
    s.Phone,
    s.CGPA,
    s.Backlogs,
    s.GraduationYear
FROM Student s
JOIN Department d
ON s.DepartmentID = d.DepartmentID;

-- ============================================================
-- VIEW 2 : Student Skills
-- ============================================================

CREATE OR REPLACE VIEW vw_StudentSkills AS
SELECT
    s.StudentID,
    CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    sk.SkillName,
    ss.SkillLevel,
    ss.ExperienceMonths
FROM StudentSkill ss
JOIN Student s
ON ss.StudentID = s.StudentID
JOIN Skill sk
ON ss.SkillID = sk.SkillID;

-- ============================================================
-- VIEW 3 : Company Jobs
-- ============================================================

CREATE OR REPLACE VIEW vw_CompanyJobs AS
SELECT
    c.CompanyName,
    j.JobTitle,
    j.JobType,
    j.Location,
    j.PackageLPA,
    j.Status
FROM Job j
JOIN Company c
ON j.CompanyID = c.CompanyID;

-- ============================================================
-- VIEW 4 : Active Jobs
-- ============================================================

CREATE OR REPLACE VIEW vw_ActiveJobs AS
SELECT *
FROM Job
WHERE Status='Open';

-- ============================================================
-- VIEW 5 : Student Resume
-- ============================================================

CREATE OR REPLACE VIEW vw_StudentResume AS
SELECT
    s.StudentID,
    CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
    r.ResumeTitle,
    r.ResumeFile,
    r.UploadedOn
FROM Resume r
JOIN Student s
ON r.StudentID=s.StudentID;

-- ============================================================
-- VIEW 6 : Applications
-- ============================================================

CREATE OR REPLACE VIEW vw_Applications AS
SELECT

    a.ApplicationID,

    CONCAT(s.FirstName,' ',s.LastName) AS Student,

    c.CompanyName,

    j.JobTitle,

    a.AppliedDate,

    a.Status

FROM Application a

JOIN Student s
ON a.StudentID=s.StudentID

JOIN Job j
ON a.JobID=j.JobID

JOIN Company c
ON j.CompanyID=c.CompanyID;

-- ============================================================
-- VIEW 7 : Interview Schedule
-- ============================================================

CREATE OR REPLACE VIEW vw_InterviewSchedule AS

SELECT

    i.InterviewID,

    CONCAT(s.FirstName,' ',s.LastName) AS Student,

    c.CompanyName,

    j.JobTitle,

    i.InterviewDate,

    i.InterviewTime,

    i.Mode,

    i.Location

FROM Interview i

JOIN Application a
ON i.ApplicationID=a.ApplicationID

JOIN Student s
ON a.StudentID=s.StudentID

JOIN Job j
ON a.JobID=j.JobID

JOIN Company c
ON j.CompanyID=c.CompanyID;

-- ============================================================
-- VIEW 8 : Placement Drives
-- ============================================================

CREATE OR REPLACE VIEW vw_PlacementDrives AS

SELECT

    pd.DriveTitle,

    c.CompanyName,

    pd.DriveDate,

    pd.Venue,

    pd.Status

FROM PlacementDrive pd

JOIN Company c
ON pd.CompanyID=c.CompanyID;

-- ============================================================
-- VIEW 9 : Offers
-- ============================================================

CREATE OR REPLACE VIEW vw_Offers AS

SELECT

    o.OfferID,

    CONCAT(s.FirstName,' ',s.LastName) AS Student,

    c.CompanyName,

    j.JobTitle,

    o.PackageLPA,

    o.JoiningDate,

    o.OfferStatus

FROM Offer o

JOIN Application a
ON o.ApplicationID=a.ApplicationID

JOIN Student s
ON a.StudentID=s.StudentID

JOIN Job j
ON a.JobID=j.JobID

JOIN Company c
ON j.CompanyID=c.CompanyID;

-- ============================================================
-- VIEW 10 : Placement Statistics
-- ============================================================

CREATE OR REPLACE VIEW vw_PlacementStatistics AS

SELECT

    d.DepartmentName,

    COUNT(DISTINCT s.StudentID) AS TotalStudents,

    COUNT(DISTINCT o.OfferID) AS TotalOffers,

    ROUND(AVG(o.PackageLPA),2) AS AveragePackage,

    MAX(o.PackageLPA) AS HighestPackage

FROM Department d

LEFT JOIN Student s
ON d.DepartmentID=s.DepartmentID

LEFT JOIN Application a
ON s.StudentID=a.StudentID

LEFT JOIN Offer o
ON a.ApplicationID=o.ApplicationID

GROUP BY d.DepartmentName;
SHOW FULL TABLES
WHERE TABLE_TYPE='VIEW';

SELECT * FROM vw_StudentProfile;

SELECT * FROM vw_StudentSkills;

SELECT * FROM vw_CompanyJobs;

SELECT * FROM vw_ActiveJobs;

SELECT * FROM vw_StudentResume;

SELECT * FROM vw_Applications;

SELECT * FROM vw_InterviewSchedule;

SELECT * FROM vw_PlacementDrives;

SELECT * FROM vw_Offers;

SELECT * FROM vw_PlacementStatistics;
