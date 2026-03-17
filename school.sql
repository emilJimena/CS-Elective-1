-- Create Database
CREATE DATABASE IF NOT EXISTS school;
USE school;

-- Drop existing tables to start fresh
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS subject;
DROP TABLE IF EXISTS program;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    account_type ENUM('admin', 'staff', 'teacher', 'student') NOT NULL,
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    updated_by INT,
    INDEX idx_username (username)
);

-- Create Subject Table
CREATE TABLE IF NOT EXISTS subject (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    unit INT NOT NULL
);

-- Create Program Table
CREATE TABLE IF NOT EXISTS program (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    years INT NOT NULL
);

-- Sample Data for Subject
INSERT INTO subject (code, title, unit) VALUES
('MATH101', 'Basic Mathematics', 3),
('ENG101', 'English Language', 4),
('SCI101', 'General Science', 3),
('HIST101', 'History of the World', 2);

-- Sample Data for Program
INSERT INTO program (code, title, years) VALUES
('BS-IT', 'Bachelor of Science in Information Technology', 4),
('BS-EDUC', 'Bachelor of Science in Education', 4),
('BS-NURS', 'Bachelor of Science in Nursing', 4),
('AA-BUS', 'Associate of Arts in Business', 2);

-- Sample Data for Users. Passwords: 123456 (hashed with password_hash)
INSERT INTO users (username, password, account_type, created_on, created_by, updated_on, updated_by) VALUES
('admin', '$2y$10$Ds7t7WtTkEHyfXEI/4LMDuDkZrea5fAMU/RWpiPhiY8byFZgGri2W', 'admin', NOW(), 1, NOW(), 1),
('staff1', '$2y$10$Ds7t7WtTkEHyfXEI/4LMDuDkZrea5fAMU/RWpiPhiY8byFZgGri2W', 'staff', NOW(), 1, NOW(), 1),
('teacher1', '$2y$10$Ds7t7WtTkEHyfXEI/4LMDuDkZrea5fAMU/RWpiPhiY8byFZgGri2W', 'teacher', NOW(), 1, NOW(), 1),
('student1', '$2y$10$Ds7t7WtTkEHyfXEI/4LMDuDkZrea5fAMU/RWpiPhiY8byFZgGri2W', 'student', NOW(), 1, NOW(), 1);
