-- 1. Display the first name and percentage of students whose percentage is above the average percentage.
USE COLLEGE_DB;
SELECT FIRST_NAME FROM STUDENTS WHERE PERCENTAGE> (SELECT AVG(PERCENTAGE) AS 'AVERAGE PERCENTAGE' FROM STUDENTS);

-- 2. Display the first name and percentage of the student with the highest percentage.
SELECT FIRST_NAME FROM STUDENTS WHERE PERCENTAGE=(SELECT MAX(PERCENTAGE) AS 'HIGHEST PERCENTGE' FROM STUDENTS);

-- 3. Display the first name and department of students who are in the same department as Parvathy.
SELECT * FROM ENROLLMENTS;
SELECT FIRST_NAME FROM STUDENTS WHERE DEPARTMENT=(SELECT DEPARTMENT FROM STUDENTS WHERE FIRST_NAME='PARVATHY');

-- 4. Display the enrollment ID and marks of enrollments with marks above the average marks of all enrollments.
SELECT AVG(MARKS) AS 'AVERAGE MARK' FROM ENROLLMENTS;
SELECT ENROLLMENT_ID FROM ENROLLMENTS WHERE MARKS>(SELECT AVG(MARKS) AS 'AVERAGE MARK' FROM ENROLLMENTS);

-- 5. Display the course name and credits of courses that have more credits than the average credits.


-- 6. Display the first name of students who are enrolled in course 101.
-- 7. Display the first name of students who are not enrolled in any course.
-- 8. Display the course name of courses in which at least one student scored above 90.
-- 9. Display the first name of students who have at least one semester result recorded.
-- 10. Display the first name and percentage of students whose percentage is higher than every Mechanical student's percentage. Ignore students whose percentage is not available.
-- 11. Display the first name and percentage of students whose percentage is higher than at least one Commerce student's percentage. Ignore students whose percentage is not available.
-- 12. Display the departments whose average percentage is above the average percentage of all students.