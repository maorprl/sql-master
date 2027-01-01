# צ׳יט שיט SQL · סבב 2

[חוברת התרגול](SQL-PATTERNS.md) · [פרוטוקול התיעוד](README.md)

## מפתח תרחישי שימוש

| תחום | פונקציה | תרגיל |
|---|---|---|
| פונקציות מתמטיות | [ערך מוחלט (ABS)](#abs) | [02](SQL-PATTERNS.md#ex-02) |
| פונקציות מתמטיות | [עיגול (ROUND)](#round) | [03](SQL-PATTERNS.md#ex-03) · [07](SQL-PATTERNS.md#ex-07) · [10](SQL-PATTERNS.md#ex-10) |
| חישובים יחסיים | [מניעת חלוקה באפס (NULLIF, SAFE_DIVIDE)](#safe-division) | [07](SQL-PATTERNS.md#ex-07) · [10](SQL-PATTERNS.md#ex-10) |
| אגרגציות מותנות | [אגרגציות מותנות — COUNT, SUM, AVG, DISTINCT](#conditional-distinct-count) | [07](SQL-PATTERNS.md#ex-07) · [10](SQL-PATTERNS.md#ex-10) |
| פונקציות טקסט | [שרשור (CONCAT)](#concat) | [03](SQL-PATTERNS.md#ex-03) |
| פונקציות חלון | [מספור שורות (ROW_NUMBER)](#row-number) | [05](SQL-PATTERNS.md#ex-05) |
| פונקציות חלון | [השוואת פונקציות דירוג (ROW_NUMBER, RANK, DENSE_RANK)](#ranking-functions) | [05](SQL-PATTERNS.md#ex-05) · [06](SQL-PATTERNS.md#ex-06) · [08](SQL-PATTERNS.md#ex-08) · [09](SQL-PATTERNS.md#ex-09) |

<a id="abs"></a>

## פונקציות מתמטיות — ערך מוחלט (ABS)

מחזיר את גודל הערך ללא סימן שלילי. שימוש לדוגמה: הצגת סכום הפסד כמספר חיובי.

**תחביר משותף ל-PostgreSQL ול-BigQuery:**

```sql
ABS(expression)
```

```sql
ABS(-150) -- 150
```

**שים לב:** ABS משנה גם ערכים שליליים לחיוביים; אינו מסנן אותם. ערך NULL נשאר NULL.

[תרגיל 02](SQL-PATTERNS.md#ex-02).


<a id="round"></a>

## פונקציות מתמטיות — עיגול (ROUND)

**תחביר משותף ל-PostgreSQL ול-BigQuery:**

```sql
ROUND(expression)
ROUND(expression, decimal_places)
```

```sql
ROUND(12.345, 2) -- 12.35
ROUND(36400000.0 / 1000000) -- 36
```

לעיגול במיליונים בתצוגה מחלקים במיליון ומעגלים. ב-PostgreSQL יש להימנע מחלוקת שלמים כשנדרש שבר; אפשר להשתמש במחלק עשרוני. גרסת ROUND עם מספר ספרות ב-PostgreSQL דורשת numeric ולא double precision.

**עיגול תוצאה מסוג float לשתי ספרות:**

PostgreSQL — יש להמיר ל־numeric לפני שימוש ב־ROUND עם שני ארגומנטים:

```sql
ROUND(CAST(expression AS NUMERIC), 2)
-- PostgreSQL shorthand:
ROUND(expression::numeric, 2)
```

BigQuery — אפשר לעגל FLOAT64 ישירות:

```sql
ROUND(expression, 2)
```

[תרגיל 03](SQL-PATTERNS.md#ex-03) · [תרגיל 07](SQL-PATTERNS.md#ex-07) · [תרגיל 10](SQL-PATTERNS.md#ex-10).

<a id="concat"></a>

## פונקציות טקסט — שרשור (CONCAT ו-||)

**תחביר משותף ל-PostgreSQL ול-BigQuery:**

```sql
CONCAT(value1, value2, ...)
CONCAT('$', 36, ' million') -- $36 million
```

**חלופה — אופרטור שרשור:**

```sql
SELECT '$' || CAST(36 AS STRING) || ' million' -- BigQuery
SELECT '$' || CAST(36 AS TEXT) || ' million' -- PostgreSQL
```

ב-PostgreSQL אפשר גם לשרשר ישירות מספר לצד טקסט. ב-BigQuery יש להמיר את המספר לטקסט עבור האופרטור. בשני הניבים שרשור באמצעות || עם NULL מחזיר NULL.

**מלכודת:** התוצאה היא טקסט. למיון מספרי יש להשתמש במדד המספרי המקורי ולא בטקסט המעוצב. טיפול ב-NULL שונה בין הניבים: PostgreSQL מתעלם מארגומנט NULL, ואילו BigQuery מחזיר NULL.

[תרגיל 03](SQL-PATTERNS.md#ex-03).

<a id="row-number"></a>

## פונקציות חלון — מספור שורות (ROW_NUMBER)

מעניקה מספר סידורי ייחודי לכל שורה בתוך החלון, החל מ-1, ללא צמצום מספר השורות.

**תחביר ב-PostgreSQL וב-BigQuery:** ארבעת השילובים תקינים.

```sql
ROW_NUMBER() OVER ()
ROW_NUMBER() OVER (ORDER BY column2)
ROW_NUMBER() OVER (PARTITION BY column1)
ROW_NUMBER() OVER (
    PARTITION BY column1
    ORDER BY column2 ASC
)
```

| רכיב | תפקיד |
|---|---|
| PARTITION BY | קובע היכן המספור מתחיל מחדש; בהיעדרו כל הרשומות בחלון אחד |
| ORDER BY | קובע את סדר המספור; בהיעדרו אין סדר מובטח |
| ASC / DESC | כיוון המספור; ברירת המחדל ASC |

דוגמה:

```sql
ROW_NUMBER() OVER (
    PARTITION BY user_id
    ORDER BY transaction_date
) AS rn
```

סינון לפי rn ב-PostgreSQL נעשה בשאילתה חיצונית; ב-BigQuery ניתן להשתמש גם ב-QUALIFY. כאשר ערכי המיון זהים, יש להוסיף שובר שוויון אם נדרש סדר חד-משמעי.

[תרגיל 05](SQL-PATTERNS.md#ex-05).


<a id="ranking-functions"></a>

## פונקציות חלון — השוואת פונקציות דירוג (ROW_NUMBER, RANK, DENSE_RANK)

**תחביר משותף ל־PostgreSQL ול־BigQuery:**

```sql
ROW_NUMBER() OVER (ORDER BY salary DESC)
RANK() OVER (ORDER BY salary DESC)
DENSE_RANK() OVER (ORDER BY salary DESC)
```

לדירוג נפרד בכל קבוצה מוסיפים PARTITION BY לפני ORDER BY:

```sql
DENSE_RANK() OVER (
    PARTITION BY department_id
    ORDER BY salary DESC
)
```

| פונקציה | שימוש | דירוג עבור 5000, 5000, 4000, 3000 |
|---|---|---|
| ROW_NUMBER | מספר סידורי לכל רשומה | 1, 2, 3, 4 |
| RANK | דירוג עם שוויון ודילוגים | 1, 1, 3, 4 |
| DENSE_RANK | דירוג ערכים ללא דילוגים | 1, 1, 2, 3 |

ב־PostgreSQL ניתן להשמיט ORDER BY גם ב־RANK וב־DENSE_RANK, ואז כל השורות בקבוצה מקבלות 1. ב־BigQuery שתי הפונקציות מחייבות ORDER BY. ללא PARTITION BY כל השורות בחלון אחד. מיון בתוך OVER אינו מבטיח סדר הצגה סופי.

לסינון לפי דירוג ב־PostgreSQL משתמשים ב־CTE או בשאילתת משנה; ב־BigQuery אפשר גם QUALIFY. דירוג זהה אינו הסרת כפילויות; לצורך החזרת ערך יחיד אפשר להשתמש ב־SELECT DISTINCT.

**חלופה לבחירת הערך ה־N הייחודי בלבד (שני הניבים):**

```sql
SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
```

OFFSET 1 מדלג על הערך הראשון. אם קיימות משכורות NULL יש להחריג אותן לפני המיון או הדירוג.

[תרגיל 05](SQL-PATTERNS.md#ex-05) · [תרגיל 06](SQL-PATTERNS.md#ex-06) · [תרגיל 08](SQL-PATTERNS.md#ex-08) · [תרגיל 09](SQL-PATTERNS.md#ex-09).


<a id="safe-division"></a>

## חישובים יחסיים — מניעת חלוקה באפס (NULLIF, SAFE_DIVIDE)

כאשר המכנה עשוי להיות אפס, למשל בחישוב שיעור המרה או אחוז מתוך סך פעילות, יש למנוע שגיאת חלוקה באפס.

**PostgreSQL ו־BigQuery:**

```sql
numerator / NULLIF(denominator, 0)
100.0 * numerator / NULLIF(denominator, 0)
```

NULLIF מחזיר NULL כאשר המכנה שווה לאפס, ולכן תוצאת החלוקה היא NULL. הכפלה ב־100.0 לפני החלוקה מונעת חלוקת שלמים ב־PostgreSQL כאשר שני המדדים שלמים.

**BigQuery — חלופה ייעודית:**

```sql
SAFE_DIVIDE(numerator, denominator)
100.0 * SAFE_DIVIDE(numerator, denominator)
```

SAFE_DIVIDE מחזיר NULL במקרה של שגיאת חלוקה, לרבות מכנה אפס.

**שים לב:** יחס שאינו מוגדר אינו בהכרח אפס. משתמשים ב־COALESCE להחלפת NULL באפס רק אם זו הדרישה העסקית.

[תרגיל 07](SQL-PATTERNS.md#ex-07) · [תרגיל 10](SQL-PATTERNS.md#ex-10).


<a id="conditional-distinct-count"></a>

## אגרגציות מותנות — בחירת COUNT, SUM, AVG ו־DISTINCT

**כלל בחירה:** מה מחשבים (כמות, סכום או ממוצע)? האם רק רשומות המקיימות תנאי משתתפות במדד? האם יש לספור ישויות ייחודיות?

**תחביר משותף ל־PostgreSQL ול־BigQuery:**

| דרישה | תחביר |
|---|---|
| ספירת רשומות | `COUNT(CASE WHEN condition THEN 1 END)` |
| ספירת רשומות באמצעות דגלים | `SUM(CASE WHEN condition THEN 1 ELSE 0 END)` |
| ספירת ישויות ייחודיות | `COUNT(DISTINCT CASE WHEN condition THEN entity_id END)` |
| סכימת ערכים | `SUM(CASE WHEN condition THEN amount ELSE 0 END)` |
| ממוצע ערכים | `AVG(CASE WHEN condition THEN amount END)` |

**בחירת THEN ו־ELSE:** הפונקציה החיצונית קובעת את האגרגציה. THEN 1 משמש לספירת רשומות, THEN entity_id לספירה ייחודית, ו־THEN amount לסכום או ממוצע. ללא ELSE מתקבל NULL. COUNT ו־AVG מתעלמים מ־NULL; ELSE 0 בתוך COUNT יספור גם רשומות שאינן עומדות בתנאי, ובתוך AVG יכלול אותן כמספר אפס. SUM של דגלים מחזיר NULL באוכלוסייה ריקה, בעוד COUNT מחזיר 0.

### דוגמאות עסקיות — אותה טבלת orders

נתונים להמחשה:

| order_id | customer_id | status | amount |
|---:|---:|---|---:|
| 1 | 101 | Completed | 100 |
| 2 | 101 | Completed | 200 |
| 3 | 102 | Completed | 300 |
| 4 | 103 | Cancelled | 400 |

**1. כמה הזמנות הושלמו? — ספירה מותנית**

```sql
SELECT COUNT(CASE WHEN status = 'Completed' THEN 1 END)
    AS completed_orders
FROM orders;
-- 3
```

**2. כמה לקוחות ייחודיים השלימו הזמנה? — ספירה ייחודית מותנית**

```sql
SELECT COUNT(DISTINCT CASE
    WHEN status = 'Completed' THEN customer_id
END) AS completed_customers
FROM orders;
-- 2
```

לקוח 101 נספר פעם אחת, אף שהשלים שתי הזמנות.

**3. כמה הזמנות הושלמו? — סכימת דגלים**

```sql
SELECT SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END)
    AS completed_orders
FROM orders;
-- 3
```

**4. מה סך ההכנסות מהזמנות שהושלמו? — סכימה מותנית**

```sql
SELECT SUM(CASE WHEN status = 'Completed' THEN amount ELSE 0 END)
    AS completed_revenue
FROM orders;
-- 600
```

**5. מה שווי ההזמנה הממוצע של הזמנות שהושלמו? — ממוצע מותנה**

```sql
SELECT AVG(CASE WHEN status = 'Completed' THEN amount END)
    AS avg_completed_order
FROM orders;
-- 200
```

אם מוסיפים ELSE 0 לממוצע, התוצאה תהיה 150 במקום 200, כי גם ההזמנה שבוטלה תשתתף במכנה.

**6. מה שיעור הלקוחות שהשלימו לפחות הזמנה אחת? — יחס בין ספירות ייחודיות**

```sql
SELECT ROUND(
    1.0 * COUNT(DISTINCT CASE
        WHEN status = 'Completed' THEN customer_id
    END) / NULLIF(COUNT(DISTINCT customer_id), 0),
    2
) AS completion_rate
FROM orders;
-- 0.67
```

המונה הוא 2 לקוחות ייחודיים והמכנה הוא 3 לקוחות ייחודיים. הפלט הוא יחס, לא אחוז. כאן אוכלוסיית הבסיס היא לקוחות המופיעים ב־orders בלבד.

**חלופות לפי ניב:**

PostgreSQL:

```sql
COUNT(*) FILTER (WHERE condition)
COUNT(DISTINCT entity_id) FILTER (WHERE condition)
SUM(amount) FILTER (WHERE condition)
AVG(amount) FILTER (WHERE condition)
```

BigQuery:

```sql
COUNTIF(condition)
COUNT(DISTINCT IF(condition, entity_id, NULL))
SUM(IF(condition, amount, 0))
AVG(IF(condition, amount, NULL))
```

בספירה ייחודית אין להשתמש ב־THEN 1: DISTINCT יספור לכל היותר ערך אחד. לאחר חיבור 1:N יש לבדוק מהי הישות הנספרת; DISTINCT על מזהה מתאים מונע ספירה כפולה, אך אינו פתרון כללי לסכומים משוכפלים. כאשר התנאי חל על מדד אחד בלבד, אין להעבירו ל־WHERE אם הדבר משנה מדדים אחרים.

[תרגיל 07](SQL-PATTERNS.md#ex-07) · [תרגיל 10](SQL-PATTERNS.md#ex-10).
