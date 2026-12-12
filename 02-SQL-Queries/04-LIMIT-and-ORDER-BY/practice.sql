
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 04
-- TOPIC: LIMIT AND ORDER BY

USE college;

-- 1. Display all student records
SELECT * FROM student_video2;

-- 2. Sort marks in ascending order
SELECT *
FROM student_video2
ORDER BY marks ASC;

-- 3. Sort marks in descending order
SELECT *
FROM student_video2
ORDER BY marks DESC;

-- 4. Sort student names alphabetically
SELECT *
FROM student_video2
ORDER BY name ASC;

-- 5. Sort cities alphabetically
SELECT *
FROM student_video2
ORDER BY city ASC;

-- 6. Sort by city first and marks second
SELECT *
FROM student_video2
ORDER BY city ASC, marks DESC;

-- 7. Display only the first 3 records
SELECT *
FROM student_video2
LIMIT 3;

-- 8. Display the student with the highest marks
SELECT *
FROM student_video2
ORDER BY marks DESC
LIMIT 1;

-- 9. Display the student with the lowest marks
SELECT *
FROM student_video2
ORDER BY marks ASC
LIMIT 1;

-- 10. Display the top 3 students
SELECT *
FROM student_video2
ORDER BY marks DESC
LIMIT 3;

-- 11. Display the second and third records
SELECT *
FROM student_video2
LIMIT 1, 2;

-- 12. Alternative LIMIT OFFSET syntax
SELECT *
FROM student_video2
LIMIT 2 OFFSET 1;
