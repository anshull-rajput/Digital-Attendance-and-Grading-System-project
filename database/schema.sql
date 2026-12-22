-- Digital Attendance and Grading System
-- MySQL 8.0 | Seven core tables | InnoDB
CREATE DATABASE IF NOT EXISTS digital_attendance_grading;
USE digital_attendance_grading;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    hod_name VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_name VARCHAR(80) NOT NULL,
    dept_id INT NOT NULL,
    designation VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
) ENGINE=InnoDB;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_no VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(80) NOT NULL,
    dept_id INT NOT NULL,
    semester INT NOT NULL CHECK (semester BETWEEN 1 AND 8),
    section VARCHAR(5) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    CONSTRAINT fk_student_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
) ENGINE=InnoDB;

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(15) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    semester INT NOT NULL CHECK (semester BETWEEN 1 AND 8),
    dept_id INT NOT NULL,
    faculty_id INT NOT NULL,
    CONSTRAINT fk_course_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_course_faculty
        FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
) ENGINE=InnoDB;

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    UNIQUE (student_id, course_id, academic_year),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
) ENGINE=InnoDB;

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    UNIQUE (student_id, course_id, attendance_date),
    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_attendance_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
) ENGINE=InnoDB;

CREATE TABLE grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_sem_marks DECIMAL(5,2) NOT NULL CHECK (mid_sem_marks BETWEEN 0 AND 20),
    assignment_marks DECIMAL(5,2) NOT NULL CHECK (assignment_marks BETWEEN 0 AND 10),
    end_sem_marks DECIMAL(5,2) NOT NULL CHECK (end_sem_marks BETWEEN 0 AND 70),
    total_marks DECIMAL(5,2),
    letter_grade VARCHAR(2),
    grade_point DECIMAL(3,1),
    UNIQUE (student_id, course_id),
    CONSTRAINT fk_grade_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_grade_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
) ENGINE=InnoDB;

SHOW TABLES;
