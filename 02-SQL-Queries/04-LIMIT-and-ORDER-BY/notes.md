
# VIDEO 02 - PART 04
# LIMIT AND ORDER BY

## 1. ORDER BY Clause

ORDER BY is used to sort records in ascending or descending order.

Syntax:

```sql
SELECT column_name
FROM table_name
ORDER BY column_name ASC;
```

## 2. Ascending Order (ASC)

ASC arranges records from the smallest value to the largest value.

For text, it generally sorts alphabetically.

Example:

```sql
SELECT *
FROM student_video2
ORDER BY marks ASC;
```

The student with the lowest marks appears first.

## 3. Descending Order (DESC)

DESC arranges records from the largest value to the smallest value.

Example:

```sql
SELECT *
FROM student_video2
ORDER BY marks DESC;
```

The student with the highest marks appears first.

## 4. Multiple Column Sorting

We can sort records using more than one column.

Example:

```sql
SELECT *
FROM student_video2
ORDER BY city ASC, marks DESC;
```

Explanation:

1. First, records are sorted by city alphabetically.
2. Within each city, students are sorted by marks in descending order.

## 5. LIMIT Clause

LIMIT is used to restrict the number of records returned by a query.

Syntax:

```sql
SELECT *
FROM table_name
LIMIT number;
```

Example:

```sql
SELECT *
FROM student_video2
LIMIT 3;
```

This returns only the first three records.

## 6. LIMIT with ORDER BY

We can combine LIMIT and ORDER BY.

Example:

```sql
SELECT *
FROM student_video2
ORDER BY marks DESC
LIMIT 3;
```

This displays the top three students based on marks.

## 7. LIMIT with OFFSET

OFFSET specifies how many records should be skipped before returning rows.

Example:

```sql
SELECT *
FROM student_video2
LIMIT 2 OFFSET 1;
```

This skips the first record and returns the next two records.

Alternative syntax:

```sql
SELECT *
FROM student_video2
LIMIT 1, 2;
```

Here:
- 1 = Number of records to skip.
- 2 = Number of records to return.

## 8. Difference Between ASC and DESC

| ASC | DESC |
|---|---|
| Ascending order | Descending order |
| Smallest to largest | Largest to smallest |
| A to Z | Z to A |
| Default sorting order | Must be specified |

## 9. Important Points

1. ORDER BY sorts the query result.
2. ASC means ascending.
3. DESC means descending.
4. ASC is the default sorting order.
5. LIMIT restricts the number of returned records.
6. OFFSET skips records.
7. ORDER BY and LIMIT can be used together.

## 10. What I Learned

1. Sorting records using ORDER BY.
2. Ascending and descending order.
3. Sorting using multiple columns.
4. Restricting records using LIMIT.
5. Skipping records using OFFSET.
6. Finding top and lowest scoring students.

## 11. Practical Result

Successfully executed ORDER BY and LIMIT queries on the student_video2 table.
