
# VIDEO 02 - PART 02
# KEYS AND CONSTRAINTS

## 1. What are Keys?

Keys are used to identify records and establish relationships between tables.

### Primary Key

A Primary Key uniquely identifies every record in a table.

Important points:
- Cannot contain duplicate values.
- Cannot contain NULL values.
- Only one Primary Key constraint per table (it may contain multiple columns).

Example:

```sql
CREATE TABLE student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50)
);
```

### Foreign Key

A Foreign Key connects two tables.

It refers to a key in another table and helps maintain referential integrity.

Example:

```sql
FOREIGN KEY (dept_id)
REFERENCES department_video2(dept_id);
```

## 2. What are Constraints?

Constraints are rules applied to table columns to maintain data accuracy and integrity.

## 3. Types of Constraints

### NOT NULL
A column cannot contain NULL values.

```sql
emp_name VARCHAR(50) NOT NULL
```

### UNIQUE
Does not allow duplicate values.

```sql
email VARCHAR(100) UNIQUE
```

### PRIMARY KEY
Uniquely identifies each record.

```sql
emp_id INT PRIMARY KEY
```

### FOREIGN KEY
Creates a relationship between two tables.

```sql
FOREIGN KEY (dept_id)
REFERENCES department_video2(dept_id)
```

### DEFAULT
Provides a default value when a value is not specified.

```sql
salary DECIMAL(10,2) DEFAULT 20000
```

### CHECK
Ensures that values satisfy a condition.

```sql
age INT CHECK (age >= 18)
```

## 4. Difference Between Primary Key and Foreign Key

| Primary Key | Foreign Key |
|---|---|
| Uniquely identifies records. | Establishes a relationship. |
| Cannot contain NULL. | Can contain NULL unless restricted. |
| Does not allow duplicates. | Can contain duplicate values. |
| One primary key constraint per table. | A table can have multiple foreign keys. |

## 5. What I Learned

1. Meaning of Primary Key.
2. Meaning of Foreign Key.
3. Importance of constraints.
4. NOT NULL and UNIQUE.
5. DEFAULT and CHECK.
6. How to connect two tables using a Foreign Key.

## 6. Practical Result

Successfully created department_video2 and employee_video2 tables and inserted sample records.
