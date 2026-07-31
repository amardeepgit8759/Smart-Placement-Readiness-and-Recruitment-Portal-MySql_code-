USE SmartPlacementPortal;

-- ============================================================
-- ADVANCED SQL QUERIES - PART 1
-- Basic Queries, WHERE, ORDER BY, Aggregate Functions
-- ============================================================

-- =============================
-- STUDENT TABLE
-- =============================

-- Q1
SELECT * FROM Student;

-- Q2
SELECT FirstName, LastName
FROM Student;

-- Q3
SELECT *
FROM Student
WHERE CGPA > 8;

-- Q4
SELECT *
FROM Student
WHERE Backlogs = 0;

-- Q5
SELECT *
FROM Student
WHERE DepartmentID = 1;

-- Q6
SELECT *
FROM Student
ORDER BY CGPA DESC;

-- Q7
SELECT *
FROM Student
ORDER BY FirstName;

-- Q8
SELECT COUNT(*)
FROM Student;

-- Q9
SELECT AVG(CGPA)
FROM Student;

-- Q10
SELECT MAX(CGPA)
FROM Student;

-- Q11
SELECT MIN(CGPA)
FROM Student;

-- Q12
SELECT SUM(Backlogs)
FROM Student;

-- Q13
SELECT DISTINCT City
FROM Student;

-- Q14
SELECT *
FROM Student
WHERE City='Noida';

-- Q15
SELECT *
FROM Student
WHERE GraduationYear=2026;

-- =============================
-- COMPANY
-- =============================

-- Q16
SELECT *
FROM Company;

-- Q17
SELECT CompanyName
FROM Company;

-- Q18
SELECT *
FROM Company
ORDER BY CompanyName;

-- Q19
SELECT COUNT(*)
FROM Company;

-- Q20
SELECT *
FROM Company
WHERE Industry='Technology';

-- =============================
-- JOB
-- =============================

-- Q21
SELECT *
FROM Job;

-- Q22
SELECT *
FROM Job
WHERE PackageLPA>10;

-- Q23
SELECT *
FROM Job
ORDER BY PackageLPA DESC;

-- Q24
SELECT MAX(PackageLPA)
FROM Job;

-- Q25
SELECT AVG(PackageLPA)
FROM Job;

-- =============================
-- SKILL
-- =============================

-- Q26
SELECT *
FROM Skill;

-- Q27
SELECT SkillName
FROM Skill;

-- Q28
SELECT COUNT(*)
FROM Skill;

-- =============================
-- APPLICATION
-- =============================

-- Q29
SELECT *
FROM Application;

-- Q30
SELECT *
FROM Application
WHERE Status='Applied';

-- =============================
-- OFFER
-- =============================

-- Q31
SELECT *
FROM Offer;

-- Q32
SELECT *
FROM Offer
WHERE OfferStatus='Pending';

-- =============================
-- INTERVIEW
-- =============================

-- Q33
SELECT *
FROM Interview;

-- Q34
SELECT *
FROM Interview
WHERE Mode='Online';

-- =============================
-- PLACEMENT DRIVE
-- =============================

-- Q35
SELECT *
FROM PlacementDrive;

-- Q36
SELECT *
FROM PlacementDrive
WHERE Status='Upcoming';

-- =============================
-- GROUP BY
-- =============================

-- Q37
SELECT DepartmentID,
COUNT(*)
FROM Student
GROUP BY DepartmentID;

-- Q38
SELECT CompanyID,
COUNT(*)
FROM Job
GROUP BY CompanyID;

-- Q39
SELECT Status,
COUNT(*)
FROM Application
GROUP BY Status;

-- Q40
SELECT OfferStatus,
COUNT(*)
FROM Offer
GROUP BY OfferStatus;

-- =============================
-- HAVING
-- =============================

-- Q41
SELECT DepartmentID,
COUNT(*) TotalStudents
FROM Student
GROUP BY DepartmentID
HAVING COUNT(*)>=1;

-- Q42
SELECT CompanyID,
AVG(PackageLPA)
FROM Job
GROUP BY CompanyID
HAVING AVG(PackageLPA)>10;

-- =============================
-- LIKE
-- =============================

-- Q43
SELECT *
FROM Student
WHERE FirstName LIKE 'A%';

-- Q44
SELECT *
FROM Company
WHERE CompanyName LIKE '%o%';

-- =============================
-- BETWEEN
-- =============================

-- Q45
SELECT *
FROM Student
WHERE CGPA BETWEEN 8 AND 9;

-- Q46
SELECT *
FROM Job
WHERE PackageLPA BETWEEN 10 AND 25;

-- =============================
-- IN
-- =============================

-- Q47
SELECT *
FROM Student
WHERE DepartmentID IN(1,2);

-- Q48
SELECT *
FROM Job
WHERE CompanyID IN(1,2,3);

-- =============================
-- LIMIT
-- =============================

-- Q49
SELECT *
FROM Student
LIMIT 5;

-- Q50
SELECT *
FROM Job
LIMIT 3;