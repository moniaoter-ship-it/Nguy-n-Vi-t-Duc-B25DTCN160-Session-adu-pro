DROP DATABASE IF EXISTS edupro;
CREATE DATABASE edupro;
USE edupro;

CREATE TABLE teachers (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    salary DECIMAL(10,2)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id VARCHAR(10),
    credits INT,
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE students (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    course_id INT,
    date DATE,
    score DECIMAL(5,2)
);

INSERT INTO teachers VALUES
('T01','Nguyen Van A',10000000),
('T02','Tran Thi B',12000000),
('T03','Le Van C',11000000);

INSERT INTO courses VALUES
(1,'Tiếng Anh Giao Tiếp','T02',3,500000),
(2,'Lập trình Web','T01',4,700000),
(3,'Math','T03',3,450000),
(4,'Triết học','T03',2,300000);

INSERT INTO students VALUES
('SV001','Nguyen A','2004-01-01','Male'),
('SV002','Tran B','2005-02-02','Female'),
('SV003','Le C','2006-03-03','Male'),
('SV004','Pham D','2005-04-04','Female'),
('SV005','Hoang E','2003-05-05','Male');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
('SV001',1,'2025-06-01',8.5),
('SV002',1,'2025-06-01',9.5),
('SV003',1,'2025-06-01',9.5),
('SV004',2,'2025-06-02',7.0),
('SV005',3,'2025-06-03',6.5);

SELECT *
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE id = 'SV001'
);

SELECT s.full_name, s.id, e.score
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

SELECT *
FROM students
WHERE id NOT IN (
    SELECT student_id
    FROM enrollments
);

DELETE FROM enrollments
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';