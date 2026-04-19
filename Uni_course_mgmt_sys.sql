CREATE DATABASE University_Course_Management_System;
USE University_Course_Management_System;
TRUNCATE TABLE students;
TRUNCATE TABLE courses;
TRUNCATE TABLE instructors;
TRUNCATE TABLE enrollments;
TRUNCATE TABLE departments;

-- QUERIES
-- 1. Perform CRUD operations on all tables

-- Create students table
DROP TABLE students IF EXISTS;
CREATE TABLE IF NOT EXISTS students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);
INSERT INTO students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
    ('Emma', 'Johnson', 'ejohnson@student.edu', '2004-05-14', '2022-08-20'),
    ('Liam', 'Smith', 'lsmith@student.edu', '2003-11-02', '2022-08-20'),
    ('Olivia', 'Williams', 'owilliams@student.edu', '2005-01-22', '2023-08-18'),
    ('Noah', 'Brown', 'nbrown@student.edu', '2004-07-08', '2022-08-20'),
    ('Ava', 'Jones', 'ajones@student.edu', '2003-03-15', '2021-08-25'),
    ('Ethan', 'Garcia', 'egarcia@student.edu', '2002-09-30', '2021-08-25'),
    ('Sophia', 'Martinez', 'smartinez@student.edu', '2005-04-12', '2023-08-18'),
    ('Mason', 'Rodriguez', 'mrodriguez@student.edu', '2004-12-05', '2023-01-10'),
    ('Isabella', 'Hernandez', 'ihernandez@student.edu', '2003-08-19', '2022-08-20'),
    ('William', 'Lopez', 'wlopez@student.edu', '2004-02-28', '2022-08-20'),
    ('Mia', 'Gonzalez', 'mgonzalez@student.edu', '2005-10-11', '2024-01-15'),
    ('James', 'Wilson', 'jwilson@student.edu', '2003-06-25', '2021-08-25'),
    ('Charlotte', 'Anderson', 'canderson@student.edu', '2004-09-04', '2022-08-20'),
    ('Benjamin', 'Thomas', 'bthomas@student.edu', '2002-12-16', '2021-08-25'),
    ('Amelia', 'Taylor', 'ataylor@student.edu', '2005-03-27', '2023-08-18'),
    ('Lucas', 'Moore', 'lmoore@student.edu', '2004-11-09', '2023-08-18'),
    ('Harper', 'Jackson', 'hjackson@student.edu', '2003-05-21', '2022-01-12'),
    ('Alexander', 'Martin', 'amartin@student.edu', '2004-08-03', '2022-08-20'),
    ('Evelyn', 'Lee', 'elee@student.edu', '2005-07-14', '2023-08-18'),
    ('Michael', 'Perez', 'mperez@student.edu', '2003-01-30', '2021-08-25');
SELECT * FROM students;

-- Create courses table
DROP TABLE courses IF EXISTS;
CREATE TABLE IF NOT EXISTS courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
);
INSERT INTO courses (courseid, coursename, departmentid, credits)
VALUES
    (101, 'Introduction to SQL', 1, 3),
    (102, 'Data Structures', 1, 4),
    (201, 'Calculus I', 2, 4),
    (202, 'Calculus II', 2, 4),
    (203, 'Linear Algebra', 2, 3),
    (204, 'Discrete Math', 2, 3),
    (205, 'Number Theory', 2, 3),
    (206, 'Probability', 2, 3);
SELECT * FROM courses;

-- Create instructors table
DROP TABLE instructors IF EXISTS;
CREATE TABLE IF NOT EXISTS instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES departments (DepartmentID),
);
INSERT INTO instructors (firstname, lastname, email, departmentid, salary)
VALUES
    ('Alan', 'Turing', 'alan@univ.edu', 1, 95000.00),
    ('Grace', 'Hopper', 'grace@univ.edu', 1, 105000.00), 
    ('Katherine', 'Johnson', 'katherine@univ.edu', 2, 88000.00);
SELECT * FROM instructors;

-- Create enrollments table
CREATE TABLE IF NOT EXISTS enrollments (
DROP TABLE enrollments IF EXISTS;
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    Foreign KEY (StudentID) REFERENCES students(StudentID),
);
INSERT INTO enrollments (studentid, courseid, enrollmentdate)
VALUES
    (1, 101, '2023-08-20'),
    (1, 102, '2023-08-20'),
    (2, 101, '2023-08-20'),
    (2, 102, '2023-08-20'),
    (3, 101, '2023-08-20'),
    (3, 102, '2023-08-20'),
    (4, 101, '2023-08-21'),
    (5, 101, '2023-08-21'),
    (6, 101, '2024-01-12'),
    (7, 101, '2024-01-12'),
    (8, 101, '2024-01-13'),
    (9, 101, '2024-01-13'),
    (10, 101, '2024-01-14'),
    (11, 101, '2024-01-14'),
    (12, 201, '2024-01-15'),
    (13, 202, '2024-01-15'),
    (14, 203, '2024-01-15');
SELECT * FROM enrollments;

-- Create departments table
DROP TABLE departments IF EXISTS;
CREATE TABLE IF NOT EXISTS departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);
INSERT INTO departments (departmentname)
VALUES
    ('Computer Science'),
    ('Mathematics'),
    ('Physics');
SELECT * FROM departments;

-- 2. Retrieve students enrolled after 2022
SELECT * FROM students WHERE YEAR(EnrollmentDate) > 2022; 

-- 3. Retrieve courses offered by mathematics department
SELECT c.CourseName FROM courses c JOIN departments d ON c.DepartmentID = d.DepartmentID WHERE d.DepartmentName = "Mathematics";

-- 4. No. of enrolled students in each course, filtering for courses with more than 2 students
 SELECT c.CourseName, c.Credits, n.students_count FROM (SELECT CourseID, COUNT(StudentID) AS students_count FROM enrollments GROUP BY CourseID HAVING students_count > 2) n JOIN courses c ON n.CourseID = c.CourseID;

-- 5. Students enrolled in both Intro to SQL and Data Structures
SELECT s.Firstname FROM students s JOIN enrollments e ON s.StudentID = e.StudentID JOIN courses c ON e.CourseID = c.CourseID WHERE c.coursename IN ("Introduction to SQL", "Data Structures") GROUP BY s.FirstName HAVING COUNT(DISTINCT c.courseid) = 2;

-- 6. Students not enrolled in both Intro to SQL and Data Structures
SELECT firstname FROM students 
WHERE studentid NOT IN (SELECT e.studentid  
FROM enrollments e JOIN courses c ON e.courseid = c.courseid WHERE c.coursename IN ("Introduction to SQL", "Data Structures"));

-- 7. Calc. Avg number of credits for all courses
SELECT AVG(credits) avg_credits FROM courses;

-- 8. Max salary of instructor in CS dept.
SELECT i.FirstName, i.LastName, i.Salary FROM instructors i JOIN departments d ON i.DepartmentID = d.DepartmentID WHERE d.DepartmentName = "Computer Science" ORDER BY i.salary DESC LIMIT 1;

-- 9. No. of students enrolled in each department
SELECT COUNT(s.StudentID) AS student_count, d.DepartmentName 
FROM (SELECT e.StudentID, c.DepartmentID FROM enrollments e RIGHT JOIN courses c ON e.CourseID = c.CourseID) s 
RIGHT JOIN departments d ON s.DepartmentID = d.DepartmentID 
GROUP BY d.DepartmentName;

-- 10. Retrieve students and their corresponding courses
SELECT s.Firstname, s.LastName, ec.CourseName FROM students s JOIN (SELECT e.StudentID, c.CourseName FROM enrollments e JOIN courses c ON e.CourseID = c.CourseID) ec ON s.StudentID = ec.StudentID;

-- 11. Retrieve all students
SELECT s.Firstname, s.LastName, ec.CourseName FROM students s LEFT JOIN (SELECT e.StudentID, c.CourseName FROM enrollments e LEFT JOIN courses c ON e.CourseID = c.CourseID) ec ON s.StudentID = ec.StudentID;

-- 12. Course with more than 10 students enrolled
SELECT c.CourseName, COUNT(e.StudentID) AS student_count FROM enrollments e JOIN courses c ON e.CourseID = c.CourseID GROUP BY c.CourseName HAVING student_count > 10;

-- 13. Extract Year from enrollment
SELECT s.FirstName, s.LastName, se.Enrollment_Year FROM (SELECT StudentID, YEAR(EnrollmentDate) AS Enrollment_Year FROM enrollments) se JOIN students s ON se.StudentID = s.StudentID GROUP BY s.FirstName, s.LastName, se.Enrollment_Year;

-- 14. Concat instructors first and last name
SELECT CONCAT(FirstName, " ", LastName) AS Instructors_FullName FROM Instructors;

-- 15. Calculate Running Total of students enrolled in courses
SELECT c.CourseName, COUNT(e.StudentID), SUM(COUNT(e.StudentID)) OVER(ORDER BY c.CourseName) AS Running_Total FROM courses c JOIN enrollments e ON c.CourseID = e.CourseID GROUP BY c.CourseName; -- SELECT statement, it evaluates all the columns in that list at the exact same time. When it reaches SUM(student_count), it hasn't actually finished creating the student_count alias yet, so it looks at the underlying tables, can't find a column named student_count, and throws an error.

-- 16. Label students as "Senior" if enrollment date is greater than 4 years from current date else junior
SELECT FirstName, LastName,
CASE 
    WHEN TIMESTAMPDIFF(MONTH, EnrollmentDate, CURDATE()) > 48 THEN "Senior"
    ELSE "Junior"
END AS Student_Level
FROM students;