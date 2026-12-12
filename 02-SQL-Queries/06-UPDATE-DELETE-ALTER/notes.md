
# VIDEO 02 - PART 06
# UPDATE, DELETE, TRUNCATE AND ALTER TABLE

## 1. UPDATE Command

UPDATE is used to modify existing records in a table.

Syntax:

```sql
UPDATE table_name
SET column_name = value
WHERE condition;
```

Example:

```sql
UPDATE student_video2_lab
SET marks = 90
WHERE rollno = 101;
```

This changes the marks of the student whose roll number is 101.

**Important:** Without WHERE, all rows may be updated.

## 2. DELETE Command

DELETE is used to remove records from a table.

Syntax:

```sql
DELETE FROM table_name
WHERE condition;
```

Example:

```sql
DELETE FROM student_video2_lab
WHERE rollno = 106;
```

This deletes only the record with roll number 106.

To delete all records:

```sql
DELETE FROM student_video2_lab;
```

The table structure remains.

**Important:** Without WHERE, all records are deleted.

## 3. TRUNCATE Command

TRUNCATE is used to remove all records from a table.

Syntax:

```sql
TRUNCATE TABLE table_name;
```

Example:

```sql
TRUNCATE TABLE truncate_demo;
```

Important points:
- Removes all rows.
- Keeps the table structure.
- Does not support WHERE.
- It is a DDL command in MySQL.
- It generally cannot be rolled back like a normal transactional DELETE.

## 4. Difference Between DELETE and TRUNCATE

| DELETE | TRUNCATE |
|---|---|
| Removes selected or all rows. | Removes all rows. |
| Supports WHERE. | Does not support WHERE. |
| DML command. | DDL command in MySQL. |
| Can be rolled back in a transaction when supported and not committed. | Causes an implicit commit in MySQL. |
| Table structure remains. | Table structure remains. |

## 5. ALTER TABLE Command

ALTER TABLE is used to change the structure of an existing table.

### A. ADD COLUMN

Adds a new column to a table.

```sql
ALTER TABLE student_video2_lab
ADD COLUMN email VARCHAR(100);
```

### B. MODIFY COLUMN

Changes the definition of an existing column.

```sql
ALTER TABLE student_video2_lab
MODIFY COLUMN name VARCHAR(100);
```

### C. CHANGE COLUMN

Renames a column and can also change its definition.

```sql
ALTER TABLE student_video2_lab
CHANGE COLUMN email student_email VARCHAR(100);
```

### D. DROP COLUMN

Removes a column from a table.

```sql
ALTER TABLE student_video2_lab
DROP COLUMN student_email;
```

## 6. RENAME TABLE

RENAME TABLE is used to change the name of an existing table.

Syntax:

```sql
RENAME TABLE old_table_name
TO new_table_name;
```

Example:

```sql
RENAME TABLE student_video2_lab
TO student_video2_lab_temp;
```

## 7. Difference Between DELETE, TRUNCATE and DROP

| DELETE | TRUNCATE | DROP |
|---|---|---|
| Removes rows. | Removes all rows. | Removes the entire table. |
| Supports WHERE. | No WHERE. | Removes table structure too. |
| Table remains. | Table remains. | Table no longer exists. |

## 8. Important Safety Points

1. Use WHERE carefully with UPDATE.
2. Use WHERE carefully with DELETE.
3. TRUNCATE removes every row.
4. DROP removes the complete table.
5. Check records using SELECT before modifying or deleting them.
6. Practice destructive commands on separate test tables.

## 9. What I Learned

1. Updating existing records.
2. Deleting selected records.
3. Removing all rows using TRUNCATE.
4. Adding columns using ALTER TABLE.
5. Modifying column definitions.
6. Renaming columns.
7. Dropping columns.
8. Renaming tables.

## 10. Practical Result

Successfully practised UPDATE, DELETE, TRUNCATE and ALTER TABLE using separate practice tables without modifying the original student_video2 table.
