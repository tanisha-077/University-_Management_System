CREATE DATABASE University;

 -- USE University;

 CREATE TABLE Departments (
     DepartmentID INT PRIMARY KEY,
     DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology');

SELECT * FROM Departments;

INSERT INTO Students VALUES
(1, 'Amit', 'Shah', 'amit@gmail.com', '2004-05-12', '2021-06-15'),
(2, 'Priya', 'Patel', 'priya@gmail.com', '2005-03-20', '2022-07-10'),
(3, 'Rahul', 'Mehta', 'rahul@gmail.com', '2003-08-15', '2020-06-12'),
(4, 'Neha', 'Sharma', 'neha@gmail.com', '2004-11-25', '2023-07-01'),
(5, 'Rohan', 'Joshi', 'rohan@gmail.com', '2005-01-10', '2024-06-20');

SELECT * FROM Students;

INSERT INTO Courses VALUES
(101, 'SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Python', 1, 3),
(104, 'Statistics', 2, 4),
(105, 'Web Development', 3, 3);

SELECT * FROM Courses;

INSERT INTO Instructors VALUES
(1, 'Arjun', 'Varma', 'arjun11@gmail.com', 1, 65000),
(2, 'Sneha', 'Singh', 'sneha.singh@gmail.com', 2, 55000),
(3, 'Pooja', 'Shah', 'pooja123@gmail.com', 1, 75000),
(4, 'Karan', 'Patel', 'karanp@gmail', 3, 60000);

SELECT * FROM Instructors;

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2022-08-05'),
(3, 3, 103, '2021-08-01'),
(4, 4, 102, '2023-08-01'),
(5, 5, 104, '2024-08-01');

SELECT * FROM Enrollments;

INSERT INTO Students VALUES
(6, 'Jay', 'Patel', 'jay@gmail.com',
 '2005-02-10', '2025-06-15');

SELECT * FROM Students;

UPDATE Students
SET FirstName = 'Jayesh'
WHERE StudentID = 6;

DELETE FROM Students
WHERE StudentID = 6;

INSERT INTO Courses VALUES
(106, 'Java ', 1, 4);

SELECT * FROM Courses;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 104;

DELETE FROM Courses
WHERE CourseID = 106;

INSERT INTO Instructors VALUES
(5, 'Priya', 'Patel', 'priya@uni.com', 1, 70000);

SELECT * FROM Instructors;

UPDATE Instructors
SET Salary = 80000
WHERE InstructorID = 5;

DELETE FROM Instructors
WHERE InstructorID = 5;

INSERT INTO Enrollments VALUES
(6, 6, 101, '2025-08-01');

SELECT * FROM Enrollments;

UPDATE Enrollments
SET CourseID = 104
WHERE EnrollmentID = 1;

DELETE FROM Enrollments
WHERE EnrollmentID = 4;

INSERT INTO Departments VALUES
(4, 'Electronics');

SELECT * FROM Departments;

UPDATE Departments
SET DepartmentName = 'Electronics Engineering'
WHERE DepartmentID = 4;

DELETE FROM Departments
WHERE DepartmentID = 4;

SELECT * FROM Students
WHERE EnrollmentDate >= '2023-01-01';

SELECT * FROM Courses C
JOIN Departments D
ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

SELECT S.StudentID, S.FirstName, S.LastName
FROM Students S
JOIN Enrollments E ON S.StudentID = E.StudentID
JOIN Courses C ON E.CourseID = C.CourseID
WHERE C.CourseName IN ('SQL', 'Data Structures')
GROUP BY S.StudentID, S.FirstName, S.LastName
HAVING COUNT(DISTINCT C.CourseName) = 2;

SELECT DISTINCT * FROM Students S
JOIN Enrollments E ON S.StudentID = E.StudentID
JOIN Courses C ON E.CourseID = C.CourseID
WHERE C.CourseName IN ('SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits FROM Courses; 

SELECT MAX(I.Salary) AS MaximumSalary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

SELECT D.DepartmentName, COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
INNER JOIN Courses C
ON D.DepartmentID = C.DepartmentID
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;

SELECT S.StudentID, S.FirstName,S.LastName,C.CourseName FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT S.StudentID, S.FirstName,S.LastName,C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT * FROM Students
WHERE StudentID IN(
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN(
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT StudentID,FirstName,LastName, YEAR(EnrollmentDate) AS EnrollmentYear FROM Students;

SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName FROM Instructors;

SELECT EnrollmentID,CourseID,StudentID,EnrollmentDate, COUNT(*) OVER (ORDER BY EnrollmentDate, EnrollmentID) AS RunningTotal
FROM Enrollments;

SELECT StudentID,FirstName,LastName,EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentStatus
FROM Students;

