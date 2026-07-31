USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 12 : TRANSACTIONS
-- Project : Smart Placement Readiness & Recruitment Portal
-- ==========================================================

-- ==========================================================
-- TRANSACTION 1 : Student Applies for a Job
-- ==========================================================

START TRANSACTION;

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(
    2,
    2,
    2,
    'Applied'
);

COMMIT;

-- Verify
SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 2 : Rollback Example
-- ==========================================================

START TRANSACTION;

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(
    3,
    3,
    3,
    'Applied'
);

ROLLBACK;

-- Verify (record should not exist)
SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 3 : Savepoint Example
-- ==========================================================

START TRANSACTION;

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(1,2,1,'Applied');

SAVEPOINT Step1;

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(2,3,2,'Applied');

SAVEPOINT Step2;

ROLLBACK TO Step1;

COMMIT;

SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 4 : Interview Scheduling
-- ==========================================================

START TRANSACTION;

INSERT INTO Interview
(
    ApplicationID,
    InterviewDate,
    InterviewTime,
    Mode,
    Location
)
VALUES
(
    1,
    '2026-09-20',
    '10:30:00',
    'Online',
    'Google Meet'
);

COMMIT;

SELECT * FROM Interview;

-- ==========================================================
-- TRANSACTION 5 : Offer Generation
-- ==========================================================

START TRANSACTION;

INSERT INTO Offer
(
    ApplicationID,
    OfferDate,
    PackageLPA,
    JoiningDate,
    JobLocation,
    OfferStatus
)
VALUES
(
    1,
    CURDATE(),
    18.50,
    '2027-07-01',
    'Bangalore',
    'Pending'
);

COMMIT;

SELECT * FROM Offer;

-- ==========================================================
-- TRANSACTION 6 : Multiple Applications
-- ==========================================================

START TRANSACTION;

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(3,1,3,'Applied');

INSERT INTO Application
(
    StudentID,
    JobID,
    ResumeID,
    Status
)
VALUES
(2,1,2,'Applied');

COMMIT;

SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 7 : Delete and Rollback
-- ==========================================================

START TRANSACTION;

DELETE FROM Application
WHERE ApplicationID = 2;

ROLLBACK;

SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 8 : Update Package
-- ==========================================================

START TRANSACTION;

UPDATE Offer
SET PackageLPA = 20.50
WHERE OfferID = 1;

COMMIT;

SELECT * FROM Offer;

-- ==========================================================
-- TRANSACTION 9 : Update Application Status
-- ==========================================================

START TRANSACTION;

UPDATE Application
SET Status='Selected'
WHERE ApplicationID=1;

COMMIT;

SELECT * FROM Application;

-- ==========================================================
-- TRANSACTION 10 : Placement Drive Update
-- ==========================================================

START TRANSACTION;

UPDATE PlacementDrive
SET Status='Ongoing'
WHERE DriveID=1;

COMMIT;

SELECT * FROM PlacementDrive;

SELECT * FROM Application;

SELECT * FROM Interview;

SELECT * FROM Offer;

SELECT * FROM PlacementDrive;