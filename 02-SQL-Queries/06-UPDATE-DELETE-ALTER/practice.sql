
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 06
-- TOPIC: UPDATE, DELETE, TRUNCATE AND ALTER TABLE

USE college;

-- =========================================
-- 1. CREATE A SEPARATE PRACTICE TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS student_video2_lab
LIKE student_video2;

-- Clear only the practice table before copying fresh data
DELETE FROM student_video2_lab;

-- Copy original student records into practice table
INSERT INTO student_video2_lab
SELECT * FROM student_video2;

-- Display practice table
SELECT * FROM student_video2_lab;


-- =========================================
-- 2. UPDATE COMMAND
-- =========================================

-- Change the marks of student with rollno 101
UPDATE student_video2_lab
SET marks = 90
WHERE rollno = 101;

-- Check the updated record
SELECT * FROM student_video2_lab
WHERE rollno = 101;

-- Update the city of student with rollno 102
UPDATE student_video2_lab
SET city = 'Chennai'
WHERE rollno = 102;

-- Display all records
SELECT * FROM student_video2_lab;


-- =========================================
-- 3. DELETE COMMAND
-- =========================================

-- Delete only the record with rollno 106
DELETE FROM student_video2_lab
WHERE rollno = 106;

-- Check remaining records
SELECT * FROM student_video2_lab;


-- =========================================
-- 4. ALTER TABLE - ADD COLUMN
-- =========================================

ALTER TABLE student_video2_lab
ADD COLUMN email VARCHAR(100);

DESCRIBE student_video2_lab;


-- =========================================
-- 5. ALTER TABLE - MODIFY COLUMN
-- =========================================

ALTER TABLE student_video2_lab
MODIFY COLUMN name VARCHAR(100);

DESCRIBE student_video2_lab;


-- =========================================
-- 6. ALTER TABLE - CHANGE COLUMN
-- =========================================

ALTER TABLE student_video2_lab
CHANGE COLUMN email student_email VARCHAR(100);

DESCRIBE student_video2_lab;


-- =========================================
-- 7. ALTER TABLE - DROP COLUMN
-- =========================================

ALTER TABLE student_video2_lab
DROP COLUMN student_email;

DESCRIBE student_video2_lab;


-- =========================================
-- 8. RENAME TABLE
-- =========================================

RENAME TABLE student_video2_lab
TO student_video2_lab_temp;

-- Display renamed table
SELECT * FROM student_video2_lab_temp;

-- Rename it back for future practice
RENAME TABLE student_video2_lab_temp
TO student_video2_lab;


-- =========================================
-- 9. TRUNCATE COMMAND
-- =========================================

-- Create a separate table for truncate practice
CREATE TABLE IF NOT EXISTS truncate_demo (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Remove old demo records, if any
TRUNCATE TABLE truncate_demo;

-- Insert sample records
INSERT INTO truncate_demo (id, name)
VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Charan');

-- Display records before truncation
SELECT * FROM truncate_demo;

-- Remove all records from the demo table
TRUNCATE TABLE truncate_demo;

-- Check the empty table
SELECT * FROM truncate_demo;


-- =========================================
-- 10. FINAL TABLE CHECK
-- =========================================

SELECT * FROM student_video2_lab;
DESCRIBE student_video2_lab;
