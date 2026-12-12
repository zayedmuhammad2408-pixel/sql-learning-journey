USE college;

SELECT * FROM student_video2;
-- Example 1: Find students who scored more than the average marks

SELECT *
FROM student_video2
WHERE marks > (
    SELECT AVG(marks)
    FROM student_video2
);