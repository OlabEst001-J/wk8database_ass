-- student_db.sql
DROP DATABASE IF EXISTS student_db;
CREATE DATABASE student_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE student_db;

-- Students table
CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  dob DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Student profile (One-to-One)
CREATE TABLE student_profiles (
  student_id INT PRIMARY KEY,
  address VARCHAR(255),
  phone VARCHAR(30),
  emergency_contact VARCHAR(150),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Instructors (One-to-Many)
CREATE TABLE instructors (
  instructor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE,
  hired_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Courses (each course may have one instructor)
CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  title VARCHAR(200) NOT NULL,
  credits INT NOT NULL DEFAULT 3,
  instructor_id INT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Enrollments (Many-to-Many)
CREATE TABLE enrollments (
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  enroll_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  grade VARCHAR(3),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Indexes
CREATE INDEX idx_students_email ON students(email);
CREATE INDEX idx_courses_code ON courses(course_code);

-- Sample data (optional)
INSERT INTO students (first_name, last_name, email, dob) VALUES
  ('Ada', 'Lovelace', 'ada.l@example.com', '1815-12-10'),
  ('Alan', 'Turing', 'alan.t@example.com', '1912-06-23');

INSERT INTO student_profiles (student_id, address, phone, emergency_contact) VALUES
  (1, '1 Computing Rd', '+2348123456789', 'Family: +2348000000001'),
  (2, '2 Logic Ln', '+2348123456790', 'Friend: +2348000000002');

INSERT INTO instructors (first_name, last_name, email, hired_date) VALUES
  ('Grace', 'Hopper', 'grace.h@example.com', '2010-08-01');

INSERT INTO courses (course_code, title, credits, instructor_id) VALUES
  ('CS101', 'Introduction to Computer Science', 3, 1),
  ('CS102', 'Data Structures', 3, 1);

INSERT INTO enrollments (student_id, course_id, enroll_date, grade) VALUES
  (1, 1, '2025-09-01', 'A'),
  (2, 1, '2025-09-01', 'A-'),
  (2, 2, '2025-09-01', NULL);
