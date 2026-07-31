USE SmartPlacementPortal;

-- ==========================================================
-- ADVANCED SQL QUERIES - PART 2
-- INNER JOIN | LEFT JOIN | RIGHT JOIN | SUBQUERY | VIEWS
-- ==========================================================

-- ==========================================================
-- INNER JOIN
-- ==========================================================

-- Q51 Student with Department
SELECT
s.StudentID,
CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
d.DepartmentName
FROM Student s
INNER JOIN Department d
ON s.DepartmentID=d.DepartmentID;

--------------------------------------------------------------

-- Q52 Job with Company
SELECT
j.JobTitle,
c.CompanyName,
j.PackageLPA
FROM Job j
INNER JOIN Company c
ON j.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- Q53 Recruiter with Company
SELECT
r.FirstName,
r.LastName,
c.CompanyName
FROM Recruiter r
INNER JOIN Company c
ON r.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- Q54 Student Skills
SELECT
CONCAT(s.FirstName,' ',s.LastName) AS Student,
sk.SkillName,
ss.SkillLevel
FROM StudentSkill ss
INNER JOIN Student s
ON ss.StudentID=s.StudentID
INNER JOIN Skill sk
ON ss.SkillID=sk.SkillID;

--------------------------------------------------------------

-- Q55 Resume Details
SELECT
CONCAT(s.FirstName,' ',s.LastName) Student,
r.ResumeTitle
FROM Resume r
INNER JOIN Student s
ON r.StudentID=s.StudentID;

--------------------------------------------------------------

-- ==========================================================
-- LEFT JOIN
-- ==========================================================

-- Q56 Students with Applications
SELECT
s.FirstName,
a.ApplicationID
FROM Student s
LEFT JOIN Application a
ON s.StudentID=a.StudentID;

--------------------------------------------------------------

-- Q57 Company Jobs
SELECT
c.CompanyName,
j.JobTitle
FROM Company c
LEFT JOIN Job j
ON c.CompanyID=j.CompanyID;

--------------------------------------------------------------

-- Q58 Students with Projects
SELECT
s.FirstName,
sp.ProjectTitle
FROM Student s
LEFT JOIN StudentProject sp
ON s.StudentID=sp.StudentID;

--------------------------------------------------------------

-- Q59 Students with Certifications
SELECT
s.FirstName,
c.CertificateName
FROM Student s
LEFT JOIN Certification c
ON s.StudentID=c.StudentID;

--------------------------------------------------------------

-- Q60 Placement Drives
SELECT
c.CompanyName,
pd.DriveTitle
FROM Company c
LEFT JOIN PlacementDrive pd
ON c.CompanyID=pd.CompanyID;

--------------------------------------------------------------

-- ==========================================================
-- RIGHT JOIN
-- ==========================================================

-- Q61 Recruiters
SELECT
c.CompanyName,
r.FirstName
FROM Recruiter r
RIGHT JOIN Company c
ON r.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- Q62 Jobs
SELECT
c.CompanyName,
j.JobTitle
FROM Job j
RIGHT JOIN Company c
ON j.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- ==========================================================
-- MULTIPLE JOIN
-- ==========================================================

-- Q63 Student Application Details
SELECT
CONCAT(s.FirstName,' ',s.LastName) Student,
j.JobTitle,
c.CompanyName,
a.Status
FROM Application a
INNER JOIN Student s
ON a.StudentID=s.StudentID
INNER JOIN Job j
ON a.JobID=j.JobID
INNER JOIN Company c
ON j.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- Q64 Offer Details
SELECT
CONCAT(s.FirstName,' ',s.LastName) Student,
c.CompanyName,
o.PackageLPA
FROM Offer o
INNER JOIN Application a
ON o.ApplicationID=a.ApplicationID
INNER JOIN Student s
ON a.StudentID=s.StudentID
INNER JOIN Job j
ON a.JobID=j.JobID
INNER JOIN Company c
ON j.CompanyID=c.CompanyID;

--------------------------------------------------------------

-- ==========================================================
-- SUB QUERIES
-- ==========================================================

-- Q65 Highest CGPA
SELECT *
FROM Student
WHERE CGPA=
(
SELECT MAX(CGPA)
FROM Student
);

--------------------------------------------------------------

-- Q66 Lowest CGPA
SELECT *
FROM Student
WHERE CGPA=
(
SELECT MIN(CGPA)
FROM Student
);

--------------------------------------------------------------

-- Q67 Highest Package Job
SELECT *
FROM Job
WHERE PackageLPA=
(
SELECT MAX(PackageLPA)
FROM Job
);

--------------------------------------------------------------

-- Q68 Average Package
SELECT *
FROM Job
WHERE PackageLPA>
(
SELECT AVG(PackageLPA)
FROM Job
);

--------------------------------------------------------------

-- Q69 Companies having Jobs
SELECT *
FROM Company
WHERE CompanyID IN
(
SELECT CompanyID
FROM Job
);

--------------------------------------------------------------

-- ==========================================================
-- EXISTS
-- ==========================================================

-- Q70
SELECT *
FROM Student s
WHERE EXISTS
(
SELECT *
FROM Resume r
WHERE r.StudentID=s.StudentID
);

--------------------------------------------------------------

-- ==========================================================
-- NOT EXISTS
-- ==========================================================

-- Q71
SELECT *
FROM Student s
WHERE NOT EXISTS
(
SELECT *
FROM Application a
WHERE a.StudentID=s.StudentID
);

--------------------------------------------------------------

-- ==========================================================
-- ANY
-- ==========================================================

-- Q72
SELECT *
FROM Job
WHERE PackageLPA >
ANY
(
SELECT PackageLPA
FROM Job
WHERE CompanyID=1
);

--------------------------------------------------------------

-- ==========================================================
-- ALL
-- ==========================================================

-- Q73
SELECT *
FROM Job
WHERE PackageLPA >= ALL
(
SELECT PackageLPA
FROM Job
);

--------------------------------------------------------------

-- ==========================================================
-- VIEWS
-- ==========================================================

-- Q74
SELECT *
FROM vw_StudentProfile;

--------------------------------------------------------------

-- Q75
SELECT *
FROM vw_StudentSkills;

--------------------------------------------------------------

-- Q76
SELECT *
FROM vw_CompanyJobs;

--------------------------------------------------------------

-- Q77
SELECT *
FROM vw_Applications;

--------------------------------------------------------------

-- Q78
SELECT *
FROM vw_InterviewSchedule;

--------------------------------------------------------------

-- Q79
SELECT *
FROM vw_Offers;

--------------------------------------------------------------

-- ==========================================================
-- FUNCTIONS
-- ==========================================================

-- Q80
SELECT
StudentID,
fn_CalculateAge(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q81
SELECT
StudentID,
fn_TotalSkills(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q82
SELECT
StudentID,
fn_TotalProjects(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q83
SELECT
StudentID,
fn_TotalCertificates(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q84
SELECT
StudentID,
fn_TotalApplications(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q85
SELECT
StudentID,
fn_TotalOffers(StudentID)
FROM Student;

--------------------------------------------------------------

-- Q86
SELECT fn_AveragePackage();

--------------------------------------------------------------

-- Q87
SELECT fn_HighestPackage();

--------------------------------------------------------------

-- Q88
SELECT fn_DepartmentStrength(1);

--------------------------------------------------------------

-- Q89
SELECT fn_IsEligible(1,1);

--------------------------------------------------------------

-- ==========================================================
-- CASE
-- ==========================================================

-- Q90
SELECT
FirstName,
CGPA,
CASE
WHEN CGPA>=9 THEN 'Excellent'
WHEN CGPA>=8 THEN 'Very Good'
WHEN CGPA>=7 THEN 'Good'
ELSE 'Average'
END AS Grade
FROM Student;