
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 07
-- TOPIC: SQL JOINS

USE college;

-- =========================================
-- 1. DISPLAY BOTH TABLES
-- =========================================

SELECT * FROM employee_video2;
SELECT * FROM department_video2;


-- =========================================
-- 2. INNER JOIN
-- =========================================

-- Displays only matching records from both tables

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name,
    department_video2.dept_name
FROM employee_video2
INNER JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;


-- =========================================
-- 3. LEFT JOIN
-- =========================================

-- Displays all employees and matching department details

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name,
    department_video2.dept_name
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;


-- =========================================
-- 4. RIGHT JOIN
-- =========================================

-- Displays all departments and matching employee details

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name,
    department_video2.dept_name
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;


-- =========================================
-- 5. FULL OUTER JOIN
-- =========================================

-- MySQL does not directly support FULL OUTER JOIN.
-- We can simulate it using LEFT JOIN and RIGHT JOIN with UNION.

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name,
    department_video2.dept_name
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id

UNION

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name,
    department_video2.dept_name
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;


-- =========================================
-- 6. LEFT EXCLUSIVE JOIN
-- =========================================

-- Displays employees without a matching department

SELECT
    employee_video2.emp_id,
    employee_video2.emp_name
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id
WHERE department_video2.dept_id IS NULL;


-- =========================================
-- 7. RIGHT EXCLUSIVE JOIN
-- =========================================

-- Displays departments without matching employees

SELECT
    department_video2.dept_id,
    department_video2.dept_name
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id
WHERE employee_video2.emp_id IS NULL;


-- =========================================
-- 8. SELF JOIN
-- =========================================

-- Create a separate employee hierarchy table

CREATE TABLE IF NOT EXISTS employee_manager_demo (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);

-- Insert sample employee and manager records
INSERT INTO employee_manager_demo
(emp_id, emp_name, manager_id)
VALUES
(1, 'Arun', NULL),
(2, 'Bala', 1),
(3, 'Charan', 1),
(4, 'David', 2);

-- Display the hierarchy table
SELECT * FROM employee_manager_demo;

-- Join the table with itself to display employees and managers

SELECT
    employee.emp_name AS employee_name,
    manager.emp_name AS manager_name
FROM employee_manager_demo AS employee
LEFT JOIN employee_manager_demo AS manager
ON employee.manager_id = manager.emp_id;
