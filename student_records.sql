
-- Student Records Management System Database

-- Create a new database
CREATE DATABASE student_records;

-- Switch to the new database
USE student_records;

-- Table: Students
-- Stores information about students
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,  -- Unique ID for each student
    first_name VARCHAR(100) NOT NULL,           -- Student's first name
    last_name VARCHAR(100) NOT NULL,            -- Student's last name
    email VARCHAR(150) UNIQUE NOT NULL          -- Must be unique (no duplicate emails)
);

-- Table: Courses
-- Stores available courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,   -- Unique ID for each course
    course_name VARCHAR(100) NOT NULL,          -- Name of the course
    credits INT NOT NULL                        -- Number of credits for the course
);


-- Table: Enrollments
-- Links students to courses (Many-to-Many relationship)

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT, -- Unique ID for each enrollment
    student_id INT NOT NULL,                      -- Foreign key from Students
    course_id INT NOT NULL,                       -- Foreign key from Courses
    enrollment_date DATE NOT NULL,                -- When the student enrolled

    -- Define relationships
    CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES Courses(course_id),

    -- Prevent the same student from enrolling in the same course twice
    CONSTRAINT unique_enrollment UNIQUE (student_id, course_id)
);

-- Table: StudentProfiles
-- Extends student info (One-to-One relationship)

CREATE TABLE StudentProfiles (
    profile_id INT PRIMARY KEY AUTO_INCREMENT,   -- Unique ID for profile
    student_id INT UNIQUE NOT NULL,              -- Each student can have only one profile
    date_of_birth DATE,
    address VARCHAR(255),

    -- Relationship: Each profile belongs to exactly one student
    CONSTRAINT fk_profile_student FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

