USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 10 : TRIGGERS
-- Project : Smart Placement Readiness & Recruitment Portal
-- ==========================================================

DELIMITER $$

-- ==========================================================
-- TRIGGER 1 : Validate CGPA Before Student Insert
-- ==========================================================

CREATE TRIGGER trg_CheckCGPA_Insert
BEFORE INSERT ON Student
FOR EACH ROW
BEGIN
    IF NEW.CGPA < 0 OR NEW.CGPA > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'CGPA must be between 0 and 10';
    END IF;
END $$

-- ==========================================================
-- TRIGGER 2 : Validate CGPA Before Student Update
-- ==========================================================

CREATE TRIGGER trg_CheckCGPA_Update
BEFORE UPDATE ON Student
FOR EACH ROW
BEGIN
    IF NEW.CGPA < 0 OR NEW.CGPA > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'CGPA must be between 0 and 10';
    END IF;
END $$

-- ==========================================================
-- TRIGGER 3 : Prevent Negative Package
-- ==========================================================

CREATE TRIGGER trg_CheckPackage
BEFORE INSERT ON Offer
FOR EACH ROW
BEGIN
    IF NEW.PackageLPA <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Package must be greater than zero';
    END IF;
END $$

-- ==========================================================
-- TRIGGER 4 : Auto Update Application Status
-- ==========================================================

CREATE TRIGGER trg_OfferCreated
AFTER INSERT ON Offer
FOR EACH ROW
BEGIN

    UPDATE Application
    SET Status='Offered'
    WHERE ApplicationID=NEW.ApplicationID;

END $$

-- ==========================================================
-- TRIGGER 5 : Interview Scheduled
-- ==========================================================

CREATE TRIGGER trg_InterviewScheduled
AFTER INSERT ON Interview
FOR EACH ROW
BEGIN

    UPDATE Application
    SET Status='Interview'
    WHERE ApplicationID=NEW.ApplicationID;

END $$

-- ==========================================================
-- TRIGGER 6 : Prevent Duplicate Resume
-- ==========================================================

CREATE TRIGGER trg_OneResumePerStudent
BEFORE INSERT ON Resume
FOR EACH ROW
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM Resume
        WHERE StudentID=NEW.StudentID
    )
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Student already has an active resume';

    END IF;

END $$

-- ==========================================================
-- TRIGGER 7 : Default Vacancy
-- ==========================================================

CREATE TRIGGER trg_DefaultVacancy
BEFORE INSERT ON Job
FOR EACH ROW
BEGIN

    IF NEW.Vacancy<=0 THEN
        SET NEW.Vacancy=1;
    END IF;

END $$

-- ==========================================================
-- TRIGGER 8 : Prevent Past Drive Date
-- ==========================================================

CREATE TRIGGER trg_CheckDriveDate
BEFORE INSERT ON PlacementDrive
FOR EACH ROW
BEGIN

    IF NEW.DriveDate<CURDATE() THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Drive date cannot be in the past';

    END IF;

END $$

-- ==========================================================
-- TRIGGER 9 : Prevent Duplicate Skill
-- ==========================================================

CREATE TRIGGER trg_DuplicateSkill
BEFORE INSERT ON StudentSkill
FOR EACH ROW
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM StudentSkill
        WHERE StudentID=NEW.StudentID
        AND SkillID=NEW.SkillID
    )

    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Skill already assigned';

    END IF;

END $$

-- ==========================================================
-- TRIGGER 10 : Auto Update Resume Upload Time
-- ==========================================================

CREATE TRIGGER trg_ResumeUpdate
BEFORE UPDATE ON Resume
FOR EACH ROW
BEGIN

    SET NEW.UploadedOn=CURRENT_TIMESTAMP;

END $$

DELIMITER ;

INSERT INTO Student
(
RollNo,
FirstName,
LastName,
Gender,
DateOfBirth,
Email,
Phone,
Password,
DepartmentID,
CGPA,
Backlogs,
GraduationYear
)
VALUES
(
'2022CSE999',
'Test',
'Student',
'Male',
'2004-01-01',
'test@test.com',
'9999999999',
'123456',
1,
12.00,
0,
2026
);
INSERT INTO Resume
(StudentID,ResumeTitle,ResumeFile)
VALUES
(1,'Resume','resume.pdf');
INSERT INTO StudentSkill
(StudentID,SkillID,SkillLevel,ExperienceMonths)
VALUES
(1,1,'Advanced',12);

INSERT INTO Offer
(
ApplicationID,
OfferDate,
PackageLPA,
JoiningDate,
JobLocation
)

VALUES
(
1,
CURDATE(),
-5,
'2027-07-01',
'Bangalore'
);