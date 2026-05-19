# Лабораторна робота 2 (Перетворення ER-діаграми у схему PostgreSQL)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Реалізувати ER-модель у вигляді таблиць PostgreSQL та заповнити їх тестовими даними.

## Опис схеми

У роботі створено базу даних для системи обліку курсів онлайн-школи.

Було створено такі таблиці:

- `students` - дані про студентів;
- `teachers` - дані про викладачів;
- `courses` - дані про курси;
- `study_groups` - навчальні групи для курсів;
- `enrollments` - записи студентів у групи;
- `lessons` - заняття для кожної групи;
- `payments` - оплати студентів.

Основні ключі та обмеження:

- у кожній таблиці визначено первинний ключ;
- зовнішні ключі реалізують зв'язки між таблицями;
- для `email` використано обмеження `UNIQUE`;
- для `price`, `amount`, `duration_weeks`, `duration_minutes` використано `CHECK`;
- у таблиці `enrollments` додано обмеження `UNIQUE (student_id, group_id)`.

## SQL-скрипт

```sql
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS lessons;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS study_groups;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS courses;

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE teachers (
    teacher_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    duration_weeks INTEGER NOT NULL CHECK (duration_weeks > 0),
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0)
);

CREATE TABLE study_groups (
    group_id INTEGER PRIMARY KEY,
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    teacher_id INTEGER NOT NULL REFERENCES teachers(teacher_id),
    group_name VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('planned', 'active', 'completed'))
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    group_id INTEGER NOT NULL REFERENCES study_groups(group_id),
    enrollment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'completed', 'cancelled')),
    UNIQUE (student_id, group_id)
);

CREATE TABLE lessons (
    lesson_id INTEGER PRIMARY KEY,
    group_id INTEGER NOT NULL REFERENCES study_groups(group_id),
    lesson_date DATE NOT NULL,
    topic VARCHAR(150) NOT NULL,
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    group_id INTEGER NOT NULL REFERENCES study_groups(group_id),
    payment_date DATE NOT NULL,
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('card', 'cash', 'transfer')),
    status VARCHAR(20) NOT NULL CHECK (status IN ('paid', 'pending', 'failed'))
);

INSERT INTO students (student_id, full_name, email, phone, registration_date) VALUES
    (1, 'Ivan Petrenko', 'ivan.petrenko@gmail.com', '+380671112233', '2025-09-01'),
    (2, 'Maria Shevchenko', 'maria.shevchenko@gmail.com', '+380672223344', '2025-09-03'),
    (3, 'Oleksii Bondarenko', 'oleksii.bondarenko@gmail.com', '+380673334455', '2025-09-05'),
    (4, 'Anastasiia Melnyk', 'anastasiia.melnyk@gmail.com', '+380674445566', '2025-09-07'),
    (5, 'Dmytro Kovalenko', 'dmytro.kovalenko@gmail.com', '+380675556677', '2025-09-10');

INSERT INTO teachers (teacher_id, full_name, email, specialization) VALUES
    (1, 'Olha Tkachenko', 'olha.tkachenko@school.ua', 'SQL та PostgreSQL'),
    (2, 'Serhii Marchenko', 'serhii.marchenko@school.ua', 'Веб-розробка'),
    (3, 'Iryna Koval', 'iryna.koval@school.ua', 'Аналітика даних');

INSERT INTO courses (course_id, title, description, duration_weeks, price) VALUES
    (1, 'SQL Basics', 'Базовий курс з SQL та реляційних баз даних', 8, 4200.00),
    (2, 'Web Development', 'Основи фронтенду та бекенду', 10, 5600.00),
    (3, 'Data Analytics', 'Базова аналітика даних та візуалізація', 12, 6300.00);

INSERT INTO study_groups (group_id, course_id, teacher_id, group_name, start_date, status) VALUES
    (1, 1, 1, 'SQL-101', '2025-09-15', 'active'),
    (2, 2, 2, 'WEB-201', '2025-09-20', 'active'),
    (3, 3, 3, 'DATA-301', '2025-10-01', 'planned'),
    (4, 1, 1, 'SQL-102', '2025-10-10', 'planned');

INSERT INTO enrollments (enrollment_id, student_id, group_id, enrollment_date, status) VALUES
    (1, 1, 1, '2025-09-02', 'active'),
    (2, 2, 1, '2025-09-04', 'active'),
    (3, 3, 2, '2025-09-06', 'active'),
    (4, 4, 2, '2025-09-08', 'active'),
    (5, 5, 3, '2025-09-12', 'active'),
    (6, 1, 2, '2025-09-14', 'active');

INSERT INTO lessons (lesson_id, group_id, lesson_date, topic, duration_minutes) VALUES
    (1, 1, '2025-09-15', 'Вступ до SQL', 90),
    (2, 1, '2025-09-17', 'SELECT та WHERE', 90),
    (3, 2, '2025-09-20', 'HTML та CSS', 120),
    (4, 2, '2025-09-22', 'JavaScript basics', 120),
    (5, 3, '2025-10-01', 'Вступ до аналітики даних', 100);

INSERT INTO payments (payment_id, student_id, group_id, payment_date, amount, payment_method, status) VALUES
    (1, 1, 1, '2025-09-03', 4200.00, 'card', 'paid'),
    (2, 2, 1, '2025-09-05', 2100.00, 'transfer', 'paid'),
    (3, 3, 2, '2025-09-07', 5600.00, 'card', 'paid'),
    (4, 4, 2, '2025-09-09', 2800.00, 'cash', 'pending'),
    (5, 5, 3, '2025-09-13', 6300.00, 'transfer', 'paid'),
    (6, 1, 2, '2025-09-15', 5600.00, 'card', 'paid');
```

## Тестові дані

До таблиць додано тестові записи. Дані підібрані так, щоб можна було перевірити:

- зв'язки між курсами, групами та викладачами;
- записи студентів у кілька груп;
- розклад занять;
- оплати з різними статусами та способами оплати.

## Результат виконання

Після виконання SQL-коду таблиці були успішно створені та заповнені. Перевірка показала, що зв'язки між таблицями працюють коректно.

![Результат створення таблиць](/Users/pliffdax/Projects/university/db_labs/lab-2/assets/create-tables-result.png)

Після створення структури бази даних до таблиць були додані тестові записи.

![Результат перевірки даних](/Users/pliffdax/Projects/university/db_labs/lab-2/assets/select-result.png)

Результат вибірки показав, що дані успішно додані до таблиць і коректно зчитуються запитами.

## Висновок

У ході роботи ER-діаграму було перетворено на схему PostgreSQL. Створені таблиці та обмеження забезпечують правильне зберігання даних і дають можливість виконувати подальші лабораторні роботи.
