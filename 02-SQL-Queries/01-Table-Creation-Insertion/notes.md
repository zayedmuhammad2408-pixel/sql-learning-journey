
# VIDEO 02 - PART 01
# TABLE CREATION AND INSERTION

## 1. What is a Table?

A table is a collection of data arranged in rows and columns.

Example:
A student table stores student details such as roll number, name, marks, grade and city.

## 2. CREATE TABLE

CREATE TABLE is used to create a new table inside a database.

Syntax:

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);
```

Example:

```sql
CREATE TABLE student_video2 (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    grade CHAR(2),
    city VARCHAR(50)
);
```

### Explanation

- CREATE TABLE: Creates a new table.
- student_video2: Name of our table.
- rollno: Stores student roll numbers.
- INT: Stores whole numbers.
- PRIMARY KEY: Uniquely identifies each row.
- VARCHAR(50): Stores text up to 50 characters.
- CHAR(2): Stores fixed-length text of 2 characters.

## 3. INSERT INTO

INSERT INTO is used to insert records into a table.

Syntax:

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

Example:

```sql
INSERT INTO student_video2
(rollno, name, marks, grade, city)
VALUES
(101, 'Anil', 78, 'C', 'Pune');
```

We can insert multiple records in a single query:

```sql
INSERT INTO student_video2
(rollno, name, marks, grade, city)
VALUES
(101, 'Anil', 78, 'C', 'Pune'),
(102, 'Bhumika', 93, 'A', 'Mumbai'),
(103, 'Chetan', 85, 'B', 'Mumbai');
```

## 4. SELECT

SELECT is used to retrieve data from a table.

Syntax:

```sql
SELECT column_name
FROM table_name;
```

To display all columns:

```sql
SELECT * FROM student_video2;
```

Here, * represents all columns.

## 5. Important Data Types

| Data Type | Purpose |
|---|---|
| INT | Whole numbers |
| VARCHAR(n) | Variable-length text |
| CHAR(n) | Fixed-length text |
| DECIMAL(p,s) | Exact decimal numbers |
| DATE | Date values |

## 6. Important Points

1. CREATE TABLE creates a table.
2. INSERT INTO adds records.
3. SELECT retrieves records.
4. PRIMARY KEY does not allow duplicate or NULL values.
5. Text values are written inside quotes.
6. Numeric values do not require quotes.

## 7. Practical Result

Created the student_video2 table successfully.

Inserted 6 student records.

Retrieved all 6 records using SELECT *.

## 8. What I Learned

- How to create a table.
- How to insert single and multiple records.
- How to retrieve all records.
- Basic understanding of SQL data types.
