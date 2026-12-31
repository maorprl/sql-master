# צ׳יט שיט SQL · סבב 2

[חוברת התרגול](SQL-PATTERNS.md) · [פרוטוקול התיעוד](README.md)

## מפתח תרחישי שימוש

| תחום | פונקציה | תרגיל |
|---|---|---|
| פונקציות מתמטיות | [ערך מוחלט (ABS)](#abs) | [02](SQL-PATTERNS.md#ex-02) |
| פונקציות מתמטיות | [עיגול (ROUND)](#round) | [03](SQL-PATTERNS.md#ex-03) |
| פונקציות טקסט | [שרשור (CONCAT)](#concat) | [03](SQL-PATTERNS.md#ex-03) |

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

[תרגיל 03](SQL-PATTERNS.md#ex-03).

<a id="concat"></a>

## פונקציות טקסט — שרשור (CONCAT ו-||)

**תחביר משותף ל-PostgreSQL ול-BigQuery:**

```sql
CONCAT(value1, value2, ...)
CONCAT('$', 36, ' million') -- $36 million
```

**חלופה — אופרטור שרשור:**

```sql
' למיון מספרי יש להשתמש במדד המספרי המקורי ולא בטקסט המעוצב. טיפול ב-NULL שונה בין הניבים: PostgreSQL מתעלם מארגומנט NULL, ואילו BigQuery מחזיר NULL.

[תרגיל 03](SQL-PATTERNS.md#ex-03).
 || CAST(36 AS STRING) || ' million' -- BigQuery
' למיון מספרי יש להשתמש במדד המספרי המקורי ולא בטקסט המעוצב. טיפול ב-NULL שונה בין הניבים: PostgreSQL מתעלם מארגומנט NULL, ואילו BigQuery מחזיר NULL.

[תרגיל 03](SQL-PATTERNS.md#ex-03).
 || CAST(36 AS TEXT) || ' million' -- PostgreSQL
```

ב-PostgreSQL אפשר גם לשרשר ישירות מספר לצד טקסט. ב-BigQuery יש להמיר את המספר לטקסט עבור האופרטור. בשני הניבים שרשור באמצעות || עם NULL מחזיר NULL.

**מלכודת:** התוצאה היא טקסט. למיון מספרי יש להשתמש במדד המספרי המקורי ולא בטקסט המעוצב. טיפול ב-NULL שונה בין הניבים: PostgreSQL מתעלם מארגומנט NULL, ואילו BigQuery מחזיר NULL.

[תרגיל 03](SQL-PATTERNS.md#ex-03).
