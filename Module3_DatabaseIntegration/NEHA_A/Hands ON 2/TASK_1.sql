
UPDATE enrollments
SET grade = 'B'
WHERE student_id = 5
AND course_id = 1;
SELECT *
FROM enrollments
WHERE grade IS NULL;
DELETE FROM enrollments
WHERE enrollment_id IN (6, 10);
SELECT COUNT(*) AS total_students
FROM students;
SELECT COUNT(*) AS total_enrollments
FROM enrollments;