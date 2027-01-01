# צ׳יט שיט SQL · תרגול לפי חברה

[חוברת התרגול](SQL-PATTERNS.md) · [פרוטוקול](README.md)

## מפתח תרחישי שימוש

| תחום | תרחיש | תרגיל |
|---|---|---|
| חיפוש וסינון טקסט | [חיפוש מחרוזת ללא תלות בגודל האותיות](#case-insensitive-search) | [02](SQL-PATTERNS.md#ex-02) |
| חיפוש וסינון טקסט | [חיפוש לפי סיומת מדויקת](#suffix-search) | [05](SQL-PATTERNS.md#ex-05) |

## חיפוש וסינון טקסט

<a id="case-insensitive-search"></a>

### חיפוש מחרוזת ללא תלות בגודל האותיות

**תרחיש עסקי:** איתור לקוחות לפי מחרוזת המופיעה בכל מקום בשם החברה, ללא הבחנה בין אותיות גדולות לקטנות.

**מילות זיהוי:** contains, ignoring case, case-insensitive.

**כלל החלטה:** חיפוש בכל מקום דורש תבנית עם אחוזים משני הצדדים; להשוואה ללא תלות בגודל האותיות ממירים את העמודה ואת מחרוזת החיפוש לאותיות קטנות.

**תחביר משותף ל־BigQuery ול־PostgreSQL:**

```sql
WHERE LOWER(column_name) LIKE '%text%'
```

**דוגמה:**

```sql
WHERE LOWER(company_name) LIKE '%tech%'
```

מתאים ל־TechWorks, Biotech ו־TECH Solutions.

**מלכודות:** המרה ב־SELECT בלבד אינה משפיעה על הסינון. התבנית צריכה להיות באותיות קטנות. ערכי NULL אינם עוברים את התנאי.

[תרגיל 02](SQL-PATTERNS.md#ex-02).

תרגול חוזר: [E01 — Booking.com](easy/QUESTIONS.md#e01).

<a id="suffix-search"></a>

### חיפוש לפי סיומת מדויקת

**תרחיש עסקי:** איתור כתובות דוא״ל בדומיין מסוים.

**מילות זיהוי:** ends with, suffix, email domain.

**כלל החלטה:** אחוז בתחילת התבנית בלבד מאפשר כל קידומת אך מחייב סיומת מדויקת.

**תחביר משותף ל־BigQuery ול־PostgreSQL:**

```sql
WHERE LOWER(column_name) LIKE '%suffix'
```

**דוגמה:**

```sql
WHERE LOWER(Email) LIKE '%@gmail.com'
```

**מלכודת:** `LIKE '%gmail%'` מתאים גם ל־d@gmail.com.example. אין להוסיף אחוז בסוף כאשר נדרשת סיומת מדויקת. סימן @ מונע התאמה לדומיין כגון notgmail.com. התבנית אינה בדיקת תקינות מלאה של כתובת דוא״ל.

[תרגיל 05](SQL-PATTERNS.md#ex-05).
