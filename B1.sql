CREATE DATABASE IF NOT EXISTS b1;
USE b1;

DROP TABLE IF EXISTS Result;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    birthday DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    lessons_count INT CHECK (lessons_count > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_id, course_id), -- Đảm bảo sinh viên không đăng ký trùng khóa học
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);


INSERT INTO Student (student_name, birthday, email) VALUES 
('Tran Huu Nhat', '2004-05-20', 'nhat.th@gmail.com'),
('Nguyen Van A', '2003-01-15', 'a.nguyen@gmail.com'),
('Le Thi B', '2004-11-02', 'b.le@gmail.com'),
('Pham Minh C', '2002-06-30', 'c.pham@gmail.com'),
('Hoang An D', '2004-09-12', 'd.hoang@gmail.com');

INSERT INTO Instructor (instructor_name, email) VALUES 
('GV Nguyen Van Chuyen', 'chuyen.nv@daihoc.edu.vn'),
('GV Tran Thi Ly', 'ly.tt@daihoc.edu.vn'),
('GV Le Minh Quan', 'quan.lm@daihoc.edu.vn'),
('GV Pham Thanh Ha', 'ha.pt@daihoc.edu.vn'),
('GV Do Anh Tu', 'tu.da@daihoc.edu.vn');

INSERT INTO Course (course_name, description, lessons_count, instructor_id) VALUES 
('SQL Basic', 'Học SQL cơ bản', 12, 1),
('Java Web', 'Lập trình Web với Java', 30, 2),
('Python Data', 'Phân tích dữ liệu', 25, 3),
('Frontend Basic', 'HTML, CSS, JS', 20, 4),
('Mobile App', 'Lập trình Android/iOS', 35, 5);

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES 
(1, 1, '2024-01-10'),
(1, 2, '2024-01-12'),
(2, 1, '2024-01-10'),
(3, 3, '2024-01-15'),
(4, 5, '2024-01-20');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.0),
(2, 1, 6.5, 7.5),
(3, 3, 9.0, 9.5),
(4, 5, 5.0, 6.0);

SET SQL_SAFE_UPDATES = 0;

UPDATE Student SET email = 'nhat@gmail.com' WHERE student_id = 1;

UPDATE Course SET description = 'Học SQL chuyên sâu từ cơ bản đến nâng cao' WHERE course_id = 1;

UPDATE Result SET final_score = 7.0 WHERE student_id = 4 AND course_id = 5;

DELETE FROM Result WHERE student_id = 4 AND course_id = 5;

DELETE FROM Enrollment WHERE student_id = 4 AND course_id = 5;

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;