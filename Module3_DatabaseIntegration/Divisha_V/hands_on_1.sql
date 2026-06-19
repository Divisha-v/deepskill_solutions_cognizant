
--HANDS-ON 1

--Task-1

CREATE DATABASE college_db;
USE college_db;
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    hod_name VARCHAR(100),
    budget DECIMAL(12,2)
);
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_of_birth DATE,
    department_id INT,
    enrollment_year INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    credits INT,
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade CHAR(2),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);
CREATE TABLE professors (
    professor_id INT AUTO_INCREMENT PRIMARY KEY,
    prof_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
-- TASK 2 

-- 1NF ANALYSIS
-- Every column contains atomic values only.
-- Example: first_name stores a single value.
-- A violation would occur if multiple phone numbers
-- were stored in one field such as:
-- '9876543210,9123456780'.

-- 2NF ANALYSIS
-- All tables have primary keys.
-- Every non-key attribute depends completely
-- on the entire primary key.
-- In enrollments, enrollment_date and grade
-- depend on the student-course enrollment record.
-- Therefore no partial dependency exists.

-- 3NF ANALYSIS
-- No transitive dependency exists.
-- Department details are stored separately
-- in the departments table.
-- Students store only department_id.
-- Storing dept_name in students would violate 3NF
-- because dept_name depends on department_id,
-- not directly on student_id.

-- ENROLLMENTS TABLE 3NF ANALYSIS
-- enrollment_id uniquely identifies each enrollment.
-- enrollment_date depends on enrollment_id.
-- grade depends on enrollment_id.
-- No non-key attribute depends on another non-key attribute.
-- Hence the enrollments table satisfies 3NF.

-- TASK 3 
ALTER TABLE students
ADD phone_number VARCHAR(15);

ALTER TABLE courses
ADD max_seats INT DEFAULT 60;
ALTER TABLE enrollments
ADD CONSTRAINT chk_grade
CHECK (
    grade IN ('A','B','C','D','F')
    OR grade IS NULL
);

ALTER TABLE departments
CHANGE hod_name head_of_dept VARCHAR(100);

ALTER TABLE students
DROP COLUMN phone_number;

DESCRIBE departments;
DESCRIBE students;
DESCRIBE courses;
DESCRIBE enrollments;
DESCRIBE professors;
SELECT table_name,
       column_name,
       data_type
FROM information_schema.columns
WHERE table_schema = 'college_db';
