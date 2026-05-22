-- 1.Create DB
CREATE DATABASE ITI_Management_System;
GO
USE ITI_Management_System;
GO
-- Create tables
CREATE TABLE Topic(
Topic_ID INT Primary Key ,
Topic_Name varchar(50) NOT NULL );

CREATE TABLE Department(
Dept_ID INT Primary Key,
Dept_Name varchar(50) NOT NULL,
HireDate Date NOT NULL ,
InsID_Manager  INT);

CREATE TABLE Student(
St_ID INT Primary Key ,
Fname varchar(30) NOT NULL ,
Lname varchar(30) NOT NULL ,
Age INT ,
St_Address varchar(200) NOT NULL ,
Dept_ID INT,

CONSTRAINT FK_Student_Dept 
     FOREIGN KEY (Dept_ID) REFERENCES Department (Dept_ID)
);

CREATE TABLE [Dependent](
St_ID INT ,
Dep_Name varchar(50) NOT NULL,
Relation varchar(50) NOT NULL,

CONSTRAINT PK_Dependent
     Primary Key ( St_ID , Dep_Name),

CONSTRAINT FK_Student_Dependent
     FOREIGN KEY (St_ID) REFERENCES Student (St_ID)
  );

  CREATE TABLE Course(
  Crs_ID INT Primary Key ,
  Crs_Name varchar(50) NOT NULL,
  Duration INT ,
  [Description] varchar(300),
  Topic_ID INT ,

  CONSTRAINT FK_Course_Topic
       FOREIGN KEY (Topic_ID) REFERENCES Topic ( Topic_ID)
);

CREATE TABLE Instructor(
Ins_ID INT Primary Key ,
Fname varchar(30) NOT NULL ,
Lname varchar(30) NOT NULL ,
Salary DECIMAL (10,2) NOT NULL,
Bonus  DECIMAL (10,2) DEFAULT 0 ,
Hour_Rate DECIMAL (6,2) ,
Total_Salary AS ( Salary + ISNULL(Bonus ,0)) ,
Dept_ID INT ,

CONSTRAINT FK_Instructor_Department
     FOREIGN KEY (Dept_ID) REFERENCES Department (Dept_ID)
);

CREATE TABLE Instructor_Phone (
Ins_ID INT NOT NULL,
Ins_Phone varchar(20) NOT NULL,

CONSTRAINT PK_InstrPhone
     Primary Key ( Ins_ID , Ins_Phone),

CONSTRAINT FK_InstrPhone_Instr
     FOREIGN KEY (Ins_ID) REFERENCES Instructor (Ins_ID)
);


CREATE TABLE Dept_Locaion(
Dept_ID INT NOT NULL,
Building varchar(50) NOT NULL ,
Room_Num varchar(50) NOT NULL ,

CONSTRAINT PK_DeptLocation
     Primary Key (Dept_ID , Building , Room_Num) ,

CONSTRAINT FK_Dept_DeptLoc
     FOREIGN KEY (Dept_ID) REFERENCES Department ( Dept_ID)
 );


 CREATE TABLE Student_Course(
 St_ID INT NOT NULL ,
 Crs_ID INT NOT NULL ,
 Grade DECIMAL (5,2) ,

 CONSTRAINT PK_StudentCourses 
      PRIMARY KEY (St_ID, Crs_ID),
 CONSTRAINT FK_StCourses_Student 
      FOREIGN KEY (St_ID) REFERENCES Student (St_ID),
 CONSTRAINT FK_StCourses_Course
      FOREIGN KEY (Crs_ID) REFERENCES Course (Crs_ID)
);


 CREATE TABLE Instructor_Course (
 Ins_ID INT NOT NULL,
 Crs_ID INT NOT NULL,
 Evaluation VARCHAR(200), 

 CONSTRAINT PK_InstructorCourse 
      PRIMARY KEY (Ins_ID, Crs_ID),
 CONSTRAINT FK_InsCourses_Instructor 
      FOREIGN KEY (Ins_ID) REFERENCES Instructor (Ins_ID),
 CONSTRAINT FK_InsCourses_Course
      FOREIGN KEY (Crs_ID) REFERENCES Course (Crs_ID)
);


ALTER TABLE Department
ADD CONSTRAINT FK_Dept_Manager
    FOREIGN KEY (InsID_Manager) REFERENCES Instructor(Ins_ID);

SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';

-- DML 
-- Insert values 

INSERT INTO Topic (Topic_ID, Topic_Name) VALUES 
(1, 'Data Structure'),
(2, 'Databases'),
(3, 'Operating Systems'),
(4, 'Network'),
(5, 'Algorithms');

INSERT INTO Department (Dept_ID, Dept_Name, HireDate, InsID_Manager) VALUES
(10, 'Computer Science (CS)',        '2021-09-01', NULL),
(20, 'Information Technology (IT)',  '2022-03-15', NULL),
(30, 'Information Systems (IS)',     '2023-06-10', NULL),
(40, 'Artificial Intelligence (AI)', '2024-01-20', NULL),
(50, 'Software Engineering (SW)',    '2025-11-05', NULL);


INSERT INTO Student (St_ID, Fname, Lname, Age, St_Address, Dept_ID) VALUES
(1, 'Esraa',  'Yehia',   20, 'Mansoura',    10),
(2, 'Asmaa',  'Yehia',   22, 'Cairo',       30),
(3, 'Haneen', 'Atiya',   20, 'Alex',        30),
(4, 'Salma',  'Mekawi',  23, 'Mansoura',    40),
(5, 'Aya',    'Ayman',   21, 'Tanta',       50);

INSERT INTO Dependent (St_ID, Dep_Name, Relation) VALUES
(1, 'Yehia Abdelmohsen',   'Father'),
(2, 'Lobna Youssef',       'Mother'),
(3, 'Youssef Atiya',       'Brother'),
(4, 'Asherf Mekawi',       'Brother'),
(5, 'farah Ayman',         'Sister');

INSERT INTO Course (Crs_ID, Crs_Name, Duration, [Description], Topic_ID) VALUES
(101, 'Intro to Data Structure',  40, 'Basic data structures and algorithms',       1),
(102, 'Database Design',          50, 'ER modeling and relational databases',       2),
(103, 'OS Fundamentals',          45, 'Process management and memory management',   3),
(104, 'Network Basics',           35, 'Network protocols and infrastructure',       4),
(105, 'Algorithm Analysis',       30, 'Complexity analysis and sorting algorithms', 5);

INSERT INTO Instructor (Ins_ID, Fname, Lname, Salary, Bonus, Hour_Rate, Dept_ID) VALUES
(1, 'Mohamed',   'Handosa',  9000, 1000, 50, 10),
(2, 'Mohamed',  'Haggag',   8000, 1500, 60, 20),
(3, 'Rami',      'Mohamed',  7500, 500,  45, 30),
(4, 'Asmaa',     'Nagib',    5500, 2000, 70, 40),
(5, 'Taher',     'ELadly',   6500, 1200, 55, 50);

UPDATE Department SET InsID_Manager = 1 WHERE Dept_ID = 10;
UPDATE Department SET InsID_Manager = 2 WHERE Dept_ID = 20;
UPDATE Department SET InsID_Manager = 3 WHERE Dept_ID = 30;
UPDATE Department SET InsID_Manager = 4 WHERE Dept_ID = 40;
UPDATE Department SET InsID_Manager = 5 WHERE Dept_ID = 50;

INSERT INTO Instructor_Phone (Ins_ID, Ins_Phone) VALUES
(1, '01001234567'),
(1, '01101234567'),
(2, '01201234567'),
(3, '01001112233'),
(4, '01551234567'),
(5, '01221234567');

INSERT INTO Dept_Locaion (Dept_ID, Building, Room_Num) VALUES
(10, 'Building A', '101'),
(10, 'Building A', '102'),
(20, 'Building B', '201'),
(30, 'Building C', '301'),
(40, 'Building D', '401'),
(50, 'Building E', '501');


INSERT INTO Student_Course (St_ID, Crs_ID, Grade) VALUES
(1, 101, 98.5),
(1, 102, 99.0),
(2, 102, 96.0),
(2, 103, 97.5),
(3, 103, 94.0),
(3, 104, 95.0),
(4, 104, 82.0),
(4, 105, 80.0),
(5, 101, 70.0),
(5, 105, 88.0);

INSERT INTO Instructor_Course (Ins_ID, Crs_ID, Evaluation) VALUES
(1, 101, 'Excellent'),
(2, 102, 'Very Good'),
(3, 103, 'Good'),
(4, 104, 'Excellent'),
(5, 105, 'Very Good'),
(1, 105, 'Good');

-- Select 

Select * from Student;

Select Fname , Lname , Dept_ID FROM Student;

Select Fname , Lname , Age FROM Student where Age > 20;

Select Fname , Lname  FROM Student ORDER BY Fname ASC;

Select Fname , Lname , Salary FROM Instructor Where Salary > 5000;

Select Fname + ' ' +  Lname  As FullName FROM Student;

-- Aggregate Functions

Select COUNT (*) AS Total_Students from Student;

Select AVG(Salary) As AvgSalary from Instructor;

Select MAX(Salary) AS Max_Salary, MIN(Salary) AS Min_Salary FROM Instructor;

Select SUM(Salary) AS Total_Salary from Instructor;

Select Total_Salary from Instructor;

-- GROUP BY + HAVING

SELECT Dept_ID, COUNT(*) AS Num_Students
FROM Student
GROUP BY Dept_ID;


SELECT Department.Dept_ID, Department.Dept_Name, COUNT(*) AS Num_Students
FROM Student
JOIN Department ON Student.Dept_ID = Department.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name;