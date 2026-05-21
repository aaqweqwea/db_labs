# Лабораторна робота 4 (SQL OLAP - аналітичні запити)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Виконати аналітичні SQL-запити з використанням агрегатних функцій, групування, з'єднань та підзапитів.

## Виконані запити

У роботі були виконані аналітичні запити з використанням агрегатних функцій, групування, з'єднань та підзапитів.

Було виконано:

- 5 запитів з агрегатними функціями `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`;
- 3 запити з `GROUP BY` та `HAVING`;
- 4 запити з використанням `JOIN`;
- 3 запити з використанням підзапитів.

```sql
SELECT COUNT(*) AS total_students
FROM students;

SELECT COUNT(*) AS total_groups
FROM study_groups;

SELECT SUM(amount) AS total_paid_amount
FROM payments
WHERE status = 'paid';

SELECT AVG(price) AS average_course_price
FROM courses;

SELECT MIN(price) AS min_course_price, MAX(price) AS max_course_price
FROM courses;

SELECT group_id, COUNT(*) AS students_count
FROM enrollments
GROUP BY group_id
ORDER BY students_count DESC;

SELECT group_id, COUNT(*) AS students_count
FROM enrollments
GROUP BY group_id
HAVING COUNT(*) >= 2
ORDER BY students_count DESC;

SELECT payment_method, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;

SELECT c.title, COUNT(e.enrollment_id) AS enrolled_students
FROM courses c
JOIN study_groups sg ON c.course_id = sg.course_id
JOIN enrollments e ON sg.group_id = e.group_id
GROUP BY c.title
ORDER BY enrolled_students DESC;

SELECT t.full_name, sg.group_name
FROM teachers t
INNER JOIN study_groups sg ON t.teacher_id = sg.teacher_id
ORDER BY t.full_name;

SELECT s.full_name, p.amount, p.status
FROM students s
LEFT JOIN payments p ON s.student_id = p.student_id
ORDER BY s.full_name;

SELECT c.title, sg.group_name
FROM courses c
LEFT JOIN study_groups sg ON c.course_id = sg.course_id
ORDER BY c.title;

SELECT s.full_name, c.title
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN study_groups sg ON e.group_id = sg.group_id
JOIN courses c ON sg.course_id = c.course_id
ORDER BY s.full_name;

SELECT full_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM payments
    WHERE amount > (
        SELECT AVG(amount)
        FROM payments
    )
);

SELECT title, price
FROM courses
WHERE price > (
    SELECT AVG(price)
    FROM courses
);

SELECT group_name
FROM study_groups
WHERE group_id IN (
    SELECT group_id
    FROM enrollments
    GROUP BY group_id
    HAVING COUNT(*) = (
        SELECT MAX(student_count)
        FROM (
            SELECT COUNT(*) AS student_count
            FROM enrollments
            GROUP BY group_id
        ) AS grouped_enrollments
    )
);
```

## Результати виконання

У результаті виконання аналітичних запитів було отримано зведену інформацію про кількість студентів, груп, оплат, вартість курсів та розподіл студентів між групами.

![Результат аналітичних запитів](/Users/pliffdax/Projects/university/db_labs/lab-4/assets/olap-aggregations-result.png)

Запити з `JOIN` та підзапитами дозволили отримати дані про зв'язки між студентами, групами, курсами та оплатами, а також знайти записи, що відповідають заданим умовам.

![Результат join і підзапитів](/Users/pliffdax/Projects/university/db_labs/lab-4/assets/olap-joins-subqueries-result.png)

## Висновок

У ході лабораторної роботи було виконано аналітичні SQL-запити різних типів. Отримані результати показали, що база даних придатна не тільки для зберігання даних, а й для формування зведеної та аналітичної інформації.
