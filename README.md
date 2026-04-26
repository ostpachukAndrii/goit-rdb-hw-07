# Домашнє завдання №7

### Завдання 1

З атрибута `date` витягуємо рік, місяць і день у три окремі стовпці поряд з `id` та оригінальним `date` — разом виходить 5 атрибутів.

Файл: [p1.sql](p1.sql)

```sql
USE home_work3;

SELECT
    id,
    `date`,
    YEAR(`date`)  AS year,
    MONTH(`date`) AS month,
    DAY(`date`)   AS day
FROM orders;
```

<img src="p1.png" alt="Завдання 1 — YEAR/MONTH/DAY" />

### Завдання 2

До значення `date` додаємо один день за допомогою `DATE_ADD(..., INTERVAL 1 DAY)` і виводимо разом з оригінальним значенням.

Файл: [p2.sql](p2.sql)

```sql
USE home_work3;

SELECT
    id,
    `date` AS original_date,
    DATE_ADD(`date`, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;
```

<img src="p2.png" alt="Завдання 2 — DATE_ADD" />

### Завдання 3

Через `UNIX_TIMESTAMP()` отримуємо кількість секунд з початку відліку (Unix-епохи) для значення `date`.

Файл: [p3.sql](p3.sql)

```sql
USE home_work3;

SELECT
    id,
    `date`,
    UNIX_TIMESTAMP(`date`) AS timestamp_seconds
FROM orders;
```

<img src="p3.png" alt="Завдання 3 — UNIX_TIMESTAMP" />

### Завдання 4

Підраховуємо кількість рядків, у яких `date` потрапляє у проміжок `1996-07-10 00:00:00` … `1996-10-08 00:00:00` включно (через `BETWEEN`).

Файл: [p4.sql](p4.sql)

```sql
USE home_work3;

SELECT COUNT(*) AS rows_count
FROM orders
WHERE `date` BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';
```

<img src="p4.png" alt="Завдання 4 — COUNT з BETWEEN" />

### Завдання 5

Для кожного рядка формуємо JSON-об'єкт `{"id": ..., "date": ...}` за допомогою функції `JSON_OBJECT()`.

Файл: [p5.sql](p5.sql)

```sql
USE home_work3;

SELECT
    id,
    `date`,
    JSON_OBJECT('id', id, 'date', `date`) AS json_obj
FROM orders;
```

<img src="p5.png" alt="Завдання 5 — JSON_OBJECT" />
