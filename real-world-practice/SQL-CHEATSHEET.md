# צ׳יט שיט SQL · בחירת תחביר לפי תרחיש

[חוברת התרגול](SQL-PATTERNS.md) · הקישורים מתחת לכל כותרת מובילים ישירות לתרגילים. התבניות משותפות ל־PostgreSQL ול־GoogleSQL אלא אם צוין אחרת. קטעים ללא SELECT מיועדים לשילוב בשאילתה.

<a id="index"></a>

## מה צריך לבצע?

- [ערך חסר, רשימה או תבנית טקסט](#conditions)
- [מתי מסננים קבוצה שלמה?](#having)
- [עובד והמנהל הישיר שלו](#self)
- [רק ישויות ללא התאמה](#absence)
- [כל הישויות, גם כשמספר האירועים אפס](#sql16)
- [שנה, חודש ורבעון בסינון](#dates)
- [חודש כעמודת פלט וקיבוץ](#month)
- [הפרש בין תאריכים והיום הבא](#days)
- [טווח בין קצוות באותה קבוצה](#sql17)
- [ספירה, סכום וממוצע בתנאי](#conditional)
- [אחוז, חלוקה באפס ועיגול](#ctr)
- [ממוצע משוקלל והמרת טיפוס](#sql18)
- [בחירת מובילים לפי ספירה](#top-n)
- [ספירה על תוצאה מחושבת](#cte)

<a id="conditions"></a>

## ערך חסר, רשימה או תבנית טקסט

[Unfinished Parts](SQL-PATTERNS.md#rw4) · [Data Science Skills](SQL-PATTERNS.md#rw2) · [Laptop vs. Mobile Viewership](SQL-PATTERNS.md#rw5) · [QuickBooks vs TurboTax](SQL-PATTERNS.md#rw13) · [Second Day Confirmation](SQL-PATTERNS.md#rw15)

לערך אחד משתמשים ב־`=`. לרשימה אפשר להשתמש ב־IN, גם כשיש רק ערך אחד. לחיפוש חלק משם משתמשים ב־`LIKE '%TurboTax%'`. לבדיקת חוסר משתמשים ב־IS NULL.

```sql
WHERE finish_date IS NULL
```

```sql
column_name IN ('a', 'b')
-- equivalent to:
column_name = 'a' OR column_name = 'b'
```

בתוך CASE משלימים את כל התנאי לפני THEN. OR בין שתי השוואות מלאות תקין.

[חזרה למפתח](#index)

<a id="having"></a>

## מתי מסננים קבוצה שלמה?

[Data Science Skills](SQL-PATTERNS.md#rw2) · [Average Post Hiatus (Part 1)](SQL-PATTERNS.md#rw6) · [Duplicate Job Listings](SQL-PATTERNS.md#rw8)

WHERE בוחר שורות לפני הקיבוץ. HAVING בודק את התוצאה לכל קבוצה. כשכל דרישה נמצאת בשורה אחרת, סופרים דרישות שונות אחרי הסינון.

```sql
SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(DISTINCT skill) = 3;
```

אם מובטח שכל צירוף מועמד וכישור ייחודי, COUNT(*) מספיק. בספירת כפילויות הופכים את השאלה ושומרים דווקא את הצירופים עם COUNT(*) >= 2.

[חזרה למפתח](#index)

<a id="self"></a>

## עובד והמנהל הישיר שלו

[Well Paid Employees](SQL-PATTERNS.md#rw11)

```sql
FROM employee AS worker
JOIN employee AS manager ON worker.manager_id = manager.employee_id
WHERE worker.salary > manager.salary
```

התחל מהשורה שמכילה את ההפניה. חפש בצד השני את העובד שמספרו מופיע ב־manager_id. להצגת כל העובדים גם בלי מנהל השתמש ב־LEFT JOIN והשמט את סינון השכר.

[חזרה למפתח](#index)

<a id="absence"></a>

## רק ישויות ללא התאמה

[Page With No Likes](SQL-PATTERNS.md#rw3)

בדוק מפתח התאמה בצד ימין. אפשר גם לבטא את ההיעדר ישירות.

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

<details><summary>חלופות נוספות והנחות לגבי NULL</summary>

```sql
SELECT id FROM entities
WHERE id NOT IN (SELECT id FROM events WHERE id IS NOT NULL);
```

כאן מזהה הישות הראשית אינו חסר. NULL בתת־שאילתה עלול לפסול גם ישויות שאין להן התאמה.

```sql
SELECT id FROM entities
EXCEPT DISTINCT
SELECT id FROM events;
```

ב־PostgreSQL אפשר לכתוב EXCEPT. ב־GoogleSQL כותבים EXCEPT DISTINCT. התוצאה מסירה כפילויות.

</details>

[חזרה למפתח](#index)

<a id="sql16"></a>

## כל הישויות, גם כשמספר האירועים אפס

[IBM db2 Product Analytics](SQL-PATTERNS.md#rw16) · [Page With No Likes](SQL-PATTERNS.md#rw3)

מי שפעל רק מחוץ לתקופה חייב להישאר. מגבילים את האירועים ב־ON או מסננים אותם לפני החיבור. סינון תאריך מימין ב־WHERE אחרי החיבור ישמיט אותו, גם עם OR על מזהה חסר.

```sql
SELECT e.employee_id, COUNT(q.query_id) AS query_count
FROM employees AS e
LEFT JOIN queries AS q
  ON q.employee_id = e.employee_id
 AND q.query_starttime >= TIMESTAMP '2023-07-01 00:00:00+00'
 AND q.query_starttime <  TIMESTAMP '2023-10-01 00:00:00+00'
GROUP BY e.employee_id;
```

גבולות UTC עבור חותמות זמן עם אזור זמן. COUNT על המפתח מימין מתעלם מ־NULL ומחזיר 0 ללא COALESCE. COUNT(*) סופר גם את השורה שנוצרה ללא התאמה. בתרגיל העמודים רוצים להשאיר **רק** את החסרים.

[חזרה למפתח](#index)

<a id="dates"></a>

## שנה, חודש ורבעון בסינון

[Teams Power Users](SQL-PATTERNS.md#rw7) · [IBM db2 Product Analytics](SQL-PATTERNS.md#rw16) · [Histogram of Tweets](SQL-PATTERNS.md#rw1) · [Average Post Hiatus (Part 1)](SQL-PATTERNS.md#rw6) · [App Click-through Rate (CTR)](SQL-PATTERNS.md#rw14)

```sql
WHERE EXTRACT(YEAR FROM event_time) = 2021
```

```sql
WHERE EXTRACT(YEAR FROM sent_date) = 2022
  AND EXTRACT(MONTH FROM sent_date) = 8
```

```sql
AND EXTRACT(YEAR FROM q.query_starttime) = 2023
AND EXTRACT(QUARTER FROM q.query_starttime) = 3
```

EXTRACT פועל ישירות על TIMESTAMP. חודש ורבעון חוזרים בכל שנה. חלופה היא טווח מתחילת התקופה ועד תחילת התקופה הבאה, בלי לכלול את הקצה העליון. ב־[LEFT JOIN](#sql16) בדוק איפה לשים את התנאי.

[חזרה למפתח](#index)

<a id="month"></a>

## חודש כעמודת פלט וקיבוץ

[Average Review Ratings](SQL-PATTERNS.md#rw10)

```sql
SELECT EXTRACT(MONTH FROM submit_date) AS mth,
       product_id,
       ROUND(AVG(stars), 2) AS avg_stars
FROM reviews
GROUP BY 1, 2
ORDER BY 1, 2;
```

השוואה ל־8 מחזירה אמת או שקר. להצגת החודש מחלצים את הערך עצמו. בדוח רב־שנתי קבץ גם לפי שנה אם יש להפריד בין שנים. ב־PostgreSQL עבור double precision ייתכן שיידרש CAST ל־numeric לפני ROUND עם מספר ספרות.

[חזרה למפתח](#index)

<a id="days"></a>

## הפרש בין תאריכים והיום הבא

[Average Post Hiatus (Part 1)](SQL-PATTERNS.md#rw6) · [Second Day Confirmation](SQL-PATTERNS.md#rw15)

```sql
CAST(event_time AS DATE) -- both
DATE(event_time) -- BigQuery
event_time::DATE -- PostgreSQL
```

```sql
SELECT entity_id, MIN(event_time), MAX(event_time)
FROM source_table
GROUP BY entity_id;
```

```sql
DATE_DIFF(end_date, start_date, DAY) -- BigQuery
CAST(end_time AS DATE) - CAST(start_time AS DATE) -- PostgreSQL
```

**הפרש בין הקצוות לכל ישות**

```sql
-- PostgreSQL
CAST(MAX(event_time) AS DATE) - CAST(MIN(event_time) AS DATE)
-- GoogleSQL
DATE_DIFF(DATE(MAX(event_time)), DATE(MIN(event_time)), DAY)
```

**היום הבא כתנאי**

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

חיסור חותמות זמן ב־PostgreSQL מחזיר INTERVAL. לספירת ימים קלנדריים ממירים לתאריך באזור הזמן העסקי. ברירת המחדל ל־TIMESTAMP ב־BigQuery היא UTC. ב־PostgreSQL המרת timestamptz תלויה באזור הזמן של החיבור. התאמה לשעה המדויקת למחרת מגבילה יותר מהתאמה לתאריך בלבד.

[חזרה למפתח](#index)

<a id="sql17"></a>

## טווח בין קצוות באותה קבוצה

[Cards Issued Difference](SQL-PATTERNS.md#rw17) · [Average Post Hiatus (Part 1)](SQL-PATTERNS.md#rw6)

```sql
SELECT card_name, MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;
```

שני הקצוות מחושבים מאותן שורות. אם השאלה מבקשת קצוות של סיכומים חודשיים והקלט הוא אירועים בודדים, סכם קודם לכל ישות וחודש.

[חזרה למפתח](#index)

<a id="conditional"></a>

## ספירה, סכום וממוצע בתנאי

[Laptop vs. Mobile Viewership](SQL-PATTERNS.md#rw5) · [QuickBooks vs TurboTax](SQL-PATTERNS.md#rw13) · [Final Account Balance](SQL-PATTERNS.md#rw12) · [App Click-through Rate (CTR)](SQL-PATTERNS.md#rw14)

| מה מחשבים | ביטוי משותף |
|---|---|
| שורות מתאימות | `COUNT(CASE WHEN condition THEN 1 END)` |
| ישויות שונות | `COUNT(DISTINCT CASE WHEN condition THEN entity_id END)` |
| סכום | `SUM(CASE WHEN condition THEN amount ELSE 0 END)` |
| ממוצע למתאימים | `AVG(CASE WHEN condition THEN amount END)` |

חלופות לספירת שורות מתאימות בקלט שאינו ריק

```sql
SUM(CASE WHEN condition THEN 1 ELSE 0 END)
COUNTIF(condition) -- BigQuery
COUNT(*) FILTER (WHERE condition) -- PostgreSQL
```

COUNT על ביטוי סופר גם ערכים ששווים לאפס, לכן אין להוסיף ELSE 0 בתוך COUNT. בממוצע, אפס יכניס תצפיות נוספות למכנה. SUM על קלט ריק מחזיר NULL. ספירת מזהים ייחודיים וממוצע מותנה הן הרחבות תחביריות כאן.

**דוגמה לספירה לפי תבנית טקסט**

```sql
COUNT(CASE WHEN product LIKE '%TurboTax%' THEN 1 END)
```

**שינוי סימן לכל חשבון**

```sql
SELECT account_id, SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END)
FROM transactions GROUP BY account_id;
```

ELSE שלילי מתאים כשכל סוג אחר הוא משיכה. לדוח כולל בלי פירוט חשבונות משמיטים גם את account_id וגם את GROUP BY.

[חזרה למפתח](#index)

<a id="ctr"></a>

## אחוז, חלוקה באפס ועיגול

[App Click-through Rate (CTR)](SQL-PATTERNS.md#rw14) · [Compressed Mean](SQL-PATTERNS.md#rw18)

```sql
-- PostgreSQL
ROUND(100.0 * COUNT(CASE WHEN event_type = 'click' THEN 1 END)
 / NULLIF(COUNT(CASE WHEN event_type = 'impression' THEN 1 END), 0), 2)
-- BigQuery
ROUND(100 * SAFE_DIVIDE(COUNTIF(event_type = 'click'),
 COUNTIF(event_type = 'impression')), 2)
```

ב־PostgreSQL כופלים ב־100.0 לפני חלוקת שלמים. מעגלים בסוף. בשתי הדוגמאות מכנה אפס מחזיר NULL.

[חזרה למפתח](#index)

<a id="sql18"></a>

## ממוצע משוקלל והמרת טיפוס

[Compressed Mean](SQL-PATTERNS.md#rw18)

סכום המכפלות של הערכים בשכיחויות חלקי סכום השכיחויות.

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

ב־PostgreSQL הביטוי `item_count::DECIMAL` שקול ל־`CAST(item_count AS DECIMAL)`. ההמרה חלה על ערך בכל שורה, הכפל מתבצע לפני הסכימה, והמונה העשרוני שומר על השבר בחלוקה. המרה אחרי חלוקת שלמים לא תחזיר את השבר.

[חזרה למפתח](#index)

<a id="top-n"></a>

## בחירת מובילים לפי ספירה

[Teams Power Users](SQL-PATTERNS.md#rw7) · [Cities With Completed Trades](SQL-PATTERNS.md#rw9)

```sql
SELECT entity_id, COUNT(*) AS metric
FROM source_table
GROUP BY entity_id
ORDER BY metric DESC
LIMIT 2;
```

אם מפתח הקבוצה נמצא בטבלה אחרת, חבר לפני הקיבוץ ובדוק שהחיבור אינו מכפיל אירועים.

```sql
SELECT u.city, COUNT(t.order_id) AS total_orders
FROM users u
JOIN trades t ON u.user_id = t.user_id
WHERE t.status = 'Completed'
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;
```

LIMIT חל על כל התוצאה. להבטחת סדר בתיקו קבע שובר שוויון לפי הדרישה. לבחירה בתוך כל קבוצה נדרש דירוג נפרד.

[חזרה למפתח](#index)

<a id="cte"></a>

## ספירה על תוצאה מחושבת

[Histogram of Tweets](SQL-PATTERNS.md#rw1) · [Duplicate Job Listings](SQL-PATTERNS.md#rw8) · [IBM db2 Product Analytics](SQL-PATTERNS.md#rw16)

רשום מה מייצגת שורה בכל שלב. מחוץ ל־CTE זמינות רק העמודות שהוחזרו ממנו. כינויי הטבלאות הפנימיות נשארים בפנים. אפשר גם להשתמש בתת־שאילתה ב־FROM.

**התפלגות** · המדד הפנימי הופך למפתח קיבוץ.

```sql
WITH per_entity AS (
  SELECT entity_id, COUNT(*) AS n
  FROM events
  GROUP BY entity_id
)
SELECT n, COUNT(*) AS entity_count
FROM per_entity
GROUP BY n;
```

**כפילויות** · מזהה אחד עשוי להשתייך לכמה קבוצות שנשארו.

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

ספירת מזהים ייחודיים בתוך קבוצה שכבר מוגדרת לפי אותו מזהה תחזיר 1 למזהה שאינו חסר. לכן הספירה הסופית חיצונית.

[חזרה למפתח](#index)
