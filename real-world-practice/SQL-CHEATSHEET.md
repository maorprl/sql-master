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
