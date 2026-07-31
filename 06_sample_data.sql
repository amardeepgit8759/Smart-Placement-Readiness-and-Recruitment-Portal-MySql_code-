USE SmartPlacementPortal;

-- ============================================================
-- MODULE 6 : SAMPLE DATA
-- ============================================================

-- ============================================================
-- DEPARTMENT
-- ============================================================

INSERT INTO Department (DepartmentCode, DepartmentName)
VALUES
('CSE','Computer Science & Engineering'),
('IT','Information Technology'),
('ECE','Electronics & Communication'),
('EEE','Electrical Engineering'),
('ME','Mechanical Engineering'),
('CE','Civil Engineering'),
('AI','Artificial Intelligence'),
('DS','Data Science');

-- ============================================================
-- COMPANY
-- ============================================================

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
('Google','Technology','https://google.com','hr@google.com','9876543210','Bangalore','Software Company'),

('Microsoft','Technology','https://microsoft.com','hr@microsoft.com','9876543211','Hyderabad','Cloud & Software'),

('Amazon','E-Commerce','https://amazon.com','hr@amazon.com','9876543212','Bangalore','E-Commerce'),

('Infosys','IT Services','https://infosys.com','hr@infosys.com','9876543213','Mysore','IT Services'),

('TCS','IT Services','https://tcs.com','hr@tcs.com','9876543214','Mumbai','Consulting');

-- ============================================================
-- RECRUITER
-- ============================================================

INSERT INTO Recruiter
(
CompanyID,
FirstName,
LastName,
Email,
Phone,
Designation
)
VALUES
(1,'Rahul','Sharma','rahul.google@gmail.com','9000000001','HR'),

(2,'Priya','Singh','priya.microsoft@gmail.com','9000000002','Senior HR'),

(3,'Ankit','Verma','ankit.amazon@gmail.com','9000000003','Recruiter'),

(4,'Neha','Kapoor','neha.infosys@gmail.com','9000000004','HR'),

(5,'Rohit','Mehta','rohit.tcs@gmail.com','9000000005','HR');

-- ============================================================
-- STUDENT
-- ============================================================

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

('2022CSE001','Amardeep','Kumar','Male',
'2004-05-12',
'amardeep@gmail.com',
'9999999991',
'123456',
1,
9.10,
0,
2026,
'Greater Noida',
'Greater Noida',
'Uttar Pradesh',
'201310'),

('2022CSE002','Mohit','Kumar','Male',
'2004-01-15',
'mohit@gmail.com',
'9999999992',
'123456',
1,
8.70,
0,
2026,
'Noida',
'Noida',
'Uttar Pradesh',
'201301'),

('2022CSE003','Anurag','Anand','Male',
'2004-02-10',
'anurag@gmail.com',
'9999999993',
'123456',
1,
8.40,
0,
2026,
'Delhi',
'Delhi',
'Delhi',
'110001');

-- ============================================================
-- SKILLS
-- ============================================================

INSERT INTO Skill
(
SkillName,
SkillCategory
)
VALUES

('Java','Programming'),

('Python','Programming'),

('SQL','Database'),

('React','Frontend'),

('Spring Boot','Backend'),

('Docker','DevOps'),

('Kubernetes','Cloud'),

('AWS','Cloud');

-- ============================================================
-- STUDENT SKILLS
-- ============================================================

INSERT INTO StudentSkill
(
StudentID,
SkillID,
SkillLevel,
ExperienceMonths
)
VALUES

(1,1,'Advanced',24),

(1,2,'Intermediate',18),

(1,3,'Advanced',20),

(1,4,'Advanced',18),

(1,5,'Intermediate',12),

(2,1,'Intermediate',12),

(2,2,'Advanced',24),

(3,3,'Intermediate',10);

-- ============================================================
-- RESUME
-- ============================================================

INSERT INTO Resume
(
StudentID,
ResumeTitle,
ResumeFile
)
VALUES

(1,'Software Engineer Resume','resume_amardeep.pdf'),

(2,'Java Developer Resume','resume_mohit.pdf'),

(3,'Backend Resume','resume_anurag.pdf');

-- ============================================================
-- JOB
-- ============================================================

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

(1,1,'Software Engineer','Full-Time',
'Bangalore',
24.50,
'Java Full Stack Developer',
15,
'2026-08-20'),

(2,2,'Backend Developer','Full-Time',
'Hyderabad',
18.00,
'Spring Boot Developer',
20,
'2026-08-25'),

(3,3,'Cloud Engineer','Intern + FTE',
'Bangalore',
22.00,
'AWS Cloud',
10,
'2026-08-28');

-- ============================================================
-- PLACEMENT DRIVE
-- ============================================================

INSERT INTO PlacementDrive
(
CompanyID,
DriveTitle,
DriveDate,
Venue,
RegistrationDeadline
)
VALUES

(1,'Google Campus Drive',
'2026-09-01',
'Seminar Hall',
'2026-08-20'),

(2,'Microsoft Hiring',
'2026-09-05',
'Auditorium',
'2026-08-25');

-- ============================================================
-- ELIGIBILITY
-- ============================================================

INSERT INTO Eligibility
(
JobID,
MinimumCGPA,
MaximumBacklogs,
GraduationYear,
RequiredSkills
)
VALUES

(1,8.00,0,2026,'Java, SQL, React'),

(2,7.50,0,2026,'Spring Boot, SQL'),

(3,8.20,0,2026,'AWS, Docker');


SHOW TABLES;

SELECT * FROM Department;

SELECT * FROM Student;

SELECT * FROM Company;

SELECT * FROM Job;


