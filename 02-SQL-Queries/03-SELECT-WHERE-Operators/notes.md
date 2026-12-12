
# VIDEO 02 - PART 03
# SELECT, WHERE AND OPERATORS

## 1. SELECT Statement

SELECT is used to retrieve data from a database table.

Syntax:

```sql
SELECT column_name
FROM table_name;
```

To display all columns:

```sql
SELECT * FROM student_video2;
```

The * symbol represents all columns.

To display selected columns:

```sql
SELECT name, marks
FROM student_video2;
```

## 2. WHERE Clause

WHERE is used to filter records based on a particular condition.

Example:

```sql
SELECT *
FROM student_video2
WHERE city = 'Delhi';
```

This query displays only students from Delhi.

## 3. Types of Operators

### A. Arithmetic Operators

Used to perform mathematical operations.

| Operator | Meaning |
|---|---|
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |
| % | Modulus (remainder) |

Example:

```sql
SELECT marks + 5
FROM student_video2;
```

### B. Comparison Operators

Used to compare two values.

| Operator | Meaning |
|---|---|
| = | Equal to |
| != | Not equal to |
| > | Greater than |
| >= | Greater than or equal to |
| < | Less than |
| <= | Less than or equal to |

Example:

```sql
SELECT *
FROM student_video2
WHERE marks >= 80;
```

### C. Logical Operators

Used to combine or reverse conditions.

**AND**

Both conditions must be true.

```sql
SELECT *
FROM student_video2
WHERE city = 'Delhi' AND marks > 50;
```

**OR**

At least one condition must be true.

```sql
SELECT *
FROM student_video2
WHERE city = 'Pune' OR city = 'Mumbai';
```

**NOT**

Reverses a condition.

```sql
SELECT *
FROM student_video2
WHERE NOT city = 'Delhi';
```

### D. BETWEEN Operator

Used to select values within a specified range.

Both boundary values are included.

```sql
SELECT *
FROM student_video2
WHERE marks BETWEEN 80 AND 95;
```

### E. IN Operator

Used to match values from a specified list.

```sql
SELECT *
FROM student_video2
WHERE city IN ('Delhi', 'Mumbai');
```

### F. NOT IN Operator

Used to exclude specified values.

```sql
SELECT *
FROM student_video2
WHERE city NOT IN ('Delhi', 'Mumbai');
```

### G. LIKE Operator

Used for pattern matching.

| Pattern | Meaning |
|---|---|
| 'A%' | Starts with A |
| '%a' | Ends with a |
| '%a%' | Contains a |
| '_a%' | Second character is a |

Example:

```sql
SELECT *
FROM student_video2
WHERE name LIKE 'A%';
```

### H. Bitwise Operators

Used to perform operations on the binary representation of numbers.

| Operator | Meaning |
|---|---|
| & | Bitwise AND |
| \| | Bitwise OR |

Example:

```sql
SELECT 5 & 3;
SELECT 5 | 3;
```

## 4. Important Difference

| WHERE | SELECT |
|---|---|
| Filters rows. | Retrieves columns and expressions. |
| Used before GROUP BY in a query. | Specifies what to display. |

## 5. What I Learned

1. Retrieving all and selected columns.
2. Filtering records using WHERE.
3. Arithmetic operators.
4. Comparison operators.
5. Logical operators.
6. BETWEEN, IN and NOT IN.
7. Pattern matching using LIKE.
8. Basic bitwise operators.

## 6. Practical Result

Successfully executed SELECT queries using different conditions and operators on the student_video2 table.
