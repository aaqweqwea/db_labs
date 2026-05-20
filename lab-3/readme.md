# Лабораторна робота 3 (SQL OLTP - маніпулювання даними)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Виконати базові операції маніпулювання даними: вибірку, додавання, зміну та видалення записів.

## Виконані запити

У роботі були виконані такі запити:

- `SELECT` для вибірки студентів, зареєстрованих після певної дати;
- `SELECT` для вибірки активних груп;
- `SELECT` для вибірки оплат на суму від 3000 грн;
- `INSERT` для додавання нового студента;
- `INSERT` для додавання нового запису студента в групу;
- `UPDATE` для зміни статусу оплати;
- `UPDATE` для зміни статусу групи;
- `DELETE` для видалення запису про заняття;
- `DELETE` для видалення запису студента з групи;
- додаткові `SELECT` для перевірки результатів після кожної зміни.

```sql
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
```

## Результати виконання

Під час виконання запитів `SELECT` було отримано дані про студентів, активні групи та оплати. Це дозволило перевірити, що дані в таблицях зчитуються правильно.

![Результат виконання запитів](/Users/pliffdax/Projects/university/db_labs/lab-3/assets/oltp-queries-result.png)

Після додавання нового студента та запису в групу нові рядки успішно з'явилися в таблицях. Оновлення статусу оплати та статусу групи виконалося коректно. Після видалення заняття та запису в групу перевірка показала відсутність цих рядків у таблицях.

![Результат перевірки змін](/Users/pliffdax/Projects/university/db_labs/lab-3/assets/oltp-check-result.png)

## Висновок

У ході лабораторної роботи було виконано основні OLTP-операції над кількома таблицями бази даних: вибірку, додавання, зміну та видалення даних. Отримані результати підтвердили, що база даних коректно обробляє транзакційні запити та підтримує цілісність даних.
