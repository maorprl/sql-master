# חוברת התרגול והדפוסים · תרגול לפי חברה

[צ׳יט שיט](SQL-CHEATSHEET.md) · [פרוטוקול](README.md) · [תור התרגול](EASY-QUEUE.md)

## מפתח נושאי

| נושא מקצועי | תרגיל |
|---|---|
| חיפוש מחרוזת ללא תלות בגודל האותיות | [02 — monday.com](#ex-02) |
| חיפוש לפי סיומת מדויקת | [05 — Payoneer](#ex-05) |

## מפתח מיומנויות

| נושא | תרגילים |
|---|---|
| סינון שורות | [02](#ex-02) · [05](#ex-05) |
| פונקציות טקסט | [02](#ex-02) · [05](#ex-05) |

<a id="ex-02"></a>

## תרגיל 02 — חיפוש מחרוזת ללא תלות בגודל האותיות

[monday.com](https://datalemur.com/blog/monday-com-sql-interview-questions) · E07 · Easy 1 (דירוג פנימי)

**מיומנויות לפי נושא**

- **סינון שורות** — חיפוש מחרוזת בכל מיקום בערך (`WHERE ... LIKE '%tech%'`).
- **פונקציות טקסט** — המרה לאותיות קטנות לצורך השוואה (`LOWER(company_name)`).

### השאלה

Return all customer records whose company name contains tech, ignoring case.

Table: `sql-interview-518218.practice_v2_monday_com.customers`

| Column | Type |
|---|---|
| customer_id | INT64 |
| first_name | STRING |
| last_name | STRING |
| email | STRING |
| company_name | STRING |
| customer_name | STRING |

Example input (subset of unified synthetic data):

| customer_id | first_name | last_name | email | company_name | customer_name |
|---|---|---|---|---|---|
| 1 | Ada | Ray | a@example.test | TechWorks | NULL |
| 2 | Ben | Fox | b@example.test | Retail Ltd | NULL |
| 3 | Cia | Kay | c@example.test | Biotech | NULL |
| 4 | Dan | Li | d@example.test | NULL | NULL |

### ניתוח הפתרון

הדרישה contains מצביעה על חיפוש מחרוזת בכל מיקום בשם החברה, ולכן משתמשים ב־`LIKE` עם `%` משני צדי המחרוזת. הדרישה ignoring case מצביעה על צורך בהשוואה שאינה תלויה בגודל האותיות. ממירים את שם החברה לאותיות קטנות בתוך תנאי הסינון ומשווים לתבנית באותיות קטנות.

המרה ב־`SELECT` בלבד אינה משנה את הערך שעליו מופעל תנאי הסינון. מכיוון שמבקשים את כל פרטי הלקוח, מחזירים את כל העמודות המקוריות ללא שינוי. רמת הפירוט נשארת שורת לקוח; ערכי NULL אינם עוברים את התנאי.

### פתרון SQL

```sql
SELECT *
FROM `sql-interview-518218.practice_v2_monday_com.customers`
WHERE LOWER(company_name) LIKE '%tech%';
```

[צ׳יט שיט — חיפוש מחרוזת ללא תלות בגודל האותיות](SQL-CHEATSHEET.md#case-insensitive-search)

### שיוך למאגר הקיים

הנושא המרכזי הוא פונקציות טקסט וסינון שורות, ללא שיוך כפוי למשפחות החישוב האנליטי.

<a id="ex-05"></a>

## תרגיל 05 — חיפוש לפי סיומת מדויקת

[Payoneer](https://datalemur.com/blog/payoneer-sql-interview-questions) · E08 · Easy 1 (דירוג פנימי)

**מיומנויות לפי נושא**

- **סינון שורות** — התאמת סיומת מדויקת (`WHERE ... LIKE '%@gmail.com'`).
- **פונקציות טקסט** — נרמול גודל אותיות (`LOWER(Email)`).

### השאלה

List customers using the Gmail domain for correspondence. Return customer_ID, First_name, Last_name and Email. Match the domain case-insensitively.

Table: `sql-interview-518218.practice_v2_payoneer.customers`

Schema: customer_ID INT64, First_name STRING, Last_name STRING, Email STRING, Country STRING, customer_name STRING, registration_date DATE.

Example input (subset of synthetic data):

| customer_ID | First_name | Last_name | Email |
|---|---|---|---|
| 1 | Ada | Ray | a@gmail.com |
| 2 | Ben | Fox | b@outlook.com |
| 3 | Cia | Kay | c@GMAIL.COM |
| 4 | Dan | Li | d@gmail.com.example |
| 5 | Eli | Wu | NULL |

### ניתוח הפתרון

הדרישה לדומיין מסוים מצביעה על סיומת מדויקת, ולא על הופעת מחרוזת בכל מקום. מציבים אחוז רק בתחילת התבנית ומשאירים את @ כחלק מהסיומת. כך כתובת כמו d@gmail.com.example אינה מתאימה. LOWER מאפשר התאמה גם לאותיות גדולות. רמת הפירוט נשארת שורת לקוח ומחזירים רק את ארבע העמודות המבוקשות.

### פתרון SQL

```sql
SELECT customer_ID, First_name, Last_name, Email
FROM `sql-interview-518218.practice_v2_payoneer.customers`
WHERE LOWER(Email) LIKE '%@gmail.com';
```

[צ׳יט שיט — חיפוש לפי סיומת](SQL-CHEATSHEET.md#suffix-search)

### שיוך למאגר הקיים

סינון שורות ופונקציות טקסט, ללא שיוך כפוי למשפחות החישוב האנליטי.
