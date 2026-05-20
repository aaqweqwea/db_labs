SELECT student_id, full_name, email
FROM students
WHERE registration_date >= '2025-09-03';

SELECT group_id, group_name, status
FROM study_groups
WHERE status = 'active';

SELECT payment_id, student_id, amount, status
FROM payments
WHERE amount >= 3000;

INSERT INTO students (student_id, full_name, email, phone, registration_date)
VALUES (6, 'Kateryna Polishchuk', 'kateryna.polishchuk@gmail.com', '+380676667788', '2025-09-16');

INSERT INTO enrollments (enrollment_id, student_id, group_id, enrollment_date, status)
VALUES (7, 6, 4, '2025-09-16', 'active');

SELECT *
FROM students
WHERE student_id = 6;

SELECT *
FROM enrollments
WHERE enrollment_id = 7;

UPDATE payments
SET status = 'paid'
WHERE payment_id = 4;

UPDATE study_groups
SET status = 'active'
WHERE group_id = 4;

SELECT *
FROM payments
WHERE payment_id = 4;

SELECT *
FROM study_groups
WHERE group_id = 4;

DELETE FROM lessons
WHERE lesson_id = 5;

DELETE FROM enrollments
WHERE enrollment_id = 7;

SELECT *
FROM lessons
WHERE lesson_id = 5;

SELECT *
FROM enrollments
WHERE enrollment_id = 7;
