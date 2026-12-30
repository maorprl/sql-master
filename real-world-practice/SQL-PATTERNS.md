# חוברת עזר — זיהוי דפוסי SQL

## תובנה רוחבית — התחלה מסינון שורות

בשני התרגילים הראשונים המשתמש דיווח שהתחיל בבניית שלד השאילתה באמצעות התנאים.

| שאלה | נקודת ההתחלה | מה נדרש בהמשך |
|---|---|---|
| Histogram of Tweets | WHERE EXTRACT(YEAR FROM tweet_date) = 2022 | זיהוי התלות בין האגרגציות |
| Data Science Skills | WHERE skill IN (...) | זיהוי הצורך באגרגציה ובסינון קבוצות |

**תצפית:** זיהוי סינון השורות לא היה מוקד הקושי בשני התרגילים.

**שאלת המשך מנחה:** לאחר שסיננתי את השורות, אילו חישובים או תנאים עדיין נדרשים כדי להגיע לתוצאה המבוקשת?

זו תובנה ראשונית משני תרגילים, לא כלל המחייב להתחיל תמיד בסינון. יש לבדוק אם היא חוזרת בתרגילים נוספים, במיוחד כאשר אוכלוסיית החישוב שונה מאוכלוסיית התוצאה. בשלב זה אין שינוי בסדר המתודולוגיה.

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

### קשיים וטעויות בזיהוי הדפוס

**החשיבה הראשונית:** התלבטתי בין סיווג מותנה לבין אגרגציה על אגרגציה. זיהיתי את הדפוס בעיקר משום שהשאלה הזכירה לי תרגיל קודם.

**מה היה חסר:** זיהוי שיטתי של התלות בין החישובים. הבחירה בדפוס הייתה נכונה, אך התבססה על מוכרות.

**מה היה צריך לזהות:** tweet count per user הוא החישוב הראשון; as the bucket הופך את תוצאתו לשדה קיבוץ; number of users who fall into that bucket הוא החישוב השני התלוי בראשון.

**הלקח:** כאשר יש מספר חישובים, לבדוק האם הם בלתי תלויים או שאחד מתבצע על תוצאות האחר.

---

## סינון קבוצות לפי מדד מחושב לאחר סינון שורות

**עקרון הזיהוי:** התנאי מתייחס לישות, אך בדיקת העמידה בו דורשת התייחסות למספר רשומות של אותה ישות באמצעות מדד מחושב.

**שאלת הזיהוי:** האם ניתן לבדוק את התנאי בשורה בודדת, או שנדרש לחשב מדד על קבוצת שורות?

### דוגמה מתוך DataLemur — Data Science Skills

הניסוח כפי שסופק בתרגול:

> Given a table of candidates and their skills, you're tasked with finding the candidates best suited for an open Data Science job. You want to find candidates who are proficient in Python, Tableau, and PostgreSQL.
>
> Write a query to list the candidates who possess all of the required skills for the job. Sort the output by candidate ID in ascending order.

**Assumption:** There are no duplicates in the candidates table.

| Column Name | Type |
|---|---|
| candidate_id | integer |
| skill | varchar |

| candidate_id | skill |
|---|---|
| 123 | Python |
| 123 | Tableau |
| 123 | PostgreSQL |
| 234 | R |
| 234 | PowerBI |
| 234 | SQL Server |
| 345 | Python |
| 345 | Tableau |

### ניתוח הרמזים

| הרמז | משמעות |
|---|---|
| Python, Tableau, and PostgreSQL | שלוש מיומנויות נדרשות |
| all of the required skills | נדרשת עמידה בכל שלוש הדרישות |
| הסכמה ונתוני הדוגמה | כל מיומנות נמצאת בשורה נפרדת |
| There are no duplicates | ניתן להשתמש בספירה רגילה |

### ניתוח החישוב

- החישוב המשתמע: מספר המיומנויות הנדרשות שיש לכל מועמד.
- רמת הפירוט במקור: מועמד ומיומנות.
- רמת הפירוט בחישוב ובתוצאה: מועמד.
- מטרת החישוב: בדיקת תנאי ולא הצגת מדד.
- אין צורך בחיבור טבלאות או בשאילתת משנה.

### ניתוח התנאים

| תנאי | תפקיד | מימוש |
|---|---|---|
| המיומנות היא אחת משלוש המיומנויות הנדרשות | סינון שורות לפני האגרגציה | WHERE IN |
| למועמד יש את כל שלוש המיומנויות | סינון קבוצות לאחר האגרגציה | HAVING COUNT(*) = 3 |

לאחר סינון השורות, למועמד 123 יש שלוש רשומות ולמועמד 345 שתיים. רק 123 עומד בתנאי.

### תבנית הפתרון

```sql
SELECT entity_id
FROM source_table
WHERE attribute IN (value1, value2, value3)
GROUP BY entity_id
HAVING COUNT(DISTINCT attribute) = 3;
```

כאשר אין כפילויות של ישות ומאפיין, מספיק COUNT(*).

### פתרון השאלה

```sql
SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(*) = 3
ORDER BY candidate_id;
```

### קשיים וטעויות בזיהוי הדפוס

**החשיבה הראשונית:** סינון שורות לפי שלוש מיומנויות באמצעות WHERE IN. תחילה נשקלו גם AND ושאילתת משנה.

**מה היה חסר:** לא זיהיתי שהדרישה לקיום כל שלוש המיומנויות מחייבת ספירה ברמת המועמד, אף שלא התבקשתי להציג ספירה בתוצאה.

**מדוע טעיתי:** התמקדתי בערכי התנאי ולא ברמת הפירוט שבה צריך לבדוק אותו. מבנה הרשומות לא היה ברור לי מניסוח השאלה בלבד; הסכמה ונתוני הדוגמה הבהירו אותו.

**מה היה צריך לזהות:** IN מבטיח שכל שורה שנותרה מכילה מיומנות רלוונטית, אך אינו מבטיח שלמועמד יש את כולן. לשם כך נדרשת ספירה לאחר הסינון ובדיקת תוצאתה ב-HAVING.

**דיוק במימוש:** בניסיון המתוקן הוצג גם COUNT(*) AS skills ונכתב HAVING COUNT(*) >= 3. הלוגיקה נכונה בהיעדר כפילויות, אך אין צורך להציג את המדד, ועדיף לבטא את התנאי באמצעות = 3.

**הלקח:** כשמזהים תנאי, לבדוק לא רק מהם הערכים הנדרשים, אלא גם האם ניתן לבדוק את העמידה בו ברמת שורה בודדת. לא כל חישוב נדרש מופיע במפורש בשאלה; לעיתים יש להסיק אותו מתוך התנאי העסקי ורמת הפירוט של נתוני המקור.
