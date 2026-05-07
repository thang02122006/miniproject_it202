drop database session04;
CREATE DATABASE session04;
USE session04 ;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    sessions INT
);
CREATE TABLE teacher_course(
teacher_id int ,
foreign key (teacher_id) references teacher (teacher_id),
course_id int ,
foreign key (course_id) references course(course_id)
);

CREATE TABLE Enrollment (
    enrollment_id int primary key auto_increment,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score (
    score_id int primary key,
    mid_score DECIMAL(4,2),
    final_score DECIMAL(4,2),
    foreign key(score_id) references Enrollment(enrollment_id),
    CHECK (mid_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10)
);

-- Phần 2: Nhập dữ liệu ban đầu
INSERT INTO Student(name , dob , email)
VALUE ('Trần Văn Thắng' , '2006-12-02' , 'tranvanthang@gmail.com'),
	('Nguyễn văn A ' , '2006-10-9' , 'nguyenvana@gmail.com'),
    ('Nguyễn văn B ' , '2006-9-8' , 'nguyenvanb@gmail.com'),
    ('Nguyễn văn C ' , '2006-8-7' , 'nguyenvanc@gmail.com'),
    ('Nguyễn văn D ' , '2006-7-6' , 'nguyenvand@gmail.com');
INSERT INTO Course(course_name , description , sessions)
VALUE ('SQL' , 'Khóa học SQL cơ bản' , 16),
	('Python ' , 'Khóa học Python cơ bản' , 29),
    ('HTML CSS ' , 'Khóa học giao diện cơ bản' ,20),
    ('C++ ' , 'Khóa học C++ cơ bản ' , 22),
    ('Javacrip ' , 'Khóa học javacrip cơ bản' , 25);
INSERT INTO Teacher(name , email)
VALUE ('Trần Văn A' , 'tranvana@gmail.com'),
	('Trần Văn B' , 'tranvanb@gmail.com'),
    ('Trần Văn C' , 'tranvanc@gmail.com'),
    ('Trần Văn D' , 'tranvand@gmail.com'),
    ('Trần Văn E' , 'tranvane@gmail.com');
-- Phần 3 : Cập nhật dữ liệu
UPDATE Student
set email = 'tranvana@gmail.com'
WHERE student_id = 2;
UPDATE Course
set description  = 'Khóa học javacrip nâng cao'
WHERE course_name = 'Javacrip';
UPDATE Score
SET final_score = 9.8
WHERE enrollment_id = 1;

-- PHẦN 4: XÓA DỮ LIỆU
DELETE FROM Score
WHERE enrollment_id = 5;

DELETE FROM Enrollment
WHERE enrollment_id = 5;

-- PHẦN 5: TRUY VẤN DỮ LIỆU

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;
    
