CREATE DATABASE SchoolDB;

USE SchoolDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Grade VARCHAR(10)
);


INSERT INTO Students (StudentID, FirstName, LastName, Age, Grade)
VALUES (1, 'John', 'Doe', 15, '10th');

SELECT * FROM Students;             
SELECT FirstName, Age FROM Students; 

INSERT INTO Students (StudentID, FirstName, LastName, Age, Grade)
VALUES 
(2, 'Alice', 'Smith', 14, '9th'),
(3, 'Robert', 'Johnson', 16, '11th'),
(4, 'Emily', 'Davis', 15, '10th'),
(5, 'Michael', 'Brown', 17, '12th'),
(6, 'Sophia', 'Wilson', 14, '9th'),
(7, 'Daniel', 'Taylor', 16, '11th'),
(8, 'Olivia', 'Anderson', 15, '10th'),
(9, 'James', 'Thomas', 17, '12th'),
(10, 'Emma', 'Moore', 14, '9th');

UPDATE Students
SET Age = 16
WHERE StudentID = 1;

SELECT * FROM Students
WHERE Age > 15 AND Grade = '10th';


CREATE PROCEDURE GetAllStudents
AS
BEGIN
    SELECT * FROM Students;
END;

EXEC GetAllStudents;



CREATE PROCEDURE GetStudentByID
    @StudentID INT
AS
BEGIN
    SELECT * 
    FROM Students
    WHERE StudentID = @StudentID;
END;

EXEC GetStudentByID @StudentID = 1;


CREATE FUNCTION GetStudentFullName (@StudentID INT)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @FullName VARCHAR(100);

    SELECT @FullName = FirstName + ' ' + LastName
    FROM Students
    WHERE StudentID = @StudentID;

    RETURN @FullName;
END;

SELECT dbo.GetStudentFullName(1) AS FullName;



CREATE FUNCTION GetStudentsByGrade (@Grade VARCHAR(10))
RETURNS TABLE
AS
RETURN
(
    SELECT StudentID, FirstName, LastName, Age
    FROM Students
    WHERE Grade = @Grade
);

SELECT * FROM dbo.GetStudentsByGrade('10th');


