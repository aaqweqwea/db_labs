# Лабораторна робота 5 (Нормалізація бази даних)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Проаналізувати початкову схему, визначити функціональні залежності та привести таблиці до 3НФ.

## Початкова схема

Для аналізу було взято початкову ненормалізовану таблицю `student_course_raw`, у якій зберігалися дані про студента, курс, викладача, групу та оплату в одному записі.

Склад таблиці:

`student_course_raw(student_id, student_name, student_email, phone, course_id, course_title, course_price, teacher_id, teacher_name, teacher_email, group_id, group_name, start_date, payment_id, payment_date, payment_amount, payment_status)`

Проблеми початкової таблиці:

- в одному рядку зберігаються дані одразу про кілька сутностей;
- дані про курс, викладача і студента дублюються в багатьох записах;
- при зміні email викладача потрібно оновлювати кілька рядків;
- неможливо додати курс без студента або оплату без повного запису;
- при видаленні одного запису можна втратити інформацію про курс або групу.

Початкова таблиця знаходиться в 1НФ, але не відповідає 2НФ і 3НФ.

## Функціональні залежності

Для таблиці `student_course_raw` визначено такі основні функціональні залежності:

- `student_id -> student_name, student_email, phone`
- `course_id -> course_title, course_price`
- `teacher_id -> teacher_name, teacher_email`
- `group_id -> course_id, teacher_id, group_name, start_date`
- `payment_id -> payment_date, payment_amount, payment_status`
- `student_id, group_id -> payment_id`

Кандидатним ключем для повного запису можна вважати комбінацію `student_id, group_id`, оскільки вона визначає факт навчання студента в певній групі.

Порушення:

- залежності від частини складеного ключа дають порушення 2НФ;
- залежності через інші неключові атрибути дають порушення 3НФ.

## Нормалізація до 1НФ, 2НФ, 3НФ

### 1НФ

Усі поля таблиці атомарні, тобто таблиця відповідає 1НФ. Проте в ній є сильне дублювання даних.

### 2НФ

Для переходу до 2НФ було винесено дані, що залежать лише від частини складеного ключа:

- дані студента винесено в таблицю `students`;
- дані курсу винесено в таблицю `courses`;
- дані викладача винесено в таблицю `teachers`.

Після цього основний запис про навчання вже не містить дублювання ПІБ, email, ціни курсу та інших довідкових даних.

### 3НФ

Для переходу до 3НФ було усунено транзитивні залежності:

- дані про групу винесено в окрему таблицю `study_groups`;
- факт запису студента в групу винесено в таблицю `enrollments`;
- дані про оплату винесено в таблицю `payments`;
- дані про заняття винесено в таблицю `lessons`.

У результаті кожна таблиця описує одну сутність, а неключові атрибути залежать тільки від первинного ключа.

Отримана структура:

- `students(student_id, full_name, email, phone, registration_date)`
- `teachers(teacher_id, full_name, email, specialization)`
- `courses(course_id, title, description, duration_weeks, price)`
- `study_groups(group_id, course_id, teacher_id, group_name, start_date, status)`
- `enrollments(enrollment_id, student_id, group_id, enrollment_date, status)`
- `lessons(lesson_id, group_id, lesson_date, topic, duration_minutes)`
- `payments(payment_id, student_id, group_id, payment_date, amount, payment_method, status)`

## Оновлена схема

Після нормалізації структура бази даних приведена до 3НФ. Для фінальної схеми використано окремі таблиці для студентів, викладачів, курсів, груп, записів, занять та оплат.

Основні переваги нової схеми:

- зменшено дублювання даних;
- спрощено оновлення інформації;
- усунено аномалії вставки, оновлення та видалення;
- забезпечено цілісність даних через первинні та зовнішні ключі.

Фінальний SQL-код нормалізованої схеми:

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
```

Схема після нормалізації:

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : has
    STUDY_GROUPS ||--o{ ENROLLMENTS : contains
    COURSES ||--o{ STUDY_GROUPS : includes
    TEACHERS ||--o{ STUDY_GROUPS : teaches
    STUDY_GROUPS ||--o{ LESSONS : has
    STUDENTS ||--o{ PAYMENTS : makes
    STUDY_GROUPS ||--o{ PAYMENTS : receives

    STUDENTS {
        int student_id PK
        string full_name
        string email
        string phone
        date registration_date
    }

    TEACHERS {
        int teacher_id PK
        string full_name
        string email
        string specialization
    }

    COURSES {
        int course_id PK
        string title
        string description
        int duration_weeks
        decimal price
    }

    STUDY_GROUPS {
        int group_id PK
        int course_id FK
        int teacher_id FK
        string group_name
        date start_date
        string status
    }

    ENROLLMENTS {
        int enrollment_id PK
        int student_id FK
        int group_id FK
        date enrollment_date
        string status
    }

    LESSONS {
        int lesson_id PK
        int group_id FK
        date lesson_date
        string topic
        int duration_minutes
    }

    PAYMENTS {
        int payment_id PK
        int student_id FK
        int group_id FK
        date payment_date
        decimal amount
        string payment_method
        string status
    }
```

![Оновлена схема](/Users/pliffdax/Projects/university/db_labs/lab-5/assets/normalized-schema.png)

## Висновок

У ході лабораторної роботи було проаналізовано початкову ненормалізовану таблицю та виконано її декомпозицію до 3НФ. У результаті структура бази даних стала більш логічною, зменшилося дублювання даних, а також були усунені аномалії вставки, оновлення та видалення.
