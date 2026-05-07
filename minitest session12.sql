CREATE DATABASE minitest_session12;
USE minitest_session12;

CREATE TABLE Department(
	dept_id VARCHAR(5) PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Student(
	student_id VARCHAR(6) PRIMARY KEY,
    full_name VARCHAR(50),
    gender VARCHAR(10),
    birth_date DATE,
    dept_id VARCHAR(5),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Course(
	course_id VARCHAR(6) PRIMARY KEY,
    course_name  VARCHAR(50),
    credits INT
);

CREATE TABLE Enrollment(
	student_id VARCHAR(6) ,
    course_id VARCHAR(6),
    score DECIMAL(4,2),
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
	FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

CREATE VIEW ViewStudentBasic AS
SELECT 
    s.student_id,
    s.full_name,
    d.dept_name
FROM Student s
JOIN Department d
ON s.dept_id = d.dept_id;

SELECT student_id, full_name, dept_name
FROM ViewStudentBasic;

CREATE INDEX idxFullName
ON Student(full_name);

DROP PROCEDURE IF EXISTS GetStudentsIT;
DELIMITER $$
CREATE PROCEDURE GetStudentsIT()
BEGIN
    SELECT 
        s.student_id,
        s.full_name,
        s.gender,
        s.birth_date,
        d.dept_name
    FROM Student s
    JOIN Department d
        ON s.dept_id = d.dept_id
    WHERE d.dept_name = 'Information Technology';
END $$

DELIMITER ;
CALL GetStudentsIT();


