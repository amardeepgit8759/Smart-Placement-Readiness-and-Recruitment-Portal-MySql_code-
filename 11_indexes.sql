USE SmartPlacementPortal;

-- ==========================================================
-- MODULE 11 : INDEXES
-- Project : Smart Placement Readiness & Recruitment Portal
-- ==========================================================

-- ==========================================================
-- STUDENT TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_student_rollno
ON Student(RollNo);

CREATE INDEX idx_student_email
ON Student(Email);

CREATE INDEX idx_student_department
ON Student(DepartmentID);

CREATE INDEX idx_student_cgpa
ON Student(CGPA);

CREATE INDEX idx_student_graduation
ON Student(GraduationYear);

-- ==========================================================
-- COMPANY TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_company_name
ON Company(CompanyName);

CREATE INDEX idx_company_industry
ON Company(Industry);

-- ==========================================================
-- JOB TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_job_title
ON Job(JobTitle);

CREATE INDEX idx_job_company
ON Job(CompanyID);

CREATE INDEX idx_job_package
ON Job(PackageLPA);

CREATE INDEX idx_job_status
ON Job(Status);

CREATE INDEX idx_job_deadline
ON Job(ApplicationDeadline);

-- ==========================================================
-- RECRUITER TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_recruiter_company
ON Recruiter(CompanyID);

CREATE INDEX idx_recruiter_email
ON Recruiter(Email);

-- ==========================================================
-- SKILL TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_skill_name
ON Skill(SkillName);

CREATE INDEX idx_skill_category
ON Skill(SkillCategory);

-- ==========================================================
-- STUDENT SKILL TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_studentskill_student
ON StudentSkill(StudentID);

CREATE INDEX idx_studentskill_skill
ON StudentSkill(SkillID);

-- ==========================================================
-- APPLICATION TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_application_student
ON Application(StudentID);

CREATE INDEX idx_application_job
ON Application(JobID);

CREATE INDEX idx_application_status
ON Application(Status);

CREATE INDEX idx_application_date
ON Application(AppliedDate);

-- ==========================================================
-- PLACEMENT DRIVE TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_drive_company
ON PlacementDrive(CompanyID);

CREATE INDEX idx_drive_date
ON PlacementDrive(DriveDate);

CREATE INDEX idx_drive_status
ON PlacementDrive(Status);

-- ==========================================================
-- INTERVIEW TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_interview_application
ON Interview(ApplicationID);

CREATE INDEX idx_interview_date
ON Interview(InterviewDate);

CREATE INDEX idx_interview_mode
ON Interview(Mode);

-- ==========================================================
-- OFFER TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_offer_application
ON Offer(ApplicationID);

CREATE INDEX idx_offer_package
ON Offer(PackageLPA);

CREATE INDEX idx_offer_status
ON Offer(OfferStatus);

-- ==========================================================
-- EDUCATION TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_education_student
ON Education(StudentID);

CREATE INDEX idx_education_qualification
ON Education(Qualification);

-- ==========================================================
-- CERTIFICATION TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_certification_student
ON Certification(StudentID);

CREATE INDEX idx_certification_name
ON Certification(CertificateName);

-- ==========================================================
-- STUDENT PROJECT TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_project_student
ON StudentProject(StudentID);

CREATE INDEX idx_project_title
ON StudentProject(ProjectTitle);

-- ==========================================================
-- RESUME TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_resume_student
ON Resume(StudentID);

-- ==========================================================
-- RESUME VERSION TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_resumeversion_resume
ON ResumeVersion(ResumeID);

-- ==========================================================
-- ELIGIBILITY TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_eligibility_job
ON Eligibility(JobID);

CREATE INDEX idx_eligibility_cgpa
ON Eligibility(MinimumCGPA);

-- ==========================================================
-- SHORTLIST TABLE INDEXES
-- ==========================================================

CREATE INDEX idx_shortlist_application
ON ShortlistedStudent(ApplicationID);


SHOW INDEX FROM Student;

SHOW INDEX FROM Company;

SHOW INDEX FROM Job;

SHOW INDEX FROM Application;

SHOW INDEX FROM Interview;

SHOW INDEX FROM Offer;

SELECT
TABLE_NAME,
INDEX_NAME,
COLUMN_NAME
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA='SmartPlacementPortal'
ORDER BY TABLE_NAME;