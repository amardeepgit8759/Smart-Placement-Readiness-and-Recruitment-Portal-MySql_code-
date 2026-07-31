USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 09 : STORED PROCEDURES
-- Project : Smart Placement Readiness & Recruitment Portal
-- ==========================================================

DELIMITER $$

-- ==========================================================
-- PROCEDURE 1 : Add Student
-- ==========================================================

CREATE PROCEDURE sp_AddStudent(

IN p_RollNo VARCHAR(20),
IN p_FirstName VARCHAR(50),
IN p_LastName VARCHAR(50),
IN p_Gender ENUM('Male','Female','Other'),
IN p_DOB DATE,
IN p_Email VARCHAR(100),
IN p_Phone VARCHAR(15),
IN p_Password VARCHAR(255),
IN p_DepartmentID INT,
IN p_CGPA DECIMAL(3,2),
IN p_Backlogs INT,
IN p_GraduationYear YEAR,
IN p_Address TEXT,
IN p_City VARCHAR(50),
IN p_State VARCHAR(50),
IN p_Pincode VARCHAR(10)

)

BEGIN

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
GraduationYear,
Address,
City,
State,
Pincode
)

VALUES
(
p_RollNo,
p_FirstName,
p_LastName,
p_Gender,
p_DOB,
p_Email,
p_Phone,
p_Password,
p_DepartmentID,
p_CGPA,
p_Backlogs,
p_GraduationYear,
p_Address,
p_City,
p_State,
p_Pincode
);

END $$

-- ==========================================================
-- PROCEDURE 2 : Add Company
-- ==========================================================

CREATE PROCEDURE sp_AddCompany(

IN p_Name VARCHAR(150),
IN p_Industry VARCHAR(100),
IN p_Website VARCHAR(200),
IN p_Email VARCHAR(100),
IN p_Contact VARCHAR(15),
IN p_HQ VARCHAR(100),
IN p_Description TEXT

)

BEGIN

INSERT INTO Company
(
CompanyName,
Industry,
Website,
Email,
ContactNumber,
Headquarters,
Description
)

VALUES
(
p_Name,
p_Industry,
p_Website,
p_Email,
p_Contact,
p_HQ,
p_Description
);

END $$

-- ==========================================================
-- PROCEDURE 3 : Add Skill
-- ==========================================================

CREATE PROCEDURE sp_AddSkill(

IN p_SkillName VARCHAR(100),
IN p_Category VARCHAR(100)

)

BEGIN

INSERT INTO Skill
(
SkillName,
SkillCategory
)

VALUES
(
p_SkillName,
p_Category
);

END $$

-- ==========================================================
-- PROCEDURE 4 : Assign Skill to Student
-- ==========================================================

CREATE PROCEDURE sp_AssignSkill(

IN p_StudentID INT,
IN p_SkillID INT,
IN p_Level ENUM('Beginner','Intermediate','Advanced','Expert'),
IN p_Experience INT

)

BEGIN

INSERT INTO StudentSkill
(
StudentID,
SkillID,
SkillLevel,
ExperienceMonths
)

VALUES
(
p_StudentID,
p_SkillID,
p_Level,
p_Experience
);

END $$

-- ==========================================================
-- PROCEDURE 5 : Add Job
-- ==========================================================

CREATE PROCEDURE sp_AddJob(

IN p_CompanyID INT,
IN p_RecruiterID INT,
IN p_Title VARCHAR(100),
IN p_Type ENUM('Full-Time','Internship','Intern + FTE'),
IN p_Location VARCHAR(100),
IN p_Package DECIMAL(5,2),
IN p_Description TEXT,
IN p_Vacancy INT,
IN p_Deadline DATE

)

BEGIN

INSERT INTO Job
(
CompanyID,
RecruiterID,
JobTitle,
JobType,
Location,
PackageLPA,
JobDescription,
Vacancy,
ApplicationDeadline
)

VALUES
(
p_CompanyID,
p_RecruiterID,
p_Title,
p_Type,
p_Location,
p_Package,
p_Description,
p_Vacancy,
p_Deadline
);

END $$

-- ==========================================================
-- PROCEDURE 6 : Apply For Job
-- ==========================================================

CREATE PROCEDURE sp_ApplyJob(

IN p_StudentID INT,
IN p_JobID INT,
IN p_ResumeID INT

)

BEGIN

INSERT INTO Application
(
StudentID,
JobID,
ResumeID
)

VALUES
(
p_StudentID,
p_JobID,
p_ResumeID
);

END $$

-- ==========================================================
-- PROCEDURE 7 : Schedule Interview
-- ==========================================================

CREATE PROCEDURE sp_ScheduleInterview(

IN p_ApplicationID INT,
IN p_Date DATE,
IN p_Time TIME,
IN p_Mode ENUM('Online','Offline'),
IN p_Location VARCHAR(150)

)

BEGIN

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
p_ApplicationID,
p_Date,
p_Time,
p_Mode,
p_Location
);

END $$

-- ==========================================================
-- PROCEDURE 8 : Generate Offer
-- ==========================================================

CREATE PROCEDURE sp_GenerateOffer(

IN p_ApplicationID INT,
IN p_Date DATE,
IN p_Package DECIMAL(5,2),
IN p_Joining DATE,
IN p_Location VARCHAR(100)

)

BEGIN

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
p_ApplicationID,
p_Date,
p_Package,
p_Joining,
p_Location
);

END $$

-- ==========================================================
-- PROCEDURE 9 : Update Application Status
-- ==========================================================

CREATE PROCEDURE sp_UpdateApplicationStatus(

IN p_ApplicationID INT,
IN p_Status ENUM(
'Applied',
'Shortlisted',
'Rejected',
'Interview',
'Selected',
'Offered'
)

)

BEGIN

UPDATE Application

SET Status=p_Status

WHERE ApplicationID=p_ApplicationID;

END $$

-- ==========================================================
-- PROCEDURE 10 : Placement Report
-- ==========================================================

CREATE PROCEDURE sp_PlacementReport()

BEGIN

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

END $$

DELIMITER ;
SHOW PROCEDURE STATUS
WHERE Db='SmartPlacementPortal';

CALL sp_AddSkill('Machine Learning','AI');
CALL sp_AddCompany(
'Oracle',
'Technology',
'https://oracle.com',
'hr@oracle.com',
'9999999999',
'Bangalore',
'Oracle Database'
);

CALL sp_AddStudent(
'2022CSE004',
'Kapil',
'Kumar',
'Male',
'2004-06-10',
'kapil@gmail.com',
'8888888888',
'123456',
1,
8.90,
0,
2026,
'Noida',
'Noida',
'UP',
'201301'
);

CALL sp_ApplyJob(
1,
1,
1
);

CALL sp_UpdateApplicationStatus(
1,
'Interview'
);

CALL sp_ScheduleInterview(
1,
'2026-09-10',
'10:00:00',
'Online',
'Google Meet'
);
CALL sp_GenerateOffer(
1,
'2026-09-15',
24.50,
'2027-07-01',
'Bangalore'
);

CALL sp_PlacementReport();