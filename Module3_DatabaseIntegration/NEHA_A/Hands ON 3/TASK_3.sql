DELIMITER $$

CREATE PROCEDURE sp_enroll_student
(
IN p_student_id INT,
IN p_course_id INT,
IN p_date DATE
)
BEGIN

IF EXISTS
(
SELECT *
FROM enrollments
WHERE student_id=p_student_id
AND course_id=p_course_id
)

THEN

SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Student already enrolled';

ELSE

INSERT INTO enrollments
(student_id,course_id,enrollment_date)
VALUES
(p_student_id,p_course_id,p_date);

END IF;

END$$

DELIMITER ;
CREATE TABLE department_transfer_log
(
log_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT,
old_department INT,
new_department INT,
transfer_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER $$

CREATE PROCEDURE sp_transfer_student
(
IN p_student INT,
IN p_new_dept INT
)

BEGIN

DECLARE old_dept INT;

START TRANSACTION;

SELECT department_id
INTO old_dept
FROM students
WHERE student_id=p_student;

UPDATE students
SET department_id=p_new_dept
WHERE student_id=p_student;

INSERT INTO department_transfer_log
(student_id,old_department,new_department)
VALUES
(p_student,old_dept,p_new_dept);

COMMIT;

END$$

DELIMITER ;
CALL sp_transfer_student(2,999);
SELECT *
FROM students
WHERE student_id=2;
START TRANSACTION;

INSERT INTO enrollments
(student_id,course_id,enrollment_date)
VALUES
(2,4,'2024-08-01');

SAVEPOINT sp1;

INSERT INTO enrollments
(student_id,course_id,enrollment_date)
VALUES
(999,4,'2024-08-01');

ROLLBACK TO sp1;

COMMIT;
SELECT *
FROM enrollments
WHERE student_id=2;