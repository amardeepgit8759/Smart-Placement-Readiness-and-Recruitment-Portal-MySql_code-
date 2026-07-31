USE SmartPlacementPortal;

-- ==========================================================
-- FINAL TESTING SCRIPT
-- Smart Placement Readiness & Recruitment Portal
-- ==========================================================

SELECT 'DATABASE SELECTED SUCCESSFULLY' AS STATUS;

-- ==========================================================
-- TABLES
-- ==========================================================

SELECT 'LIST OF TABLES' AS TEST;
SHOW TABLES;

-- ==========================================================
-- VIEWS
-- ==========================================================

SELECT 'LIST OF VIEWS' AS TEST;
SHOW FULL TABLES
WHERE TABLE_TYPE='VIEW';

-- ==========================================================
-- TRIGGERS
-- ==========================================================

SELECT 'LIST OF TRIGGERS' AS TEST;
SHOW TRIGGERS;

-- ==========================================================
-- FUNCTIONS
-- ==========================================================

SELECT 'LIST OF FUNCTIONS' AS TEST;
SHOW FUNCTION STATUS
WHERE Db='SmartPlacementPortal';

-- ==========================================================
-- PROCEDURES
-- ==========================================================

SELECT 'LIST OF PROCEDURES' AS TEST;
SHOW PROCEDURE STATUS
WHERE Db='SmartPlacementPortal';

-- ==========================================================
-- STUDENT DATA
-- ==========================================================

SELECT 'STUDENT TABLE' AS TEST;
SELECT * FROM Student;

-- ==========================================================
-- COMPANY DATA
-- ==========================================================

SELECT 'COMPANY TABLE' AS TEST;
SELECT * FROM Company;

-- ==========================================================
-- JOB DATA
-- ==========================================================

SELECT 'JOB TABLE' AS TEST;
SELECT * FROM Job;

-- ==========================================================
-- RECRUITER DATA
-- ==========================================================

SELECT 'RECRUITER TABLE' AS TEST;
SELECT * FROM Recruiter;

-- ==========================================================
-- SKILL DATA
-- ==========================================================

SELECT 'SKILL TABLE' AS TEST;
SELECT * FROM Skill;

-- ==========================================================
-- STUDENT SKILL DATA
-- ==========================================================

SELECT 'STUDENT SKILL TABLE' AS TEST;
SELECT * FROM StudentSkill;

-- ==========================================================
-- APPLICATION DATA
-- ==========================================================

SELECT 'APPLICATION TABLE' AS TEST;
SELECT * FROM Application;

-- ==========================================================
-- INTERVIEW DATA
-- ==========================================================

SELECT 'INTERVIEW TABLE' AS TEST;
SELECT * FROM Interview;

-- ==========================================================
-- OFFER DATA
-- ==========================================================

SELECT 'OFFER TABLE' AS TEST;
SELECT * FROM Offer;

-- ==========================================================
-- RESUME DATA
-- ==========================================================

SELECT 'RESUME TABLE' AS TEST;
SELECT * FROM Resume;

-- ==========================================================
-- PLACEMENT DRIVE DATA
-- ==========================================================

SELECT 'PLACEMENT DRIVE TABLE' AS TEST;
SELECT * FROM PlacementDrive;

-- ==========================================================
-- TEST VIEWS
-- ==========================================================

SELECT 'VIEW : STUDENT PROFILE' AS TEST;
SELECT * FROM vw_StudentProfile;

SELECT 'VIEW : STUDENT SKILLS' AS TEST;
SELECT * FROM vw_StudentSkills;

SELECT 'VIEW : COMPANY JOBS' AS TEST;
SELECT * FROM vw_CompanyJobs;

SELECT 'VIEW : ACTIVE JOBS' AS TEST;
SELECT * FROM vw_ActiveJobs;

SELECT 'VIEW : STUDENT RESUME' AS TEST;
SELECT * FROM vw_StudentResume;

SELECT 'VIEW : APPLICATIONS' AS TEST;
SELECT * FROM vw_Applications;

SELECT 'VIEW : INTERVIEW SCHEDULE' AS TEST;
SELECT * FROM vw_InterviewSchedule;

SELECT 'VIEW : PLACEMENT DRIVES' AS TEST;
SELECT * FROM vw_PlacementDrives;

SELECT 'VIEW : OFFERS' AS TEST;
SELECT * FROM vw_Offers;

SELECT 'VIEW : PLACEMENT STATISTICS' AS TEST;
SELECT * FROM vw_PlacementStatistics;

-- ==========================================================
-- TEST FUNCTIONS
-- ==========================================================

SELECT 'FUNCTION : CALCULATE AGE' AS TEST;
SELECT fn_CalculateAge(1);

SELECT 'FUNCTION : TOTAL SKILLS' AS TEST;
SELECT fn_TotalSkills(1);

SELECT 'FUNCTION : TOTAL PROJECTS' AS TEST;
SELECT fn_TotalProjects(1);

SELECT 'FUNCTION : TOTAL CERTIFICATES' AS TEST;
SELECT fn_TotalCertificates(1);

SELECT 'FUNCTION : TOTAL APPLICATIONS' AS TEST;
SELECT fn_TotalApplications(1);

SELECT 'FUNCTION : TOTAL OFFERS' AS TEST;
SELECT fn_TotalOffers(1);

SELECT 'FUNCTION : AVERAGE PACKAGE' AS TEST;
SELECT fn_AveragePackage();

SELECT 'FUNCTION : HIGHEST PACKAGE' AS TEST;
SELECT fn_HighestPackage();

SELECT 'FUNCTION : DEPARTMENT STRENGTH' AS TEST;
SELECT fn_DepartmentStrength(1);

SELECT 'FUNCTION : ELIGIBILITY' AS TEST;
SELECT fn_IsEligible(1,1);

-- ==========================================================
-- TEST PROCEDURES
-- ==========================================================

SELECT 'PROCEDURE : PLACEMENT REPORT' AS TEST;
CALL sp_PlacementReport();

-- ==========================================================
-- REPORTS
-- ==========================================================

SELECT 'REPORT : DEPARTMENT STUDENT COUNT' AS TEST;

SELECT
d.DepartmentName,
COUNT(s.StudentID) TotalStudents
FROM Department d
LEFT JOIN Student s
ON d.DepartmentID=s.DepartmentID
GROUP BY d.DepartmentName;

SELECT 'REPORT : COMPANY JOB COUNT' AS TEST;

SELECT
c.CompanyName,
COUNT(j.JobID) TotalJobs
FROM Company c
LEFT JOIN Job j
ON c.CompanyID=j.CompanyID
GROUP BY c.CompanyName;

SELECT 'REPORT : DASHBOARD SUMMARY' AS TEST;

SELECT
(SELECT COUNT(*) FROM Student) TotalStudents,
(SELECT COUNT(*) FROM Company) TotalCompanies,
(SELECT COUNT(*) FROM Job) TotalJobs,
(SELECT COUNT(*) FROM Recruiter) TotalRecruiters,
(SELECT COUNT(*) FROM Skill) TotalSkills,
(SELECT COUNT(*) FROM Application) TotalApplications,
(SELECT COUNT(*) FROM Interview) TotalInterviews,
(SELECT COUNT(*) FROM Offer) TotalOffers;

-- ==========================================================
-- PROJECT COMPLETED
-- ==========================================================

SELECT 'SMART PLACEMENT READINESS & RECRUITMENT PORTAL DATABASE TEST COMPLETED SUCCESSFULLY' AS PROJECT_STATUS;