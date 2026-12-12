
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 05
-- TOPIC: AGGREGATE FUNCTIONS, GROUP BY AND HAVING

USE college;

-- 1. Display all student records
SELECT * FROM student_video2;

-- 2. COUNT: Count total students
SELECT COUNT(*) AS total_students
FROM student_video2;

-- 3. MAX: Find highest marks
SELECT MAX(marks) AS highest_marks
FROM student_video2;

-- 4. MIN: Find lowest marks
SELECT MIN(marks) AS lowest_marks
FROM student_video2;

-- 5. SUM: Calculate total marks
SELECT SUM(marks) AS total_marks
FROM student_video2;

-- 6. AVG: Calculate average marks
SELECT AVG(marks) AS average_marks
FROM student_video2;

-- 7. COUNT: Count non-NULL marks
SELECT COUNT(marks) AS students_with_marks
FROM student_video2;

-- 8. GROUP BY: Group students by city
SELECT city, COUNT(*) AS total_students
FROM student_video2
GROUP BY city;

-- 9. Find average marks in each city
SELECT city, AVG(marks) AS average_marks
FROM student_video2
GROUP BY city;

-- 10. Find maximum marks in each city
SELECT city, MAX(marks) AS highest_marks
FROM student_video2
GROUP BY city;

-- 11. Find minimum marks in each city
SELECT city, MIN(marks) AS lowest_marks
FROM student_video2
GROUP BY city;

-- 12. Find total marks in each city
SELECT city, SUM(marks) AS total_marks
FROM student_video2
GROUP BY city;

-- 13. HAVING: Filter groups based on average marks
SELECT city, AVG(marks) AS average_marks
FROM student_video2
GROUP BY city
HAVING AVG(marks) > 70;

-- 14. HAVING: Cities with at least 2 students
SELECT city, COUNT(*) AS total_students
FROM student_video2
GROUP BY city
HAVING COUNT(*) >= 2;

-- 15. WHERE and GROUP BY together
SELECT city, AVG(marks) AS average_marks
FROM student_video2
WHERE marks >= 50
GROUP BY city;

-- 16. WHERE, GROUP BY and HAVING together
SELECT city, AVG(marks) AS average_marks
FROM student_video2
WHERE marks >= 50
GROUP BY city
HAVING AVG(marks) > 75;

-- 17. GROUP BY with ORDER BY
SELECT city, AVG(marks) AS average_marks
FROM student_video2
GROUP BY city
ORDER BY average_marks DESC;
