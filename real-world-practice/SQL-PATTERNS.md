# חוברת עזר — זיהוי דפוסי SQL

## אגרגציה על אגרגציה עם קיבוץ נוסף (1.7)

**עקרון הזיהוי:** תלות בין חישובים — החישוב השני מתבצע על תוצאות החישוב הראשון.

**שאלת הזיהוי:** האם אני יכול לבצע את החישוב הסופי ישירות על נתוני המקור, או שאני חייב לחשב קודם מדד ברמת פירוט אחרת?

### דוגמה מתוך DataLemur

[Histogram of Tweets](https://datalemur.com/questions/sql-histogram-tweets) — RW-001.

ניסוח באנגלית כפי שנדון בתרגול (לא אומת מחדש מול האתר):

Given a table of tweets, write a query to obtain a histogram of tweets posted per user in 2022.

Output the tweet count per user as the bucket and the number of users who fall into that bucket.

### ניתוח החישובים

| חלק מהשאלה | משמעות |
|---|---|
| the tweet count per user | חישוב ראשון: מספר הציוצים לכל משתמש |
| as the bucket | תוצאת החישוב הראשון משמשת לקיבוץ |
| the number of users | חישוב שני: ספירת משתמשים |
| who fall into that bucket | החישוב השני תלוי בתוצאת החישוב הראשון |

**הרמז המכריע:** that bucket — הפניה לתוצאת החישוב הקודם.

רמת הפירוט בחישוב הראשון: משתמש. רמת הפירוט הסופית: מספר ציוצים. אין צורך בחיבור טבלאות.

### ניתוח התנאי

| מרכיב | תשובה |
|---|---|
| הרמז | tweets posted in 2022 |
| התנאי | שנת הציוץ היא 2022 |
| תפקיד התנאי | סינון שורות |
| סוג הנתון | TIMESTAMP |
| מועד הסינון | לפני האגרגציה הראשונה |
| מימוש | WHERE + EXTRACT |

```sql
WHERE EXTRACT(YEAR FROM tweet_date) = 2022
```

אין צורך בהמרת סוג הנתון. ב-BigQuery חילוץ שנה מ-TIMESTAMP משתמש כברירת מחדל ב-UTC.

### הבחנה בין דפוסים

- מדדים בלתי תלויים המחושבים מנתוני המקור: אגרגציות רגילות.
- חישוב נוסף על תוצאת אגרגציה: אגרגציה על אגרגציה.
- קיבוץ לפי תוצאת האגרגציה וביצוע חישוב נוסף: אגרגציה על אגרגציה עם קיבוץ נוסף.

### תבנית הפתרון

```sql
WITH first_aggregation AS (
    SELECT
        entity_id,
        COUNT(*) AS metric
    FROM source_table
    WHERE condition
    GROUP BY entity_id
)
SELECT
    metric,
    COUNT(*) AS entity_count
FROM first_aggregation
GROUP BY metric;
```

- CTE: חישוב המדד לכל ישות לאחר סינון השורות.
- שאילתה חיצונית: קיבוץ לפי המדד המחושב וספירת הישויות בכל קבוצה.

### פתרון השאלה

```sql
WITH table1 AS (
    SELECT
        user_id,
        COUNT(tweet_id) AS users_num
    FROM tweets
    WHERE EXTRACT(YEAR FROM tweet_date) = 2022
    GROUP BY user_id
)
SELECT
    users_num AS tweet_bucket,
    COUNT(*) AS users_num
FROM table1
GROUP BY 1;
```
