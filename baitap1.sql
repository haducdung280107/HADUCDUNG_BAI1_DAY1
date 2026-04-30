CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(255) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL,
    tuition_fee DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES 
('Nguyen Van IT', 15000000),
('Tran Thi IT', 16000000),
('Le Van C', 14000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES 
('SQL Basic', 1, 3, 3000000),
('Java Advanced', 1, 4, 4500000),
('Python for Data', 2, 3, 3500000),
('Web Design', 2, 2, 2000000),
('Networking', 3, 3, 3000000),
('Cloud Computing', NULL, 4, 5000000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES 
('Nguyen An', '2004-01-01', 'Male'),
('Tran Binh', '2004-02-02', 'Female'),
('Le Chi', '2004-03-03', 'Male'),
('Pham Danh', '2004-04-04', 'Male'),
('Hoang Giang', '2004-05-05', 'Female'),
('Vu Huong', '2004-06-06', 'Female'),
('Do Khoa', '2004-07-07', 'Male'),
('Bui Linh', '2004-08-08', 'Female'),
('Dang Minh', '2004-09-09', 'Male'),
('Ngo Nam', '2004-10-10', 'Male');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES 
(1, 1, '2024-01-10', 8.5),
(2, 1, '2024-01-10', 7.0),
(3, 2, '2024-01-11', 9.0),
(4, 2, '2024-01-11', 6.5),
(5, 3, '2024-01-12', 8.0),
(6, 3, '2024-01-12', 7.5),
(7, 4, '2024-01-13', 10.0),
(8, 4, '2024-01-13', 5.5),
(9, 5, '2024-01-14', 8.0),
(10, 5, '2024-01-14', 7.0),
(1, 2, '2024-01-15', 8.0),
(2, 3, '2024-01-15', 6.0),
(3, 4, '2024-01-15', 9.5),
(4, 6, '2024-01-16', NULL),
(5, 6, '2024-01-16', NULL);

UPDATE teachers 
SET salary = salary * 1.1 
WHERE full_name LIKE '%IT%';