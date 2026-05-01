CREATE DATABASE EducationDB;
USE EducationDB;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12, 2) NOT NULL
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    teacher_id INT, 
    credits INT NOT NULL,
    tuition_fee DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) 
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Nam', 'Nữ') 
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    date_enroll DATE DEFAULT CURRENT_TIMESTAMP,
    score DECIMAL(4, 2), 
    FOREIGN KEY (student_id) REFERENCES students(id) ,
    FOREIGN KEY (course_id) REFERENCES courses(id) 
);

-- Thêm 3 giảng viên
INSERT INTO teachers (full_name, salary) VALUES
('Nguyễn Văn A', 15000000),
('Trần Thị B', 14000000),
('Lê Văn C', 16000000);

-- Thêm 6 khóa học
INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('Lập trình IT Cơ bản', 1, 3, 3000000), -- Môn IT do GV 1 dạy
('Lập trình Web IT', 1, 4, 4000000), -- Môn IT do GV 1 dạy
('Cơ sở dữ liệu', 2, 3, 3000000),
('Toán rời rạc', 3, 3, 2500000),
('Tiếng Anh giao tiếp', 3, 2, 2000000),
('Kỹ năng mềm', NULL, 1, 1000000); -- Khóa chưa phân công giảng viên

-- Thêm 10 sinh viên
INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Sinh Viên 1', '2005-01-01', 'Nam'),
('Sinh Viên 2', '2005-02-02', 'Nữ'),
('Sinh Viên 3', '2004-03-03', 'Nam'),
('Sinh Viên 4', '2005-04-04', 'Nữ'),
('Sinh Viên 5', '2006-05-05', 'Nam'),
('Sinh Viên 6', '2005-06-06', 'Nữ'),
('Sinh Viên 7', '2004-07-07', 'Nam'),
('Sinh Viên 8', '2005-08-08', 'Nữ'),
('Sinh Viên 9', '2006-09-09', 'Nam'),
('Sinh Viên 10', '2005-10-10', 'Nữ');

-- Thêm 15 lượt đăng ký 
INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2026-05-01', 8.5),
(2, 1, '2026-05-01', 9.0),
(3, 2, '2026-05-01', 7.5),
(4, 2, '2026-05-01', 8.0),
(5, 3, '2026-05-01', 6.5),
(6, 3, '2026-05-01', 7.0),
(7, 4, '2026-05-01', 8.5),
(8, 4, '2026-05-01', 9.5),
(9, 5, '2026-05-01', 5.5),
(10, 5, '2026-05-01', 6.0),
(1, 6, '2026-05-01', 8.0),
(2, 6, '2026-05-01', 7.0),
(3, 3, '2026-05-01', 8.5),
(4, 4, '2026-05-01', NULL), 
(5, 1, '2026-05-01', NULL); 

UPDATE teachers
SET salary = salary * 1.1
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%' 
      AND teacher_id IS NOT NULL
);