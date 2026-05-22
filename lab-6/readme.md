# Лабораторна робота 6 (Міграції схем за допомогою Prisma ORM)

Виконав: студент групи ІО-41 Завірюха Олександр

## Тема проєкту

Система обліку курсів онлайн-школи.

## Мета роботи

Ініціалізувати Prisma, зчитати поточну схему, створити міграції та перевірити їх виконання.

## Початкова Prisma-схема

У роботі було використано Prisma ORM для підключення до існуючої бази даних PostgreSQL. Після налаштування `DATABASE_URL` було виконано команду `npx prisma db pull`, яка зчитала поточну схему бази даних у файл `prisma/schema.prisma`.

Початкова схема містила 7 моделей:

- `students`
- `teachers`
- `courses`
- `study_groups`
- `enrollments`
- `lessons`
- `payments`

Фрагмент початкової схеми:

```prisma
model study_groups {
  group_id    Int           @id
  course_id   Int
  teacher_id  Int
  group_name  String        @db.VarChar(50)
  start_date  DateTime      @db.Date
  status      String        @db.VarChar(20)
  enrollments enrollments[]
  lessons     lessons[]
  payments    payments[]
  courses     courses       @relation(fields: [course_id], references: [course_id], onDelete: NoAction, onUpdate: NoAction)
  teachers    teachers      @relation(fields: [teacher_id], references: [teacher_id], onDelete: NoAction, onUpdate: NoAction)
}

model lessons {
  lesson_id        Int          @id
  group_id         Int
  lesson_date      DateTime     @db.Date
  topic            String       @db.VarChar(150)
  duration_minutes Int
  study_groups     study_groups @relation(fields: [group_id], references: [group_id], onDelete: NoAction, onUpdate: NoAction)
}
```

## Виконані міграції

Після аналізу початкової схеми було виконано три окремі міграції.

### 1. Додавання поля `capacity` до таблиці `study_groups`

Було додано поле місткості групи:

```prisma
capacity Int @default(20)
```

Міграція:

- `20260522110835_add_group_capacity`

### 2. Додавання поля `meeting_link` до таблиці `lessons`

Було додано необов'язкове поле для посилання на онлайн-заняття:

```prisma
meeting_link String? @db.VarChar(255)
```

Міграція:

- `20260522110847_add_lesson_meeting_link`

### 3. Додавання нової таблиці `certificates`

Було створено нову модель для зберігання сертифікатів:

```prisma
model certificates {
  certificate_id Int      @id @default(autoincrement())
  student_id     Int
  course_id      Int
  issue_date     DateTime @db.Date
  serial_number  String   @unique @db.VarChar(50)
  status         String   @db.VarChar(20)
  courses        courses  @relation(fields: [course_id], references: [course_id], onDelete: NoAction, onUpdate: NoAction)
  students       students @relation(fields: [student_id], references: [student_id], onDelete: NoAction, onUpdate: NoAction)
}
```

Міграція:

- `20260522110902_add_certificates_table`

У результаті фінальна схема Prisma містить 8 моделей.

## Перевірка результату

Для перевірки було виконано генерацію Prisma Client командою `npx prisma generate`, а також використано `Prisma Studio`.

У `Prisma Studio` було перевірено:

- наявність нової таблиці `certificates`;
- наявність доданих полів `capacity` та `meeting_link`;
- коректне відображення структури після виконання міграцій.

Результат виконання міграцій:

![Результат міграцій Prisma](/Users/pliffdax/Projects/university/db_labs/lab-6/assets/prisma-migrations-result.png)

Результат перевірки через Prisma Studio:

![Результат Prisma Client](/Users/pliffdax/Projects/university/db_labs/lab-6/assets/prisma-client-result.png)

## Висновок

У ході лабораторної роботи було підключено Prisma до існуючої бази даних, виконано аналіз схеми, створено три міграції та перевірено їхню роботу через Prisma Studio. У результаті схема бази даних була розширена та успішно керується за допомогою Prisma ORM.
