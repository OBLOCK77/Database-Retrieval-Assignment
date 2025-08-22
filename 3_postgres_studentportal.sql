-- PostgreSQL Student Portal with GPA Rules
CREATE DATABASE student_portal_pg;
\c student_portal_pg;

CREATE TABLE Students (
  student_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  enrollment_year INT NOT NULL
);

CREATE TABLE Courses (
  course_id SERIAL PRIMARY KEY,
  code VARCHAR(10) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL,
  credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE Enrollments (
  enrollment_id SERIAL PRIMARY KEY,
  student_id INT NOT NULL REFERENCES Students(student_id),
  course_id INT NOT NULL REFERENCES Courses(course_id),
  grade CHAR(2) CHECK (grade IN ('A','B','C','D','F')),
  UNIQUE(student_id, course_id)
);

-- GPA calculation view
CREATE VIEW StudentGPA AS
SELECT s.student_id, s.name,
       ROUND(SUM(
         CASE e.grade
           WHEN 'A' THEN 4.0
           WHEN 'B' THEN 3.0
           WHEN 'C' THEN 2.0
           WHEN 'D' THEN 1.0
           WHEN 'F' THEN 0.0
         END * c.credits
       ) / NULLIF(SUM(c.credits),0), 2) AS gpa
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.name;
