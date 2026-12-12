
-- SQL LEARNING JOURNEY
-- VIDEO 02: PART 02
-- TOPIC: KEYS AND CONSTRAINTS

USE college;

-- 1. Create department table
CREATE TABLE IF NOT EXISTS department_video2 (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(40) NOT NULL UNIQUE
);

-- 2. Create employee table
CREATE TABLE IF NOT EXISTS employee_video2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 20000,
    age INT CHECK (age >= 18),
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES department_video2(dept_id)
);

-- 3. Insert department records
INSERT IGNORE INTO department_video2
(dept_id, dept_name)
VALUES
(10, 'AI & DS'),
(20, 'CSE'),
(30, 'ECE');

-- 4. Insert employee records
INSERT IGNORE INTO employee_video2
(emp_id, emp_name, email, salary, age, dept_id)
VALUES
(1, 'Asha', 'asha@example.com', 30000, 20, 10),
(2, 'Ravi', 'ravi@example.com', DEFAULT, 21, 20),
(3, 'Kiran', 'kiran@example.com', 25000, 22, 10);

-- 5. Display department records
SELECT * FROM department_video2;

-- 6. Display employee records
SELECT * FROM employee_video2;

-- 7. Display table structure
DESCRIBE employee_video2;
