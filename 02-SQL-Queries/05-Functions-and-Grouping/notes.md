
# VIDEO 02 - PART 05
# AGGREGATE FUNCTIONS, GROUP BY AND HAVING

## 1. Aggregate Functions

Aggregate functions perform calculations on a group of rows and return a single result.

There are five important aggregate functions in SQL.

### A. COUNT()

COUNT() is used to count records.

Example:

```sql
SELECT COUNT(*)
FROM student_video2;
```

This returns the total number of rows.

### B. MAX()

MAX() is used to find the maximum value.

```sql
SELECT MAX(marks)
FROM student_video2;
```

### C. MIN()

MIN() is used to find the minimum value.

```sql
SELECT MIN(marks)
FROM student_video2;
```

### D. SUM()

SUM() is used to calculate the total of numeric values.

```sql
SELECT SUM(marks)
FROM student_video2;
```

### E. AVG()

AVG() is used to calculate the average of numeric values.

```sql
SELECT AVG(marks)
FROM student_video2;
```

## 2. GROUP BY Clause

GROUP BY is used to group rows that have the same values in specified columns.

It is commonly used with aggregate functions.

Syntax:

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name;
```

Example:

```sql
SELECT city, COUNT(*)
FROM student_video2
GROUP BY city;
```

This counts the number of students in each city.

## 3. HAVING Clause

HAVING is used to filter groups created by GROUP BY.

Syntax:

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

Example:

```sql
SELECT city, AVG(marks)
FROM student_video2
GROUP BY city
HAVING AVG(marks) > 70;
```

This displays cities whose average marks are greater than 70.

## 4. Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows. | Filters groups. |
| Used before GROUP BY. | Used after GROUP BY. |
| Filters data before grouping. | Filters data after grouping. |
| Usually works with row-level conditions. | Commonly works with aggregate functions. |

## 5. Using WHERE and HAVING Together

We can use WHERE and HAVING in the same query.

Example:

```sql
SELECT city, AVG(marks)
FROM student_video2
WHERE marks >= 50
GROUP BY city
HAVING AVG(marks) > 75;
```

Explanation:

1. WHERE removes students with marks below 50.
2. GROUP BY groups the remaining students by city.
3. AVG calculates the average marks for each city.
4. HAVING displays only groups with an average greater than 75.

## 6. Logical Query Processing Order

The simplified logical processing order is:

1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. ORDER BY
7. LIMIT

## 7. Important Points

1. COUNT() counts records or non-NULL values.
2. MAX() finds the highest value.
3. MIN() finds the lowest value.
4. SUM() calculates the total.
5. AVG() calculates the average.
6. GROUP BY creates groups.
7. HAVING filters groups.
8. WHERE filters individual rows.

## 8. What I Learned

1. Aggregate functions.
2. COUNT, MAX, MIN, SUM and AVG.
3. GROUP BY clause.
4. HAVING clause.
5. Difference between WHERE and HAVING.
6. Using aggregate functions with GROUP BY.
7. Combining WHERE, GROUP BY and HAVING.

## 9. Practical Result

Successfully executed aggregate functions and grouping queries using the student_video2 table.
