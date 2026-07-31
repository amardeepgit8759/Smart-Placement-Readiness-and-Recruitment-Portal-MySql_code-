USE SmartPlacementPortal;

-- ==========================================================
-- ADVANCED SQL QUERIES - PART 3
-- Window Functions | CTE | Procedures | Analytics
-- ==========================================================

-- ==========================================================
-- WINDOW FUNCTIONS
-- ==========================================================

-- Q91 ROW_NUMBER
SELECT
StudentID,
FirstName,
CGPA,
ROW_NUMBER() OVER(ORDER BY CGPA DESC) AS RankNo
FROM Student;

------------------------------------------------------------

-- Q92 RANK
SELECT
StudentID,
FirstName,
CGPA,
RANK() OVER(ORDER BY CGPA DESC) AS StudentRank
FROM Student;

------------------------------------------------------------

-- Q93 DENSE_RANK
SELECT
StudentID,
FirstName,
CGPA,
DENSE_RANK() OVER(ORDER BY CGPA DESC) AS DenseRank
FROM Student;

------------------------------------------------------------

-- Q94 NTILE
SELECT
StudentID,
FirstName,
CGPA,
NTILE(4) OVER(ORDER BY CGPA DESC) AS Quartile
FROM Student;

------------------------------------------------------------

-- Q95 Running Average
SELECT
StudentID,
CGPA,
AVG(CGPA) OVER(
ORDER BY StudentID
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS RunningAverage
FROM Student;

------------------------------------------------------------

-- ==========================================================
-- COMMON TABLE EXPRESSIONS (CTE)
-- ==========================================================

-- Q96
WITH TopStudents AS
(
SELECT *
FROM Student
WHERE CGPA>=8.5
)
SELECT *
FROM TopStudents;

------------------------------------------------------------

-- Q97
WITH HighPackageJobs AS
(
SELECT *
FROM Job
WHERE PackageLPA>=15
)
SELECT *
FROM HighPackageJobs;

------------------------------------------------------------

-- ==========================================================
-- STORED PROCEDURES
-- ==========================================================

-- Q98
CALL sp_PlacementReport();

------------------------------------------------------------

-- Q99
CALL sp_AddSkill(
'Artificial Intelligence',
'AI'
);

------------------------------------------------------------

-- Q100
CALL sp_UpdateApplicationStatus(
1,
'Selected'
);

------------------------------------------------------------

-- ==========================================================
-- STORED FUNCTIONS
-- ==========================================================

-- Q101
SELECT
StudentID,
fn_CalculateAge(StudentID)
FROM Student;

------------------------------------------------------------

-- Q102
SELECT
StudentID,
fn_TotalSkills(StudentID)
FROM Student;

------------------------------------------------------------

-- Q103
SELECT
StudentID,
fn_IsEligible(StudentID,1)
FROM Student;

------------------------------------------------------------

-- ==========================================================
-- ANALYTICS
-- ==========================================================

-- Q104 Department Wise Students
SELECT
d.DepartmentName,
COUNT(*) TotalStudents
FROM Student s
JOIN Department d
ON s.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;

------------------------------------------------------------

-- Q105 Company Wise Jobs
SELECT
c.CompanyName,
COUNT(*) TotalJobs
FROM Job j
JOIN Company c
ON j.CompanyID=c.CompanyID
GROUP BY c.CompanyName;

------------------------------------------------------------

-- Q106 Average Package Company Wise
SELECT
c.CompanyName,
AVG(j.PackageLPA)
FROM Job j
JOIN Company c
ON j.CompanyID=c.CompanyID
GROUP BY c.CompanyName;

------------------------------------------------------------

-- Q107 Highest Package Company Wise
SELECT
c.CompanyName,
MAX(j.PackageLPA)
FROM Job j
JOIN Company c
ON j.CompanyID=c.CompanyID
GROUP BY c.CompanyName;

------------------------------------------------------------

-- Q108 Students With Skills
SELECT
s.FirstName,
COUNT(ss.SkillID) TotalSkills
FROM Student s
LEFT JOIN StudentSkill ss
ON s.StudentID=ss.StudentID
GROUP BY s.StudentID;

------------------------------------------------------------

-- ==========================================================
-- INTERVIEW ANALYTICS
-- ==========================================================

-- Q109
SELECT
Mode,
COUNT(*)
FROM Interview
GROUP BY Mode;

------------------------------------------------------------

-- Q110
SELECT
OverallStatus,
COUNT(*)
FROM Interview
GROUP BY OverallStatus;

------------------------------------------------------------

-- ==========================================================
-- OFFER ANALYTICS
-- ==========================================================

-- Q111
SELECT
OfferStatus,
COUNT(*)
FROM Offer
GROUP BY OfferStatus;

------------------------------------------------------------

-- Q112
SELECT
AVG(PackageLPA)
FROM Offer;

------------------------------------------------------------

-- ==========================================================
-- SUBQUERY
-- ==========================================================

-- Q113
SELECT *
FROM Student
WHERE CGPA>
(
SELECT AVG(CGPA)
FROM Student
);

------------------------------------------------------------

-- Q114
SELECT *
FROM Job
WHERE PackageLPA=
(
SELECT MAX(PackageLPA)
FROM Job
);

------------------------------------------------------------

-- ==========================================================
-- EXISTS
-- ==========================================================

-- Q115
SELECT *
FROM Company c
WHERE EXISTS
(
SELECT *
FROM Job j
WHERE j.CompanyID=c.CompanyID
);

------------------------------------------------------------

-- ==========================================================
-- NOT EXISTS
-- ==========================================================

-- Q116
SELECT *
FROM Student s
WHERE NOT EXISTS
(
SELECT *
FROM Resume r
WHERE r.StudentID=s.StudentID
);

------------------------------------------------------------

-- ==========================================================
-- DATE FUNCTIONS
-- ==========================================================

-- Q117
SELECT CURDATE();

------------------------------------------------------------

-- Q118
SELECT NOW();

------------------------------------------------------------

-- Q119
SELECT YEAR(CURDATE());

------------------------------------------------------------

-- ==========================================================
-- STRING FUNCTIONS
-- ==========================================================

-- Q120
SELECT
UPPER(FirstName)
FROM Student;

------------------------------------------------------------

-- Q121
SELECT
LOWER(FirstName)
FROM Student;

------------------------------------------------------------

-- Q122
SELECT
CONCAT(FirstName,' ',LastName)
FROM Student;

------------------------------------------------------------

-- ==========================================================
-- NUMERIC FUNCTIONS
-- ==========================================================

-- Q123
SELECT ROUND(AVG(CGPA),2)
FROM Student;

------------------------------------------------------------

-- Q124
SELECT CEIL(AVG(CGPA))
FROM Student;

------------------------------------------------------------

-- Q125
SELECT FLOOR(AVG(CGPA))
FROM Student;

------------------------------------------------------------

-- ==========================================================
-- DASHBOARD QUERIES
-- ==========================================================

-- Q126 Total Students
SELECT COUNT(*) TotalStudents
FROM Student;

------------------------------------------------------------

-- Q127 Total Companies
SELECT COUNT(*) TotalCompanies
FROM Company;

------------------------------------------------------------

-- Q128 Total Jobs
SELECT COUNT(*) TotalJobs
FROM Job;

------------------------------------------------------------

-- Q129 Total Applications
SELECT COUNT(*) TotalApplications
FROM Application;

------------------------------------------------------------

-- Q130 Total Offers
SELECT COUNT(*) TotalOffers
FROM Offer;