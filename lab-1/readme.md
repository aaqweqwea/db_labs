# Лабораторна робота 1 (Збір вимог та ER-діаграма)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Побудувати концептуальну модель бази даних та визначити основні сутності, атрибути і зв'язки.

## Короткий опис предметної області

Онлайн-школа зберігає дані про студентів, викладачів, курси, групи, заняття, записи на курси та оплати.

## Вимоги до системи

- система повинна зберігати дані про студентів: ПІБ, email, телефон, дату реєстрації;
- система повинна зберігати дані про викладачів: ПІБ, email, спеціалізацію;
- система повинна зберігати інформацію про курси: назву, опис, тривалість, вартість;
- один курс може викладатися в кількох навчальних групах;
- кожна навчальна група належить одному курсу та має одного викладача;
- студент може бути записаний на кілька груп;
- для кожного запису на курс потрібно зберігати дату запису та статус;
- для кожної групи потрібно зберігати розклад занять;
- система повинна зберігати інформацію про оплати студентів за навчання;
- одна оплата належить одному студенту та одній групі.

## Сутності та атрибути

1. `Student`
   - `student_id` - ідентифікатор студента
   - `full_name` - ПІБ студента
   - `email` - електронна пошта
   - `phone` - номер телефону
   - `registration_date` - дата реєстрації

2. `Teacher`
   - `teacher_id` - ідентифікатор викладача
   - `full_name` - ПІБ викладача
   - `email` - електронна пошта
   - `specialization` - спеціалізація

3. `Course`
   - `course_id` - ідентифікатор курсу
   - `title` - назва курсу
   - `description` - короткий опис
   - `duration_weeks` - тривалість у тижнях
   - `price` - вартість курсу

4. `StudyGroup`
   - `group_id` - ідентифікатор групи
   - `course_id` - курс
   - `teacher_id` - викладач
   - `group_name` - назва групи
   - `start_date` - дата початку
   - `status` - статус групи

5. `Enrollment`
   - `enrollment_id` - ідентифікатор запису
   - `student_id` - студент
   - `group_id` - група
   - `enrollment_date` - дата запису
   - `status` - статус запису

6. `Lesson`
   - `lesson_id` - ідентифікатор заняття
   - `group_id` - група
   - `lesson_date` - дата заняття
   - `topic` - тема заняття
   - `duration_minutes` - тривалість заняття

7. `Payment`
   - `payment_id` - ідентифікатор оплати
   - `student_id` - студент
   - `group_id` - група
   - `payment_date` - дата оплати
   - `amount` - сума
   - `payment_method` - спосіб оплати
   - `status` - статус оплати

## Зв'язки між сутностями

- `Course` 1:M `StudyGroup`  
  Один курс може мати багато навчальних груп, але кожна група належить лише одному курсу.

- `Teacher` 1:M `StudyGroup`  
  Один викладач може вести багато груп, але кожна група має одного викладача.

- `StudyGroup` 1:M `Lesson`  
  Одна група має багато занять, кожне заняття належить одній групі.

- `Student` 1:M `Enrollment`  
  Один студент може мати багато записів на навчання.

- `StudyGroup` 1:M `Enrollment`  
  В одній групі може бути багато студентів. Зв'язок між студентами і групами реалізується через таблицю `Enrollment`.

- `Student` 1:M `Payment`  
  Один студент може здійснити багато оплат.

- `StudyGroup` 1:M `Payment`  
  Для однієї групи може бути багато оплат від різних студентів.

## Бізнес-правила та обмеження

- email студента та викладача повинен бути унікальним;
- вартість курсу повинна бути більшою за нуль;
- сума оплати повинна бути більшою за нуль;
- студент не може бути двічі записаний в одну й ту саму групу;
- одна група повинна бути прив'язана рівно до одного курсу;
- одне заняття не може існувати без групи;
- оплата не може існувати без студента і без групи.

## Припущення

- один студент може одночасно навчатися на кількох курсах;
- одна група ведеться тільки одним викладачем;
- оплата прив'язується до конкретної групи, а не до курсу загалом;
- у межах лабораторної не враховуються домашні завдання, сертифікати та оцінювання.

## ER-діаграма

Структура ER-діаграми:

```mermaid
erDiagram
    STUDENT ||--o{ ENROLLMENT : registers
    STUDYGROUP ||--o{ ENROLLMENT : includes
    COURSE ||--o{ STUDYGROUP : contains
    TEACHER ||--o{ STUDYGROUP : teaches
    STUDYGROUP ||--o{ LESSON : has
    STUDENT ||--o{ PAYMENT : makes
    STUDYGROUP ||--o{ PAYMENT : receives

    STUDENT {
        int student_id PK
        string full_name
        string email
        string phone
        date registration_date
    }

    TEACHER {
        int teacher_id PK
        string full_name
        string email
        string specialization
    }

    COURSE {
        int course_id PK
        string title
        string description
        int duration_weeks
        decimal price
    }

    STUDYGROUP {
        int group_id PK
        int course_id FK
        int teacher_id FK
        string group_name
        date start_date
        string status
    }

    ENROLLMENT {
        int enrollment_id PK
        int student_id FK
        int group_id FK
        date enrollment_date
        string status
    }

    LESSON {
        int lesson_id PK
        int group_id FK
        date lesson_date
        string topic
        int duration_minutes
    }

    PAYMENT {
        int payment_id PK
        int student_id FK
        int group_id FK
        date payment_date
        decimal amount
        string payment_method
        string status
    }
```

## Висновок

У ході роботи було визначено основні вимоги до системи обліку курсів онлайн-школи, виділено сутності, атрибути та зв'язки між ними. Побудована ER-діаграма є основою для подальшого створення реляційної схеми бази даних.
