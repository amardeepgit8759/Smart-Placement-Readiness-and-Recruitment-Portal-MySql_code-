USE SmartPlacementPortal;

-- ============================================
-- TABLE 1 : Department
-- ============================================

CREATE TABLE Department (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentCode VARCHAR(10) NOT NULL UNIQUE,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TABLE 2 : Student
-- ============================================

CREATE TABLE Student (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,

    RollNo VARCHAR(20) NOT NULL UNIQUE,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50),

    Gender ENUM('Male','Female','Other'),

    DateOfBirth DATE,

    Email VARCHAR(100) NOT NULL UNIQUE,

    Phone VARCHAR(15) UNIQUE,

    Password VARCHAR(255) NOT NULL,

    DepartmentID INT NOT NULL,

    CGPA DECIMAL(3,2) NOT NULL,

    Backlogs INT DEFAULT 0,

    GraduationYear YEAR NOT NULL,

    Address TEXT,

    City VARCHAR(50),

    State VARCHAR(50),

    Pincode VARCHAR(10),

    ProfilePhoto VARCHAR(255),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT chk_cgpa
        CHECK (CGPA BETWEEN 0 AND 10),

    CONSTRAINT chk_backlogs
        CHECK (Backlogs >= 0),

    CONSTRAINT fk_student_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ============================================
-- TABLE 3 : Company
-- ============================================

CREATE TABLE Company (
    CompanyID INT AUTO_INCREMENT PRIMARY KEY,

    CompanyName VARCHAR(150) NOT NULL UNIQUE,

    Industry VARCHAR(100),

    Website VARCHAR(200),

    Email VARCHAR(100) UNIQUE,

    ContactNumber VARCHAR(15),

    Headquarters VARCHAR(100),

    Description TEXT,

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

USE SmartPlacementPortal;

SHOW TABLES;

DESCRIBE Student;