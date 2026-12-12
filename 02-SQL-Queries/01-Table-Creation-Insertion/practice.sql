
-- SQL LEARNING JOURNEY
-- VIDEO 02: TABLE CREATION AND INSERTION
-- PART 01: CREATE TABLE, INSERT, SELECT

-- Select the database
USE college;

-- Create a separate table for Video 2 practice
CREATE TABLE IF NOT EXISTS student_video2 (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    grade CHAR(2),
    city VARCHAR(50)
);

-- Insert student records
INSERT INTO student_video2
(rollno, name, marks, grade, city)
VALUES
(101, 'Anil', 78, 'C', 'Pune'),
(102, 'Bhumika', 93, 'A', 'Mumbai'),
(103, 'Chetan', 85, 'B', 'Mumbai'),
(104, 'Dhruv', 96, 'A', 'Delhi'),
(105, 'Emanuel', 12, 'F', 'Delhi'),
(106, 'Farah', 82, 'B', 'Delhi');

-- Display all student records
SELECT * FROM student_video2;
