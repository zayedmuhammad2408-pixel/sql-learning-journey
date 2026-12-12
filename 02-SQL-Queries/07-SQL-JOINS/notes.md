
# VIDEO 02 - PART 07
# SQL JOINS

## 1. What is a JOIN?

A JOIN is used to combine records from two or more tables based on a related column.

Example:

We have two tables:
- employee_video2
- department_video2

Both tables contain the dept_id column.

We can use JOIN to display employee details along with department names.

## 2. INNER JOIN

INNER JOIN returns only the matching records from both tables.

Syntax:

```sql
SELECT columns
FROM table1
INNER JOIN table2
ON table1.common_column = table2.common_column;
```

Example:

```sql
SELECT employee_video2.emp_name,
       department_video2.dept_name
FROM employee_video2
INNER JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;
```

## 3. LEFT JOIN

LEFT JOIN returns all records from the left table and matching records from the right table.

If there is no match, the right table columns contain NULL.

Example:

```sql
SELECT *
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;
```

## 4. RIGHT JOIN

RIGHT JOIN returns all records from the right table and matching records from the left table.

If there is no match, the left table columns contain NULL.

Example:

```sql
SELECT *
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;
```

## 5. FULL OUTER JOIN

FULL OUTER JOIN returns all records from both tables.

Matching records are combined. Non-matching records are also included.

Important:

MySQL does not directly support FULL OUTER JOIN.

We can simulate it using LEFT JOIN and RIGHT JOIN with UNION.

Example:

```sql
SELECT *
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id

UNION

SELECT *
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id;
```

## 6. LEFT EXCLUSIVE JOIN

Returns records from the left table that do not have matching records in the right table.

Example:

```sql
SELECT *
FROM employee_video2
LEFT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id
WHERE department_video2.dept_id IS NULL;
```

## 7. RIGHT EXCLUSIVE JOIN

Returns records from the right table that do not have matching records in the left table.

Example:

```sql
SELECT *
FROM employee_video2
RIGHT JOIN department_video2
ON employee_video2.dept_id = department_video2.dept_id
WHERE employee_video2.emp_id IS NULL;
```

## 8. SELF JOIN

SELF JOIN is used to join a table with itself.

It is useful for displaying relationships within the same table, such as employees and their managers.

Example:

```sql
SELECT
    employee.emp_name AS employee_name,
    manager.emp_name AS manager_name
FROM employee_manager_demo AS employee
LEFT JOIN employee_manager_demo AS manager
ON employee.manager_id = manager.emp_id;
```

## 9. Difference Between Joins

| JOIN | Meaning |
|---|---|
| INNER JOIN | Only matching records |
| LEFT JOIN | All left records and matching right records |
| RIGHT JOIN | All right records and matching left records |
| FULL OUTER JOIN | All records from both tables |
| SELF JOIN | Joins a table with itself |

## 10. Important Points

1. JOIN combines data from multiple tables.
2. INNER JOIN returns matching records.
3. LEFT JOIN keeps all records from the left table.
4. RIGHT JOIN keeps all records from the right table.
5. MySQL simulates FULL OUTER JOIN using UNION.
6. SELF JOIN joins a table with itself.
7. ON specifies the matching condition.

## 11. What I Learned

1. Meaning of SQL JOIN.
2. INNER JOIN.
3. LEFT JOIN.
4. RIGHT JOIN.
5. FULL OUTER JOIN simulation.
6. LEFT and RIGHT exclusive joins.
7. SELF JOIN.

## 12. Practical Result

Successfully practised different SQL JOIN operations using employee, department and employee-manager tables.
