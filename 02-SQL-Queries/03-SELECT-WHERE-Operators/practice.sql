
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 03
-- TOPIC: SELECT, WHERE AND OPERATORS

USE college;

-- 1. Display all records
SELECT * FROM student_video2;

-- 2. Display selected columns
SELECT name, marks FROM student_video2;

-- 3. WHERE: filter students from Delhi
SELECT *
FROM student_video2
WHERE city = 'Delhi';

-- 4. Comparison operators
SELECT * FROM student_video2 WHERE marks = 85;
SELECT * FROM student_video2 WHERE marks != 85;
SELECT * FROM student_video2 WHERE marks > 80;
SELECT * FROM student_video2 WHERE marks >= 80;
SELECT * FROM student_video2 WHERE marks < 80;
SELECT * FROM student_video2 WHERE marks <= 80;

-- 5. AND: both conditions must be true
SELECT *
FROM student_video2
WHERE city = 'Delhi' AND marks > 50;

-- 6. OR: at least one condition must be true
SELECT *
FROM student_video2
WHERE city = 'Pune' OR city = 'Mumbai';

-- 7. NOT: reverse a condition
SELECT *
FROM student_video2
WHERE NOT city = 'Delhi';

-- 8. BETWEEN: check a range (including both limits)
SELECT *
FROM student_video2
WHERE marks BETWEEN 80 AND 95;

-- 9. IN: match any value in a list
SELECT *
FROM student_video2
WHERE city IN ('Delhi', 'Mumbai');

-- 10. NOT IN: exclude values in a list
SELECT *
FROM student_video2
WHERE city NOT IN ('Delhi', 'Mumbai');

-- 11. LIKE: pattern matching
-- Names starting with A
SELECT *
FROM student_video2
WHERE name LIKE 'A%';

-- Names containing the letter a
SELECT *
FROM student_video2
WHERE name LIKE '%a%';

-- 12. Arithmetic operators
SELECT name, marks, marks + 5 AS bonus_marks
FROM student_video2;

SELECT name, marks, marks - 5 AS reduced_marks
FROM student_video2;

SELECT name, marks, marks * 2 AS doubled_marks
FROM student_video2;

SELECT name, marks, marks / 2 AS half_marks
FROM student_video2;

SELECT name, marks, marks % 2 AS remainder
FROM student_video2;

-- 13. Bitwise operators
SELECT 5 & 3 AS bitwise_and;
SELECT 5 | 3 AS bitwise_or;
