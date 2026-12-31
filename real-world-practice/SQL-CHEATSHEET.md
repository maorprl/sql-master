# SQL Cheat Sheet — תרחישי שימוש

מדריך עזר מצטבר לפי התרגול בפועל. לכל תרחיש תבנית, חלופות והפניה לשאלה. [חוברת הדפוסים](SQL-PATTERNS.md) כוללת את ניתוח השאלות. קישורי DataLemur מלבד שאלה 1 הם קישורים לפי שמות השאלות המקובלים, שלא אומתו בגלישה.

## אגרגציות מותנות

תרגיל 5 — [Laptop vs. Mobile Viewership](https://datalemur.com/questions/laptop-mobile-viewership) | [ניתוח](SQL-PATTERNS.md#אגרגציות-מותנות--ספירה-מותנית-של-רשומות)

| תרחיש | תחביר משותף |
|---|---|
| ספירת רשומות שעומדות בתנאי | COUNT(CASE WHEN condition THEN 1 END) |
| ספירת ערכים ייחודיים בתנאי | COUNT(DISTINCT CASE WHEN condition THEN entity_id END) |
| סכימת ערכים בתנאי | SUM(CASE WHEN condition THEN amount ELSE 0 END) |
| ממוצע ערכים בתנאי | AVG(CASE WHEN condition THEN amount END) |

שלושת התרחישים האחרונים הוצגו כתחביר עזר בתרגיל 5, אך לא נבדקו בו בפועל.

חלופות לספירה מותנית:
```sql
SUM(CASE WHEN condition THEN 1 ELSE 0 END)
COUNTIF(condition) -- BigQuery
COUNT(*) FILTER (WHERE condition) -- PostgreSQL
```

COUNT מתעלם מ-NULL; AVG עם ELSE 0 משנה את אוכלוסיית הממוצע. SUM בטבלה ריקה מחזיר NULL. FILTER אינו תחביר BigQuery.

### סכימה עם שינוי סימן לפי סוג רשומה (RW-012)
```sql
SELECT account_id, SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END)
FROM transactions GROUP BY account_id;
```
ELSE שלילי רק אם כל יתר הסוגים הם משיכות. בקבוצה: GROUP BY לפי הישות; בכלל האוכלוסייה: ללא GROUP BY. ספירה מותנית לפי מותג (RW-013): COUNT(CASE WHEN product LIKE '%TurboTax%' THEN 1 END).

## בדיקת קיום ואי־קיום

תרגיל 3 — [Pages With No Likes](https://datalemur.com/questions/sql-page-with-no-likes) | [ניתוח](SQL-PATTERNS.md#בדיקת-איקיום-של-רשומות-תואמות)

```sql
SELECT a.id
FROM entities a
LEFT JOIN events b ON a.id = b.id
WHERE b.id IS NULL;
```

```sql
SELECT a.id
FROM entities a
WHERE NOT EXISTS (
    SELECT 1 FROM events b WHERE b.id = a.id
);
```

לקיום במקום אי-קיום משתמשים ב-EXISTS. חלופה נוספת:
```sql
SELECT id FROM entities
WHERE id NOT IN (SELECT id FROM events WHERE id IS NOT NULL);
```
מניח שמזהה המקור אינו NULL.

```sql
SELECT id FROM entities
EXCEPT DISTINCT
SELECT id FROM events;
```
ב-PostgreSQL: EXCEPT ללא DISTINCT. הפרש קבוצות מסיר כפילויות. ב-LEFT JOIN עדיף לבדוק NULL בעמודת החיבור הימנית.

## תנאים

תרגילים 2 — [Data Science Skills](https://datalemur.com/questions/matching-skills) | [ניתוח](SQL-PATTERNS.md#סינון-קבוצות-לפי-מדד-מחושב-לאחר-סינון-שורות); 5 — [Laptop vs. Mobile Viewership](https://datalemur.com/questions/laptop-mobile-viewership) | [ניתוח](SQL-PATTERNS.md#אגרגציות-מותנות--ספירה-מותנית-של-רשומות)

```sql
column_name IN ('a', 'b')
-- equivalent to:
column_name = 'a' OR column_name = 'b'
```
בתוך CASE התנאי כולו לפני THEN. עדיף IN עבור מספר ערכים של אותה עמודה.

תרגיל 4 — [Unfinished Parts](https://datalemur.com/questions/tesla-unfinished-parts) | [ניתוח](SQL-PATTERNS.md#סינון-שורות-לפי-ערך-חסר-is-null)

```sql
WHERE finish_date IS NULL
```
לא משתמשים ב-= NULL.

### שוויון, רשימה ותבנית
= לערך יחיד; IN לרשימת ערכים (תקין גם לערך יחיד, לפי העדפת המשתמש); LIKE לתבנית, למשל '%TurboTax%'. RW-013, RW-015.

## Dates

### תאריכים — סינון לשנה וחילוץ רכיבים

תרגיל 1 — [Histogram of Tweets](https://datalemur.com/questions/sql-histogram-tweets) | [ניתוח](SQL-PATTERNS.md#אגרגציה-על-אגרגציה-עם-קיבוץ-נוסף-17); תרגיל 6 — [Days Between Posts](https://datalemur.com/questions/sql-average-post-hiatus-1) | [ניתוח](SQL-PATTERNS.md#חישוב-מדד-באמצעות-תוצאות-אגרגציה--הפרש-בין-min-ו-max)

בשתי הסביבות:
```sql
WHERE EXTRACT(YEAR FROM event_time) = 2021
```
EXTRACT עובד על TIMESTAMP ישירות; אפשר לחלץ גם MONTH, DAY, HOUR לפי סוג הנתון.

### המרה מתאריך ושעה לתאריך

```sql
CAST(event_time AS DATE) -- both
DATE(event_time) -- BigQuery
event_time::DATE -- PostgreSQL
```
ב-BigQuery המרת TIMESTAMP לתאריך היא לפי UTC כברירת מחדל; ב-PostgreSQL המרת timestamptz תלויה באזור הזמן של הסשן.

### מציאת אירוע ראשון ואחרון לכל ישות

תרגיל 6 — [Days Between Posts](https://datalemur.com/questions/sql-average-post-hiatus-1) | [ניתוח](SQL-PATTERNS.md#חישוב-מדד-באמצעות-תוצאות-אגרגציה--הפרש-בין-min-ו-max)
```sql
SELECT entity_id, MIN(event_time), MAX(event_time)
FROM source_table
GROUP BY entity_id;
```

### הפרש ימים בין שני תאריכים

תרגיל 6 — [Days Between Posts](https://datalemur.com/questions/sql-average-post-hiatus-1) | [ניתוח](SQL-PATTERNS.md#חישוב-מדד-באמצעות-תוצאות-אגרגציה--הפרש-בין-min-ו-max)
```sql
DATE_DIFF(end_date, start_date, DAY) -- BigQuery
CAST(end_time AS DATE) - CAST(start_time AS DATE) -- PostgreSQL
```
חיסור TIMESTAMP ב-PostgreSQL מחזיר INTERVAL, לא מספר שלם של ימים. הפרש תאריכים מודד ימים קלנדריים, לא בהכרח יממות מלאות.

### תרחיש משולב — מספר ימים בין האירוע הראשון לאחרון

תרגיל 6 — [Days Between Posts](https://datalemur.com/questions/sql-average-post-hiatus-1) | [ניתוח](SQL-PATTERNS.md#חישוב-מדד-באמצעות-תוצאות-אגרגציה--הפרש-בין-min-ו-max)

BigQuery (TIMESTAMP):
```sql
DATE_DIFF(DATE(MAX(event_time)), DATE(MIN(event_time)), DAY)
```
PostgreSQL:
```sql
CAST(MAX(event_time) AS DATE) - CAST(MIN(event_time) AS DATE)
```
משלבים את שתי האגרגציות באותו ביטוי. כאשר נדרש מדד לכל ישות, משתמשים ב-GROUP BY entity_id. כאשר נדרשת שנה מסוימת, מסננים לפני האגרגציה.

### סינון לפי חודש בשנה מסוימת

תרגיל 7 — Power Users | [ניתוח](SQL-PATTERNS.md#בחירת-top-n-לפי-מדד-מחושב)

בשתי הסביבות:
```sql
WHERE EXTRACT(YEAR FROM sent_date) = 2022
  AND EXTRACT(MONTH FROM sent_date) = 8
```
סינון לפי MONTH בלבד כולל את אותו חודש בכל השנים.

### חילוץ חודש לצורך הצגה וקיבוץ לעומת סינון

תרגיל 10 — Average Review Ratings | [ניתוח](SQL-PATTERNS.md#אגרגציות-מקובצות-לפי-שילוב-עמודות-12)

```sql
SELECT EXTRACT(MONTH FROM submit_date) AS mth,
       product_id,
       ROUND(AVG(stars), 2) AS avg_stars
FROM reviews
GROUP BY 1, 2
ORDER BY 1, 2;
```

EXTRACT ללא השוואה מחזיר ערך; EXTRACT(...) = 8 מחזיר תנאי בוליאני. לקיבוץ לפי חודש מספרי משתמשים בערך עצמו. ROUND(expression, 2) מעגל לשתי ספרות; ב-PostgreSQL עבור double precision ייתכן צורך בהמרה ל-numeric. קיבוץ לפי חודש בלבד מאחד שנים.

### סינון לפי מרחק ימים והוספת/הפחתת זמן (RW-015)
```sql
-- PostgreSQL: calendar days
CAST(action_date AS DATE) - CAST(signup_date AS DATE) = 1
-- PostgreSQL: timestamp comparison
action_date = signup_date + INTERVAL '1 day'
-- BigQuery: calendar days
DATE_DIFF(DATE(action_date), DATE(signup_date), DAY) = 1
DATE(action_date) = DATE_ADD(DATE(signup_date), INTERVAL 1 DAY)
-- BigQuery: subtraction / datetime
DATE_SUB(DATE(signup_date), INTERVAL 1 DAY)
DATETIME_ADD(signup_date, INTERVAL 1 DAY)
```
DATE_DIFF/הפרש תאריכים יכולים להופיע ב-SELECT כמדד (RW-006) או ב-WHERE כתנאי (RW-015). הוספת יום תוך שמירת שעה אינה בהכרח זהה ליום קלנדרי הבא.

## Top N

תרגיל 7 — Power Users | [ניתוח](SQL-PATTERNS.md#בחירת-top-n-לפי-מדד-מחושב)

```sql
SELECT entity_id, COUNT(*) AS metric
FROM source_table
GROUP BY entity_id
ORDER BY metric DESC
LIMIT 2;
```
מתאים ל-BigQuery ול-PostgreSQL. LIMIT בוחר לכל היותר N שורות מכלל התוצאה. לדירוג בתוך קבוצות או הכללת תיקו לפי דירוג נדרש פתרון אחר; לא תורגל כאן. קישור ישיר לתרגיל 7 טרם אומת.

### Top N לאחר חיבור טבלאות

תרגיל 9 — Cities With Completed Trades | [ניתוח](SQL-PATTERNS.md#דוגמה-נוספת--cities-with-completed-trades-שאלה-9)

```sql
SELECT u.city, COUNT(t.order_id) AS total_orders
FROM users u
JOIN trades t ON u.user_id = t.user_id
WHERE t.status = 'Completed'
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;
```
מניח מפתח משתמש ייחודי בטבלת users. חיבור טבלאות כשלעצמו אינו מחייב CTE. קישורים ישירים לתרגילים 9–10 טרם אומתו.

## CTE

### זיהוי כפילויות לפי שילוב עמודות וספירת ישויות

תרגיל 8 — Duplicate Job Listings | [ניתוח](SQL-PATTERNS.md#אגרגציה-על-אגרגציה--זיהוי-כפילויות-וספירת-ישויות-16)

```sql
WITH duplicate_groups AS (
    SELECT entity_id
    FROM source_table
    GROUP BY entity_id, attribute_1, attribute_2
    HAVING COUNT(*) >= 2
)
SELECT COUNT(DISTINCT entity_id)
FROM duplicate_groups;
```

מתאים ל-BigQuery ול-PostgreSQL. אפשר להחליף את ה-CTE בתת-שאילתה ב-FROM. השלב הראשון מזהה שילובים כפולים; השני סופר ישויות ייחודיות. אין לספור DISTINCT entity_id בתוך קבוצה שכבר מקובצת לפי entity_id לצורך הספירה הסופית.

לפני כתיבת CTE: להגדיר את רמת הפירוט של כל שלב, את החישוב שלו ואת העמודות שהשלב הבא צריך. תרגיל נוסף: [Histogram of Tweets](https://datalemur.com/questions/sql-histogram-tweets) — שאלה 1, אגרגציה על אגרגציה עם קיבוץ נוסף. קישור ישיר לתרגיל 8 טרם אומת.

<a id="sql16"></a>

## שימור ישויות ללא פעילות בתקופה

[RW-016](SQL-PATTERNS.md#rw16) · PostgreSQL ו־GoogleSQL עבור עמודת TIMESTAMP וגבולות UTC.

```sql
WITH per_employee AS (
  SELECT e.employee_id, COUNT(q.query_id) AS query_count
  FROM employees AS e
  LEFT JOIN queries AS q
    ON q.employee_id = e.employee_id
   AND q.query_starttime >= TIMESTAMP '2023-07-01 00:00:00+00'
   AND q.query_starttime <  TIMESTAMP '2023-10-01 00:00:00+00'
  GROUP BY e.employee_id
)
SELECT query_count AS unique_queries, COUNT(*) AS employee_count
FROM per_employee
GROUP BY query_count
ORDER BY query_count;
```

- ON מגביל התאמות. WHERE על תאריך מימין מסיר גם עובדים ללא התאמה. אפשר גם לסנן את טבלת השאילתות לפני החיבור.
- בפנים סופרים מפתח שאילתה שאינו חסר. בחוץ כל שורה מייצגת עובד ולכן סופרים שורות. COUNT מחזיר אפס גם בלי COALESCE.
- חלופת זמן באותו אזור זמן — `EXTRACT(YEAR FROM q.query_starttime) = 2023 AND EXTRACT(QUARTER FROM q.query_starttime) = 3`.

## SELF JOIN
תרחיש RW-011: עובד ומנהל ישיר באותה טבלה. כינויים לפי תפקיד, לא a/b.
```sql
FROM employee AS worker
JOIN employee AS manager ON worker.manager_id = manager.employee_id
WHERE worker.salary > manager.salary
```
LEFT JOIN אם רוצים לשמר גם עובדים ללא מנהל. אין צורך ברקורסיה לקשר ישיר.

## חישובים יחסיים (RW-014)
מונה ומכנה באותה רמת פירוט: אין צורך ב-CTE. סינון תקופה לפני הקיבוץ; תנאי כל מדד בתוך האגרגציה; עיגול לאחר החלוקה.
```sql
-- PostgreSQL
ROUND(100.0 * COUNT(CASE WHEN event_type = 'click' THEN 1 END)
 / NULLIF(COUNT(CASE WHEN event_type = 'impression' THEN 1 END), 0), 2)
-- BigQuery
ROUND(100 * SAFE_DIVIDE(COUNTIF(event_type = 'click'),
 COUNTIF(event_type = 'impression')), 2)
```
100.0 לפני החלוקה ב-PostgreSQL למניעת חלוקה שלמה; NULLIF/SAFE_DIVIDE להגנה ממכנה אפס. קישור לתרגילים: [ניתוח RW-011–015](SQL-PATTERNS.md).

<a id="sql17"></a>

## הפרש בין קצוות בקבוצה

[RW-017](SQL-PATTERNS.md#rw17) · PostgreSQL ו־GoogleSQL. הקלט כבר חודשי לכל כרטיס.

```sql
SELECT card_name, MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;
```

<a id="sql18"></a>

## ממוצע משוקלל והמרה לעשרוני

[RW-018](SQL-PATTERNS.md#rw18) · לכל ערך מכפילים את הערך במספר התצפיות שהוא מייצג. מחלקים את סכום המכפלות בסך התצפיות.

```sql
-- PostgreSQL
SELECT ROUND(SUM(CAST(item_count AS DECIMAL) * order_occurrences)
             / NULLIF(SUM(order_occurrences), 0), 1) AS mean
FROM items_per_order;

-- GoogleSQL
SELECT ROUND(SAFE_DIVIDE(SUM(item_count * order_occurrences),
                         SUM(order_occurrences)), 1) AS mean
FROM items_per_order;
```

ב־PostgreSQL הביטוי `item_count::DECIMAL` שקול ל־`CAST(item_count AS DECIMAL)`. המרה לפני החלוקה שומרת על השבר. המרה אחרי חלוקה שלמה לא תשחזר אותו. בשתי התבניות מכנה אפס מחזיר NULL. בדוגמה מהתרגיל 8,900 פריטים חלקי 3,300 הזמנות נותנים 2.7 אחרי עיגול.
