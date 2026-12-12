
# SQL Video 2 - Part 8: Subqueries, UNION and Views

## 1. Subquery

A subquery is a query written inside another SQL query.

The inner query executes to provide a result to the outer query.

Example:

```sql
SELECT *
FROM student_video2
WHERE marks > (
    SELECT AVG(marks)
    FROM student_video2
);
```

**Uses:**
- Compare values with an average.
- Find maximum or minimum values.
- Filter data using another query.

## 2. UNION

UNION combines the results of two or more SELECT statements.

Example:

```sql
SELECT name FROM student_video2
WHERE city = 'Mumbai'

UNION

SELECT name FROM student_video2
WHERE city = 'Delhi';
```

**Important rules:**
- Both SELECT statements must have the same number of columns.
- Corresponding columns must have compatible data types.
- UNION removes duplicate rows.

### UNION ALL

UNION ALL combines results without removing duplicates.

## 3. VIEW

A VIEW is a virtual table based on a SQL query.

Example:

```sql
CREATE OR REPLACE VIEW high_scorers AS
SELECT rollno, name, marks
FROM student_video2
WHERE marks > 80;
```

To access a view:

```sql
SELECT * FROM high_scorers;
```

To delete a view:

```sql
DROP VIEW IF EXISTS high_scorers;
```

**Advantages of Views:**
- Simplifies complex queries.
- Helps organize SQL code.
- Can restrict which columns or rows users see.

## Quick Revision

| Concept | Meaning |
|---|---|
| Subquery | Query inside another query |
| UNION | Combines results and removes duplicates |
| UNION ALL | Combines results and keeps duplicates |
| VIEW | Virtual table based on a query |
| DROP VIEW | Deletes a view |
