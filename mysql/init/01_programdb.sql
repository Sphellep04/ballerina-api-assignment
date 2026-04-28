CREATE DATABASE IF NOT EXISTS programdb;
USE programdb;

CREATE TABLE IF NOT EXISTS Programmes (
    programme_code    VARCHAR(20) PRIMARY KEY,
    programme_name    VARCHAR(100) NOT NULL,
    NQF_level         VARCHAR(10),
    faculty           VARCHAR(100),
    department        VARCHAR(100),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS Courses (
    course_code    VARCHAR(20) PRIMARY KEY,
    course_name    VARCHAR(100) NOT NULL,
    NQF_level      VARCHAR(10),
    programme_code VARCHAR(20),
    FOREIGN KEY (programme_code) REFERENCES Programmes(programme_code) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Reviews (
    programme_code  VARCHAR(20) PRIMARY KEY,
    review_due_date DATE,
    FOREIGN KEY (programme_code) REFERENCES Programmes(programme_code) ON DELETE CASCADE
);

GRANT ALL PRIVILEGES ON programdb.* TO 'admin'@'%';
FLUSH PRIVILEGES;

-- Sample data
INSERT INTO Programmes (programme_code, programme_name, NQF_level, faculty, department, registration_date) VALUES
('CS101',  'Bachelor of Computer Science',          'NQF7', 'Engineering', 'Computer Science',      '2020-01-15'),
('IT201',  'Bachelor of Information Technology',    'NQF7', 'Engineering', 'Information Technology', '2020-01-15'),
('BUS301', 'Bachelor of Business Administration',   'NQF7', 'Business',    'Management',             '2019-03-10'),
('ENG401', 'Bachelor of Electrical Engineering',    'NQF8', 'Engineering', 'Electrical Engineering', '2021-06-01');

INSERT INTO Courses (course_code, course_name, NQF_level, programme_code) VALUES
('CS111', 'Introduction to Programming',   'NQF5', 'CS101'),
('CS212', 'Data Structures and Algorithms','NQF6', 'CS101'),
('IT111', 'Networking Fundamentals',       'NQF5', 'IT201'),
('BUS111','Business Communication',        'NQF5', 'BUS301');

INSERT INTO Reviews (programme_code, review_due_date) VALUES
('CS101',  '2024-06-30'),
('IT201',  '2025-12-31'),
('BUS301', '2023-09-15'),
('ENG401', '2026-03-01');
