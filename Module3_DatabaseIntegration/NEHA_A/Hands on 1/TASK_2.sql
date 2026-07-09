-- 1NF:
-- Each column stores only one value.
-- Example: storing multiple phone numbers in one column.

-- 2NF:
-- Every non-key attribute depends on the entire primary key.
-- In enrollments, student_id and course_id identify an enrollment.

-- 3NF:
-- No transitive dependency exists.
-- Department name is stored in departments table, not students.
-- This avoids redundancy and maintains 3NF.

-- Enrollments table satisfies 3NF because
-- grade and enrollment_date depend only on the enrollment record.