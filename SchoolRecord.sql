CREATE DATABASE SchoolRecords;
GO
USE SchoolRecords;
GO
CREATE TABLE Students (
    StudentId INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL
);
CREATE TABLE Courses (
    CourseId INT IDENTITY PRIMARY KEY,
    CourseName NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Enrolments (
    StudentId INT NOT NULL REFERENCES Students(StudentId),
    CourseId INT NOT NULL REFERENCES Courses(CourseId),
    Mark INT NULL CHECK (Mark BETWEEN 0 AND 100),
    PRIMARY KEY (StudentId, CourseId)
);
INSERT INTO Students (FullName) VALUES ('Test Student A'), ('Test Student B');
INSERT INTO Courses (CourseName) VALUES ('Programming'), ('Databases');
INSERT INTO Enrolments VALUES (1, 1, 75), (1, 2, 62), (2, 1, 48);
GO
CREATE VIEW StudentMarks AS
SELECT s.StudentId, s.FullName, c.CourseName, e.Mark
FROM Enrolments e
JOIN Students s ON s.StudentId = e.StudentId
JOIN Courses c ON c.CourseId = e.CourseId;
GO
CREATE PROCEDURE GetStudentMarks @StudentId INT AS
SELECT FullName, CourseName, Mark FROM StudentMarks
WHERE StudentId = @StudentId;
GO