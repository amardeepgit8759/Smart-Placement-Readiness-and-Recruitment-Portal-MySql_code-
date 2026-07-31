USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 14 : REPORTS
-- Smart Placement Readiness & Recruitment Portal
-- ==========================================================

-- ==========================================================
-- REPORT 1 : Department Wise Student Count
-- ==========================================================

SELECT
d.DepartmentName,
COUNT(s.StudentID) AS TotalStudents
FROM Department d
LEFT JOIN Student s
ON d.DepartmentID=s.DepartmentID
GROUP BY d.DepartmentName;

-- ==========================================================
-- REPORT 2 : Company Wise Job Count
-- ==========================================================

SELECT
c.CompanyName,
COUNT(j.JobID) AS TotalJobs
FROM Company c
LEFT JOIN Job j
ON c.CompanyID=j.CompanyID
GROUP BY c.CompanyName;

-- ==========================================================
-- REPORT 3 : Highest Package Offered
-- ==========================================================

SELECT
MAX(PackageLPA) AS HighestPackage
FROM Offer;

-- ==========================================================
-- REPORT 4 : Average Package Offered
-- ==========================================================

SELECT
ROUND(AVG(PackageLPA),2) AS AveragePackage
FROM Offer;

-- ==========================================================
-- REPORT 5 : Students Eligible for Job 1
-- ==========================================================

SELECT
StudentID,
FirstName,
LastName,
CGPA,
Backlogs
FROM Student
WHERE CGPA >= (
SELECT MinimumCGPA
FROM Eligibility
WHERE JobID=1
)
AND Backlogs <= (
SELECT MaximumBacklogs
FROM Eligibility
WHERE JobID=1
);

-- ==========================================================
-- REPORT 6 : Student Skill Summary
-- ==========================================================

SELECT
s.StudentID,
CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
COUNT(ss.SkillID) AS TotalSkills
FROM Student s
LEFT JOIN StudentSkill ss
ON s.StudentID=ss.StudentID
GROUP BY s.StudentID;

-- ==========================================================
-- REPORT 7 : Placement Drive Summary
-- ==========================================================

SELECT
pd.DriveTitle,
c.CompanyName,
pd.DriveDate,
pd.Status
FROM PlacementDrive pd
JOIN Company c
ON pd.CompanyID=c.CompanyID;

-- ==========================================================
-- REPORT 8 : Job Wise Applications
-- ==========================================================

SELECT
j.JobTitle,
COUNT(a.ApplicationID) AS TotalApplications
FROM Job j
LEFT JOIN Application a
ON j.JobID=a.JobID
GROUP BY j.JobTitle;

-- ==========================================================
-- REPORT 9 : Company Hiring Report
-- ==========================================================

SELECT
c.CompanyName,
j.JobTitle,
j.PackageLPA
FROM Company c
JOIN Job j
ON c.CompanyID=j.CompanyID
ORDER BY c.CompanyName;

-- ==========================================================
-- REPORT 10 : Student Resume Report
-- ==========================================================

SELECT
CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
r.ResumeTitle,
r.UploadedOn
FROM Resume r
JOIN Student s
ON r.StudentID=s.StudentID;

-- ==========================================================
-- REPORT 11 : Interview Schedule
-- ==========================================================

SELECT
CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
i.InterviewDate,
i.InterviewTime,
i.Mode,
i.Location
FROM Interview i
JOIN Application a
ON i.ApplicationID=a.ApplicationID
JOIN Student s
ON a.StudentID=s.StudentID;

-- ==========================================================
-- REPORT 12 : Offer Report
-- ==========================================================

SELECT
CONCAT(s.FirstName,' ',s.LastName) AS StudentName,
c.CompanyName,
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

-- ==========================================================
-- REPORT 13 : Top 5 Students by CGPA
-- ==========================================================

SELECT
RollNo,
FirstName,
LastName,
CGPA
FROM Student
ORDER BY CGPA DESC
LIMIT 5;

-- ==========================================================
-- REPORT 14 : Department Wise Average CGPA
-- ==========================================================

SELECT
d.DepartmentName,
ROUND(AVG(s.CGPA),2) AS AverageCGPA
FROM Department d
JOIN Student s
ON d.DepartmentID=s.DepartmentID
GROUP BY d.DepartmentName;

-- ==========================================================
-- REPORT 15 : Open Jobs
-- ==========================================================

SELECT
JobTitle,
Location,
PackageLPA,
ApplicationDeadline
FROM Job
WHERE Status='Open';

-- ==========================================================
-- REPORT 16 : Recruiter Details
-- ==========================================================

SELECT
CONCAT(r.FirstName,' ',r.LastName) AS Recruiter,
c.CompanyName,
r.Designation
FROM Recruiter r
JOIN Company c
ON r.CompanyID=c.CompanyID;

-- ==========================================================
-- REPORT 17 : Placement Statistics
-- ==========================================================

SELECT
COUNT(DISTINCT StudentID) AS TotalStudents,
(SELECT COUNT(*) FROM Company) AS TotalCompanies,
(SELECT COUNT(*) FROM Job) AS TotalJobs,
(SELECT COUNT(*) FROM Application) AS TotalApplications,
(SELECT COUNT(*) FROM Offer) AS TotalOffers;

-- ==========================================================
-- REPORT 18 : Department Wise Offers
-- ==========================================================

SELECT
d.DepartmentName,
COUNT(o.OfferID) AS TotalOffers
FROM Department d
LEFT JOIN Student s
ON d.DepartmentID=s.DepartmentID
LEFT JOIN Application a
ON s.StudentID=a.StudentID
LEFT JOIN Offer o
ON a.ApplicationID=o.ApplicationID
GROUP BY d.DepartmentName;

-- ==========================================================
-- REPORT 19 : Company Wise Average Package
-- ==========================================================

SELECT
c.CompanyName,
ROUND(AVG(j.PackageLPA),2) AS AveragePackage
FROM Company c
JOIN Job j
ON c.CompanyID=j.CompanyID
GROUP BY c.CompanyName;

-- ==========================================================
-- REPORT 20 : Dashboard Summary
-- ==========================================================

SELECT
(SELECT COUNT(*) FROM Student) AS TotalStudents,
(SELECT COUNT(*) FROM Company) AS TotalCompanies,
(SELECT COUNT(*) FROM Job) AS TotalJobs,
(SELECT COUNT(*) FROM Skill) AS TotalSkills,
(SELECT COUNT(*) FROM Recruiter) AS TotalRecruiters,
(SELECT COUNT(*) FROM Application) AS TotalApplications,
(SELECT COUNT(*) FROM Interview) AS TotalInterviews,
(SELECT COUNT(*) FROM Offer) AS TotalOffers;