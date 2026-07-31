USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 08 : STORED FUNCTIONS
-- Project : Smart Placement Readiness & Recruitment Portal
-- ==========================================================

DELIMITER $$

-- ==========================================================
-- FUNCTION 1 : Calculate Student Age
-- ==========================================================

CREATE FUNCTION fn_CalculateAge(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Age INT;

    SELECT TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE())
    INTO v_Age
    FROM Student
    WHERE StudentID = p_StudentID;

    RETURN v_Age;

END $$


-- ==========================================================
-- FUNCTION 2 : Count Student Skills
-- ==========================================================

CREATE FUNCTION fn_TotalSkills(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM StudentSkill
    WHERE StudentID = p_StudentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 3 : Count Student Projects
-- ==========================================================

CREATE FUNCTION fn_TotalProjects(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM StudentProject
    WHERE StudentID = p_StudentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 4 : Count Certifications
-- ==========================================================

CREATE FUNCTION fn_TotalCertificates(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM Certification
    WHERE StudentID = p_StudentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 5 : Count Applications
-- ==========================================================

CREATE FUNCTION fn_TotalApplications(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM Application
    WHERE StudentID = p_StudentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 6 : Count Offers
-- ==========================================================

CREATE FUNCTION fn_TotalOffers(p_StudentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM Offer o
    JOIN Application a
    ON o.ApplicationID=a.ApplicationID
    WHERE a.StudentID=p_StudentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 7 : Average Package
-- ==========================================================

CREATE FUNCTION fn_AveragePackage()
RETURNS DECIMAL(8,2)
DETERMINISTIC
BEGIN

    DECLARE v_Avg DECIMAL(8,2);

    SELECT AVG(PackageLPA)
    INTO v_Avg
    FROM Offer;

    RETURN IFNULL(v_Avg,0);

END $$


-- ==========================================================
-- FUNCTION 8 : Highest Package
-- ==========================================================

CREATE FUNCTION fn_HighestPackage()
RETURNS DECIMAL(8,2)
DETERMINISTIC
BEGIN

    DECLARE v_Max DECIMAL(8,2);

    SELECT MAX(PackageLPA)
    INTO v_Max
    FROM Offer;

    RETURN IFNULL(v_Max,0);

END $$


-- ==========================================================
-- FUNCTION 9 : Department Strength
-- ==========================================================

CREATE FUNCTION fn_DepartmentStrength(p_DepartmentID INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE v_Total INT;

    SELECT COUNT(*)
    INTO v_Total
    FROM Student
    WHERE DepartmentID=p_DepartmentID;

    RETURN IFNULL(v_Total,0);

END $$


-- ==========================================================
-- FUNCTION 10 : Student Eligibility
-- ==========================================================

CREATE FUNCTION fn_IsEligible
(
    p_StudentID INT,
    p_JobID INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN

    DECLARE v_CGPA DECIMAL(3,2);
    DECLARE v_Backlogs INT;

    DECLARE v_MinCGPA DECIMAL(3,2);
    DECLARE v_MaxBacklogs INT;

    SELECT CGPA,Backlogs
    INTO v_CGPA,v_Backlogs
    FROM Student
    WHERE StudentID=p_StudentID;

    SELECT MinimumCGPA,MaximumBacklogs
    INTO v_MinCGPA,v_MaxBacklogs
    FROM Eligibility
    WHERE JobID=p_JobID;

    IF(v_CGPA>=v_MinCGPA AND v_Backlogs<=v_MaxBacklogs)
    THEN
        RETURN 'Eligible';
    ELSE
        RETURN 'Not Eligible';
    END IF;

END $$

DELIMITER ;
-- Student Age
SELECT fn_CalculateAge(1);

-- Total Skills
SELECT fn_TotalSkills(1);

-- Total Projects
SELECT fn_TotalProjects(1);

-- Total Certificates
SELECT fn_TotalCertificates(1);

-- Total Applications
SELECT fn_TotalApplications(1);

-- Total Offers
SELECT fn_TotalOffers(1);

-- Average Package
SELECT fn_AveragePackage();

-- Highest Package
SELECT fn_HighestPackage();

-- Department Strength
SELECT fn_DepartmentStrength(1);

-- Eligibility Check
SELECT fn_IsEligible(1,1);