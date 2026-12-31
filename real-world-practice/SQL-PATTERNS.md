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


## מפתח לפי משפחות המאגר

מספרי התרגילים מקשרים לניתוח. לנוסח המקורי ולתיעוד הניסיון ראו [יומן](PRACTICE-LOG.md). לתחביר ראו [צ׳יט שיט](SQL-CHEATSHEET.md).

| נושא | תרגילים |
|---|---|
| 1.2 קיבוץ והפרש בין מדדים | [6](#rw6), [10](#rw10), [17](#rw17) |
| 1.3 סינון שורות וקבוצות | [2](#rw2), [4](#rw4), [15](#rw15) |
| 1.4 אגרגציות מותנות | [5](#rw5), [12](#rw12), [13](#rw13), [14](#rw14) |
| 1.5 חיבור ואגרגציה | [9](#rw9), [16](#rw16) |
| 1.6 אגרגציה על אגרגציה עם תוצאה כללית | [8](#rw8) |
| 1.7 אגרגציה על אגרגציה עם קיבוץ נוסף | [1](#rw1), [16](#rw16) |
| 3.1 היעדר פעילות | [3](#rw3) |
| 3.4 דרישות מצטברות | [2](#rw2) |
| 5.1–5.2 שיעור לפי קבוצה | [14](#rw14) |
| 5.6 ממוצע משוקלל | [18](#rw18) |
| 6.1 בחירת מובילים | [7](#rw7), [9](#rw9) |
| 7.1 שימור ישויות ללא פעילות | [16](#rw16) |
| X3 חיבור עצמי | [11](#rw11) |

## אגרגציות מקובצות לפי שילוב עמודות (1.2)

<a id="rw10"></a>

### דוגמה מתוך DataLemur — Average Review Ratings (שאלה 10)

> Given the reviews table, write a query to retrieve the average star rating for each product, grouped by month. The output should display the month as a numerical value, product ID, and average star rating rounded to two decimal places. Sort the output first by month and then by product ID.

**עקרון הזיהוי:** המדד מחושב לכל שילוב של ערכי הממדים המבוקשים; רמת הפירוט של הקיבוץ היא רמת התוצאה הסופית.

**שאלת הזיהוי:** האם הקיבוץ מחזיר את התוצאה הסופית או תוצאת ביניים לחישוב נוסף?

| רכיב | משמעות |
|---|---|
| for each product, grouped by month | קיבוץ לפי מוצר ומספר חודש |
| average star rating | AVG(stars) |
| rounded to two decimal places | ROUND(AVG(stars), 2) |
| sort first by month and then by product ID | ORDER BY month, product_id |

אין תנאי סינון מפורש. מספר חודש בלבד מאחד חודשים מקבילים משנים שונות, בהתאם לפלט המבוקש; אם נדרש חודש קלנדרי נפרד לכל שנה, יש לכלול שנה.

### פתרון

```sql
SELECT EXTRACT(MONTH FROM submit_date) AS mth,
       product_id,
       ROUND(AVG(stars), 2) AS avg_stars
FROM reviews
GROUP BY 1, 2
ORDER BY 1, 2;
```

### קשיים וטעויות בזיהוי הדפוס

המשתמש קיבל תחביר EXTRACT ו-ROUND, שאל אם EXTRACT מופיע ב-SELECT ודיווח על תוצאה בוליאנית; הוסבר ההבדל בין חילוץ ערך לבין השוואה. לאחר מכן כתב את האגרגציה והקיבוץ נכון, והשלים מיון לאחר משוב. הפתרון נבדק לוגית בלבד.

**הלקח:** קיבוץ נובע מרמת הפירוט העסקית ולא רק מדרישת התחביר. EXTRACT הוא ביטוי מחושב שאינו אגרגציה. בניגוד לשאלה 8, הקיבוץ כאן הוא התוצאה הסופית ולכן אין צורך בשלב נוסף.

ראו [תאריכים](SQL-CHEATSHEET.md#dates).

## חישוב מדד באמצעות תוצאות אגרגציה — הפרש בין MIN ו-MAX

**עקרון הזיהוי:** כאשר המדד המבוקש הוא הפרש בין שני ערכי קיצון באותה קבוצה, ניתן לחשב את שתי האגרגציות ולשלב אותן בביטוי אחד, ללא אגרגציה נוספת.

**שאלת הזיהוי:** האם המדד המבוקש ניתן לחישוב באמצעות שילוב תוצאות אגרגציה באותה רמת פירוט?

<a id="rw6"></a>

### דוגמה מתוך DataLemur — Days Between Posts (שאלה 6)

> Given a table of Facebook posts, for each user who posted at least twice in 2021, write a query to find the number of days between each user’s first post of the year and last post of the year in the year 2021. Output the user and number of the days between each user's first and last post.

### ניתוח הרמזים והחישובים

| רמז | משמעות |
|---|---|
| for each user | רמת פירוט: משתמש |
| first post / last post | MIN(post_date), MAX(post_date) |
| number of days between | הפרש תאריכים |

### ניתוח התנאים

| תנאי | תפקיד | מימוש |
|---|---|---|
| in 2021 | סינון שורות | WHERE EXTRACT(YEAR FROM post_date) = 2021 |
| posted at least twice | סינון קבוצות | HAVING COUNT(post_id) >= 2 |

### תבנית הפתרון

```sql
SELECT entity_id,
       DATE_DIFF(DATE(MAX(event_time)), DATE(MIN(event_time)), DAY) AS days_between
FROM source_table
GROUP BY entity_id;
```

התבנית היא ב-BigQuery עבור TIMESTAMP. ב-PostgreSQL משתמשים בחיסור ערכי DATE.

### פתרון השאלה — PostgreSQL

```sql
SELECT user_id,
       CAST(MAX(post_date) AS DATE) - CAST(MIN(post_date) AS DATE) AS days_between
FROM posts
WHERE EXTRACT(YEAR FROM post_date) = 2021
GROUP BY user_id
HAVING COUNT(post_id) >= 2;
```

### קשיים וטעויות בזיהוי הדפוס

**החשיבה הראשונית:** בניתי תחילה שלד עם WHERE, GROUP BY ו-HAVING. השנה בניסיון הראשון הייתה 2022 במקום 2021 ותוקנה.

**החישוב:** לאחר קבלת דף עזר שכלל MIN, MAX ופונקציות תאריך, שילבתי את ערכי הקיצון ב-DATE_DIFF. הלוגיקה נכונה, אך התחביר היה של BigQuery ולא PostgreSQL.

**הקושי:** זכירת תרחישי תאריכים, שילוב הפונקציות והבדלים בין הסביבות. לאחר הסבר על CAST וחיסור תאריכים נכתב פתרון תקין; לא אומתה הרצה באתר.

**הלקח:** אפשר לבנות את שלד השאילתה לפני בחירת פונקציות התאריך. EXTRACT עובד ישירות על TIMESTAMP; ההמרה ל-DATE נדרשת כאן כדי לקבל הפרש ימים קלנדריים כמספר שלם.

ראו [צ'יט שיט — תאריכים](SQL-CHEATSHEET.md#dates).

---

<a id="rw17"></a>

### RW-017 — פער בין שני ערכי קיצון · 1.2

[DataLemur](https://datalemur.com/questions/cards-issued-difference) · תקציר באנגלית

> For each card, how far apart are the highest and lowest monthly issuance counts? Show the largest gaps first.

**הרמז** · הנתון החודשי כבר קיים. לכל כרטיס מחפשים שני קצוות באותה קבוצת חודשים. אין תנאי שמחלק את החודשים לשתי קבוצות. שתי הסכימות שהוצעו היו מאבדות את ערכי הקיצון. כמו בשאלה 6, שני המדדים מחושבים באותה רמת פירוט.

[תבנית SQL](SQL-CHEATSHEET.md#sql17)

## סינון קבוצות לפי מדד מחושב לאחר סינון שורות

**עקרון הזיהוי:** התנאי מתייחס לישות, אך בדיקת העמידה בו דורשת התייחסות למספר רשומות של אותה ישות באמצעות מדד מחושב.

**שאלת הזיהוי:** האם ניתן לבדוק את התנאי בשורה בודדת, או שנדרש לחשב מדד על קבוצת שורות?

<a id="rw2"></a>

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

---

## סינון שורות לפי ערך חסר (IS NULL)

**עקרון הזיהוי:** כאשר התנאי העסקי מוגדר באמצעות ערך חסר בעמודה קיימת וניתן לבדוק אותו ברמת שורה בודדת, מספיק סינון שורות.

**שאלת הזיהוי:** האם ניתן לבדוק את התנאי ישירות בעמודה קיימת, ללא חישוב מקדים?

<a id="rw4"></a>

### דוגמה מתוך DataLemur — Tesla, Unfinished Parts (שאלה 4)

הניסוח כפי שסופק בתרגול:

> Tesla is investigating production bottlenecks and they need your help to extract the relevant data. Write a query to determine which parts have begun the assembly process but are not yet finished.
>
> Assumptions:
> - parts_assembly table contains all parts currently in production, each at varying stages of the assembly process.
> - An unfinished part is one that lacks a finish_date.

### ניתוח הרמזים

| הרמז | משמעות |
|---|---|
| all parts currently in production | אוכלוסיית המקור כבר כוללת את החלקים שבייצור |
| not yet finished | נדרש להחזיר רק חלקים שלא הושלמו |
| lacks a finish_date | התנאי מוגדר במפורש כערך חסר בעמודה |

### ניתוח החישוב

אין צורך בחישוב, באגרגציה, בסיווג או בחיבור טבלאות. הפלט לפי הפתרון הרשמי שסופק כולל part ו-assembly_step, ברמת רשומת שלב הרכבה.

### ניתוח התנאים

| תנאי | תפקיד | מימוש |
|---|---|---|
| תאריך הסיום חסר | סינון שורות | WHERE finish_date IS NULL |

אין צורך בסינון נוסף של חלקים שבייצור, בהתאם להנחת השאלה.

### תבנית הפתרון

```sql
SELECT required_columns
FROM source_table
WHERE relevant_column IS NULL;
```

### פתרון השאלה

```sql
SELECT part, assembly_step
FROM parts_assembly
WHERE finish_date IS NULL;
```

### הלקח

כאשר הדרישה העסקית מתורגמת ישירות לתנאי על עמודה קיימת, אין צורך בחישוב מקדים. לבדיקת ערך חסר משתמשים ב-IS NULL ולא ב-= NULL.

---

<a id="rw15"></a>

### RW-015 — סינון לפי הפרש תאריכים לאחר JOIN
**עקרון הזיהוי:** תנאי על שתי עמודות תאריך משתי טבלאות; אין אגרגציה.
**שאלת הזיהוי:** האם הפרש התאריכים הוא מדד להצגה או תנאי לסינון?
**שאלת המקור:** Assume you're given tables with information about TikTok user sign-ups and confirmations through email and text. New users on TikTok sign up using their email addresses, and upon sign-up, each user receives a text message confirmation to activate their account. Write a query to display the user IDs of those who did not confirm their sign-up on the first day, but confirmed on the second day.
**חישוב ותנאים:** חיבור email_id, הפרש יום קלנדרי אחד, signup_action Confirmed.
```sql
SELECT user_id FROM emails e
JOIN texts t ON e.email_id = t.email_id
WHERE CAST(action_date AS DATE) - CAST(signup_date AS DATE) = 1
  AND signup_action IN ('Confirmed');
```
חלופה רשמית: action_date = signup_date + INTERVAL '1 day'. שקולה בדוגמה שבה השעות חצות, לא בהכרח בשעות שונות. אם אפשר לאשר מספר פעמים, נדרשת בדיקת אי-אישור ביום הראשון; הפתרון הרשמי אינו בודק זאת בנפרד. IN לערך יחיד תקין. המשתמש כתב JOIN ותנאים לאחר קבלת תחביר הפרש ימים; תחילה שאל גם על CASE. G-004.


## אגרגציות מותנות — ספירה מותנית של רשומות

**עקרון הזיהוי:** חישוב מספר מדדים באותה רמת פירוט, כאשר לכל מדד תנאי שונה.

**שאלת הזיהוי:** האם כל הרשומות משתתפות בכל אחד מהחישובים, או שלכל חישוב נדרשת אוכלוסיית רשומות אחרת?

<a id="rw5"></a>

### דוגמה מתוך DataLemur — Laptop vs. Mobile Viewership (שאלה 5)

לפי ההקדמה שסופקה באתר, זו גם שאלה 3 בפרק SQL בספר Ace the Data Science Interview (לא אומת מול הספר).

> Assume you're given the table on user viewership categorised by device type where the three types are laptop, tablet, and phone.
>
> Write a query that calculates the total viewership for laptops and mobile devices where mobile is defined as the sum of tablet and phone viewership. Output the total viewership for laptops as laptop_reviews and the total viewership for mobile devices as mobile_views.

הניסוח שסופק מכיל laptop_reviews, אך בדוגמת הפלט ובפתרון הרשמי מופיע laptop_views; נשתמש בשם האחרון.

### ניתוח הרמזים והחישובים

| הרמז | משמעות |
|---|---|
| total viewership | ספירת רשומות צפייה, לא ספירת משתמשים ייחודיים |
| for laptops and mobile devices | שני מדדים נפרדים בשורת תוצאה אחת |
| sum of tablet and phone viewership | ספירת צפיות בשני סוגי מכשירים יחד, לא סכימת עמודה מספרית |

רמת הפירוט: שורה אחת לכל הטבלה, ללא GROUP BY.

### ניתוח התנאים

| מדד | תנאי | תפקיד |
|---|---|---|
| laptop_views | device_type = 'laptop' | חישוב מותנה |
| mobile_views | device_type IN ('tablet', 'phone') | חישוב מותנה |

mobile הוא שם הקטגוריה העסקית, לא ערך בעמודת המקור.

### תבניות הפתרון

```sql
COUNT(CASE WHEN condition THEN 1 END)
SUM(CASE WHEN condition THEN 1 ELSE 0 END)
COUNTIF(condition) -- BigQuery
COUNT(*) FILTER (WHERE condition) -- PostgreSQL
```

COUNT עם CASE סופר ערכים שאינם NULL. SUM עם CASE סוכם דגלים של 1 ו-0 (בטבלה ריקה SUM מחזיר NULL, בעוד COUNT מחזיר 0). FILTER אינו נתמך בתחביר BigQuery.

תחבירי אגרגציה מותנית נוספים לעזר:

```sql
COUNT(DISTINCT CASE WHEN condition THEN entity_id END)
SUM(CASE WHEN condition THEN amount ELSE 0 END)
AVG(CASE WHEN condition THEN amount END)
```

### פתרון השאלה

```sql
SELECT
    COUNT(CASE WHEN device_type = 'laptop' THEN 1 END) AS laptop_views,
    COUNT(CASE WHEN device_type IN ('tablet', 'phone') THEN 1 END) AS mobile_views
FROM viewership;
```

חלופה ב-BigQuery:

```sql
SELECT
    COUNTIF(device_type = 'laptop') AS laptop_views,
    COUNTIF(device_type IN ('tablet', 'phone')) AS mobile_views
FROM viewership;
```

### קשיים וטעויות בזיהוי הדפוס

**החשיבה הראשונית:** ניסיתי COUNT(device_type) עם GROUP BY user_id, ואז ללא GROUP BY. הראשונה החזירה ספירה לכל משתמש והשנייה ספירה כוללת ללא הפרדה. בעקבות הניסוי זיהיתי צורך באגרגציה מותנית, אך כיניתי אותה בתחילה סכימה מותנית.

**מה היה צריך לזהות:** שני מדדי ספירה באותה רמת פירוט, עם תנאי נפרד לכל מדד. המילה sum בניסוח העסקי אינה מחייבת SUM על עמודה מספרית.

**דיוק במימוש:** נדרש עזר תחבירי. בניסיון הראשון מיקמתי OR אחרי THEN ופתחתי CASE נוסף ללא צורך. OR כשלעצמו תקין אם הוא בתוך התנאי. לאחר המעבר ל-IN התחביר היה נכון, אך בחרתי תחילה laptop ואחר כך mobile במקום phone.

**כלל אצבע:** כאשר אותה עמודה נבדקת מול כמה ערכים אפשריים, עדיף IN על שרשרת OR מטעמי קריאות. יש לוודא את ערכי המקור מול הסכמה והדוגמה.

**הלקח:** לזהות את רמת הפירוט ואת אוכלוסיית השורות של כל מדד לפני בחירת פונקציית האגרגציה. להבחין בין ספירת רשומות לסכימת ערכים ובין שם קטגוריה עסקית לערכי המקור.

---

<a id="rw12"></a>

### RW-012 — יתרת חשבון (סכימה מותנית בקבוצה)
**עקרון הזיהוי:** סוג הרשומה קובע את סימן הערך לפני הסכימה; לכל חשבון תוצאה אחת.
**שאלת הזיהוי:** האם התנאי קובע אילו רשומות נספרות, או כיצד ערכן משתתף בחישוב?
**שאלת המקור:** Given a table containing information about bank deposits and withdrawals made using Paypal, write a query to retrieve the final account balance for each account, taking into account all the transactions recorded in the table with the assumption that there are no missing transactions.
**חישוב ותנאים:** Deposit חיובי, Withdrawal שלילי; GROUP BY account_id; אין סינון שורות.
**תבנית:** SUM(CASE WHEN condition THEN amount ELSE -amount END).
```sql
SELECT account_id, SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END) AS final_balance
FROM transactions
GROUP BY account_id;
```
בהנחה שקיימים רק שני סוגי עסקאות. הקושי: זיהוי התנאי, שינוי סימן וקיבוץ; התבנית סופקה. G-003.

<a id="rw13"></a>

### RW-013 — ספירה מותנית לפי תבנית טקסט
**מקור:** DataLemur QuickBooks vs TurboTax, נוסח עברי שסופק על ידי המשתמש; המקור המלא לא אומת (שאלת פרימיום).
**דרישה:** מספר הגשות מס לכל מותג, בשורה אחת. אין GROUP BY.
**זיהוי:** אותו דפוס כמו RW-005, אך התנאי הוא LIKE ולא שוויון.
```sql
SELECT COUNT(CASE WHEN product LIKE '%TurboTax%' THEN 1 END) AS turbotax_total,
       COUNT(CASE WHEN product LIKE '%QuickBooks%' THEN 1 END) AS quickbooks_total
FROM filed_taxes;
```
המשתמש כתב את הביטוי הראשון והתחיל את השני לאחר קישור לדפוס הקודם; הפתרון המלא סופק. נתוני הדוגמה הורחבו באופן סינתטי ל-9 שורות; 7 ו-2 הן תוצאות צפויות בלבד, לא הרצה בפועל.


## אגרגציה על אגרגציה — זיהוי כפילויות וספירת ישויות (1.6)

**עקרון הזיהוי:** הגדרת התנאי מחייבת חישוב ברמת פירוט אחת, ואילו התוצאה המבוקשת מחייבת אגרגציה נוספת ברמת פירוט אחרת.

**שאלת הזיהוי:** האם רמת הפירוט של החישוב שבניתי זהה לרמת הפירוט של התוצאה המבוקשת?

<a id="rw8"></a>

### דוגמה מתוך DataLemur — Duplicate Job Listings (שאלה 8)

> Assume you're given a table containing job postings from various companies on the LinkedIn platform. Write a query to retrieve the count of companies that have posted duplicate job listings.
>
> Definition:
> - Duplicate job listings are defined as two job listings within the same company that share identical titles and descriptions.

לפי נוסח השאלה, זו גם שאלה 8 בפרק SQL בספר Ace the Data Science Interview; לא אומת מול הספר.

### ניתוח החישובים והתנאים

| רכיב בנוסח | משמעות |
|---|---|
| within the same company | company_id הוא חלק ממפתח הקיבוץ |
| identical titles and descriptions | title ו-description משלימים את מפתח הקיבוץ |
| duplicate job listings | COUNT(*) >= 2 לכל שילוב |
| count of companies | ספירת חברות ייחודיות לאחר זיהוי הכפילויות |

אין תנאי סינון שורות מפורש. HAVING מסנן קבוצות של מודעות לפי מספר הרשומות. חברה יכולה להופיע בכמה קבוצות כפולות ולכן נדרש DISTINCT בספירה הסופית.

### תבנית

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

### פתרון השאלה

```sql
WITH duplicate_groups AS (
    SELECT company_id
    FROM job_listings
    GROUP BY company_id, title, description
    HAVING COUNT(*) >= 2
)
SELECT COUNT(DISTINCT company_id) AS duplicate_companies
FROM duplicate_groups;
```

אפשר גם להשתמש בתת-שאילתה ב-FROM במקום CTE. הפתרון מניח שכל רשומה מייצגת מודעה; COUNT(DISTINCT company_id) אינו סופר NULL.

### קשיים וטעויות בזיהוי הדפוס

1. **זיהוי החישוב המקדים:** לא עלה מיד כיוון לפתרון. לאחר רמז על קיבוץ לפי שלוש עמודות זוהתה הספירה. הקושי היה גם בהבנת השילוב כמפתח קיבוץ. התנאי הראשוני COUNT < 2 נבע לפי הסבר המשתמש מהבנה שהכוונה לסנן החוצה כפילויות.
2. **זיהוי הצורך בשלב נוסף:** לאחר בניית קבוצות הכפילויות, המשתמש ניסה לשנות את COUNT(job_id), COUNT(DISTINCT job_id) ו-COUNT(DISTINCT company_id) בתוך אותו קיבוץ במקום לשנות את רמת הפירוט.
3. **חלוקת החישובים בין השלבים:** בניסיון CTE הראשון הספירה הייחודית של חברות בוצעה בפנים והשאילתה החיצונית רק הציגה אותה. לאחר משוב הועברה הספירה לשאילתה החיצונית והתקבל פתרון נכון לוגית. תחביר WITH עצמו נכתב נכון.

**הלקח:** להגדיר תחילה מה כל שלב מחזיר, באיזו רמת פירוט, ואילו עמודות השלב הבא צריך לקבל. כאן השלב הראשון מחזיר חברות מתוך קבוצות כפולות, והשלב השני סופר חברות ייחודיות. אין צורך להחזיר את COUNT הפנימי או את עמודות הקיבוץ האחרות אם אינן נדרשות בהמשך.

זהו קושי חוזר לאחר RW-001, ולכן G-001 בעדיפות גבוהה. אין אישור להרצה באתר.

ראו [צ'יט שיט — חישובים בשלבים](SQL-CHEATSHEET.md#cte).
## אגרגציה על אגרגציה עם קיבוץ נוסף (1.7)

**עקרון הזיהוי:** תלות בין חישובים — החישוב השני מתבצע על תוצאות החישוב הראשון.

**שאלת הזיהוי:** האם אני יכול לבצע את החישוב הסופי ישירות על נתוני המקור, או שאני חייב לחשב קודם מדד ברמת פירוט אחרת?

<a id="rw1"></a>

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

<a id="rw16"></a>

### RW-016 — היסטוגרמה שכוללת אפס · 1.7 ו־7.1

[DataLemur](https://datalemur.com/questions/sql-ibm-db2-product-analytics) · תקציר באנגלית

> For Q3 2023, group employees by how many unique queries they ran. Include employees who ran none.

**החישובים** · קודם שורה לעובד ובה מספר השאילתות. אחר כך שורה לכל מספר שאילתות ובה מספר העובדים. כמו בשאלה 1, תוצאת הספירה הראשונה הופכת למפתח הקיבוץ השני. הכינוי של טבלת העובדים פנימי בלבד.

**התנאי** · הרבעון קובע אילו שאילתות נספרות. עובד שפעל רק ביוני חייב להיכלל בדלי אפס. סינון תאריך אחרי החיבור מעלים אותו. בשאלה 3 מחזירים רק ישויות ללא פעילות, וכאן מחזירים את כולן.

[תבנית SQL](SQL-CHEATSHEET.md#sql16)

<a id="rw11"></a>

## השוואה לרשומה קשורה — SELF JOIN (RW-011)
**עקרון הזיהוי:** שני ערכים להשוואה נמצאים ברשומות שונות של אותה טבלה, עם מפתח קשר.
**שאלת הזיהוי:** האם עמודת הקשר מצביעה על רשומה אחרת באותה טבלה?
**שאלת המקור:** Companies often perform salary analyses to ensure fair compensation practices. One useful analysis is to check if there are any employees earning more than their direct managers. As a HR Analyst, you're asked to identify all employees who earn more than their direct managers. The result should include the employee's ID and name.
**חישוב ותנאים:** אין אגרגציה; השוואת שכר עובד למנהל הישיר. מפתח עובד manager_id מצביע ל-employee_id של מנהל.
```sql
SELECT worker.employee_id, worker.name
FROM employee AS worker
JOIN employee AS manager ON worker.manager_id = manager.employee_id
WHERE manager.salary < worker.salary;
```
**קושי:** זיהוי SELF JOIN עצמאי; תחילה חיבור employee_id לעצמו ובלבול בתפקידי הכינויים. כינויים משמעותיים סייעו. G-005. אין צורך ב-CTE רקורסיבי למנהל ישיר.

## בדיקת אי־קיום של רשומות תואמות

**עקרון הזיהוי:** כאשר התנאי העסקי הוא היעדר מוחלט של רשומות תואמות, ניתן לבדוק אי־קיום במקום לחשב מדד ולבדוק אם הוא אפס.

**שאלת הזיהוי:** האם נדרש לחשב כמה רשומות קיימות, או שמספיק לבדוק שלא קיימת אפילו רשומה תואמת אחת?

<a id="rw3"></a>

### דוגמה מתוך DataLemur — Facebook Pages With No Likes

הניסוח כפי שסופק בתרגול:

> Assume you're given two tables containing data about Facebook Pages and their respective likes (as in "Like a Facebook Page").
>
> Write a query to return the IDs of the Facebook pages that have zero likes. The output should be sorted in ascending order based on the page IDs.

### ניתוח הרמזים, החישובים והתנאים

| הרמז | משמעות |
|---|---|
| two tables | אוכלוסיית העמודים וטבלת הלייקים |
| IDs of the Facebook pages | תוצאה ברמת עמוד, מזהה בלבד |
| zero likes | אין רשומה תואמת בטבלת הלייקים |
| sorted in ascending order | ORDER BY page_id ASC |

אין צורך בספירה או באגרגציה. התנאי הוא אי־קיום התאמה בין הטבלאות לפי page_id. יש לשמור את אוכלוסיית העמודים גם כאשר אין להם לייקים.

### תבנית הפתרון

```sql
SELECT a.entity_id
FROM entities a
LEFT JOIN related_records b
    ON a.entity_id = b.entity_id
WHERE b.entity_id IS NULL;
```

### פתרון השאלה

```sql
SELECT p.page_id
FROM pages p
LEFT JOIN page_likes pl
    ON p.page_id = pl.page_id
WHERE pl.page_id IS NULL
ORDER BY p.page_id ASC;
```

### חלופות מימוש

**NOT EXISTS — בדיקה ישירה של אי־קיום:**

```sql
SELECT p.page_id
FROM pages p
WHERE NOT EXISTS (
    SELECT 1
    FROM page_likes pl
    WHERE pl.page_id = p.page_id
)
ORDER BY p.page_id;
```

**NOT IN — אי־השתייכות לקבוצת מזהים:**

```sql
SELECT page_id
FROM pages
WHERE page_id NOT IN (
    SELECT page_id
    FROM page_likes
    WHERE page_id IS NOT NULL
)
ORDER BY page_id;
```

סינון NULL בשאילתת המשנה מונע את בעיית הלוגיקה התלת־ערכית של NOT IN. החלופה מניחה שמזהי העמודים בטבלת pages אינם NULL.

**EXCEPT DISTINCT — הפרש קבוצות (תחביר BigQuery):**

```sql
SELECT page_id FROM pages
EXCEPT DISTINCT
SELECT page_id FROM page_likes
ORDER BY page_id;
```

ב-PostgreSQL ניתן לכתוב EXCEPT בלבד. הפרש הקבוצות מסיר כפילויות; שקילות מלאה בין החלופות מניחה שמזהי העמודים בטבלת pages ייחודיים ואינם NULL.

### כלל אצבע — בחירת עמודה לבדיקת NULL ב-Anti Join

בחיבור שוויון רגיל, עדיף לבדוק IS NULL על עמודת החיבור מהטבלה הימנית, ולא על עמודה אחרת שעשויה להיות NULL גם ברשומה קיימת.

| p.page_id | pl.page_id | pl.liked_date |
|---|---|---|
| 101 | 101 | 2022-05-01 |
| 102 | 102 | NULL |
| 103 | NULL | NULL |

בדיקת liked_date IS NULL תחזיר גם את 102 וגם את 103. בדיקת pl.page_id IS NULL תחזיר רק את 103. אם מובטח ש-liked_date אינו NULL ברשומות המקור, שתי הבדיקות תקינות. זו דוגמה להמחשה ולא נתוני השאלה המקוריים.

### קשיים וטעויות בזיהוי הדפוס

**החשיבה הראשונית:** זיהיתי באופן עצמאי את דפוס ה-LEFT JOIN עם IS NULL. לאחר מכן העליתי בעצמי גם את חלופת NOT EXISTS.

**זיהוי הדפוס:** נכון. לא נדרש סיוע בבחירת הדפוס הראשוני.

**דיוק במימוש:** בניסיון הראשון נכתב SELECT * ונבדק liked_date IS NULL. לאחר משוב הוחזר רק p.page_id ונבדקה עמודת החיבור הימנית. דרישת המיון נשמטה גם בניסיון המתוקן. בדיקת התאריך אינה בהכרח שגויה אם הוא מובטח כלא ריק; בדיקת עמודת החיבור בטוחה יותר.

**הלקח:** להבחין בין אפס רשומות לבין מדד מחושב שערכו אפס. לאחר בחירת הדפוס, לבדוק את עמודות הפלט, תנאי ההתאמה ודרישות המיון.

---

 

<a id="rw14"></a>

## חישובים יחסיים — CTR (RW-014; 5.1, 5.2)
**עקרון הזיהוי:** מונה ומכנה הם שני מדדים מותנים באותה רמת פירוט.
**שאלת הזיהוי:** האם שני המדדים ניתנים לחישוב באותו GROUP BY? אם כן, אין צורך בחישוב מקדים.
**שאלת המקור:** Assume you have an events table on Facebook app analytics. Write a query to calculate the click-through rate (CTR) for the app in 2022 and round the results to 2 decimal places.
**הגדרה:** 100.0 * Number of clicks / Number of impressions.
**תנאים:** שנה 2022 ב-WHERE; click ו-impression בתוך COUNT; קיבוץ לפי app_id; עיגול היחס הסופי.
```sql
SELECT app_id,
       ROUND(100.0 * COUNT(CASE WHEN event_type = 'click' THEN 1 END)
       / NULLIF(COUNT(CASE WHEN event_type = 'impression' THEN 1 END), 0), 2) AS ctr
FROM events
WHERE EXTRACT(YEAR FROM timestamp) = 2022
GROUP BY app_id;
```
שם עמודת התאריך הונח ולא אומת. NULLIF הוא שיפור הגנתי שלא נדרש במפורש. המשתמש זיהה וכתב מונה, מכנה וקיבוץ; החסיר שנה, ROUND ו-100.0. הפתרון המלא סופק. 

<a id="rw18"></a>

## RW-018 — ממוצע מטבלת שכיחויות · 5.6

[DataLemur](https://datalemur.com/questions/alibaba-compressed-mean) · תקציר באנגלית

> What is the mean number of items per order, rounded to one decimal place, given the frequency of each order size?

**הרמז** · יחידת הממוצע היא הזמנה. שורה עם 2 פריטים ו־1,000 הזמנות תורמת 2,000 פריטים למונה ו־1,000 הזמנות למכנה. ממוצע פשוט היה נותן לכל גודל הזמנה אותו משקל. העיגול חל בסוף. זו מלכודת אפשרית, לא טעות שנצפתה בניסיון עצמאי.

[תבנית SQL](SQL-CHEATSHEET.md#sql18)

## בחירת Top N לפי מדד מחושב

**עקרון הזיהוי:** כאשר נדרש מספר מוגדר של תוצאות מובילות מכלל האוכלוסייה, ניתן למיין לפי המדד ולהגביל את מספר השורות.

**שאלת הזיהוי:** האם נדרשות N תוצאות מכלל האוכלוסייה, או דירוג בתוך קבוצות או טיפול בשוויון?

<a id="rw7"></a>

### דוגמה מתוך DataLemur — Power Users (שאלה 7)

> Write a query to identify the top 2 Power Users who sent the highest number of messages on Microsoft Teams in August 2022. Display the IDs of these 2 users along with the total number of messages they sent. Output the results in descending order based on the count of the messages.

### ניתוח החישובים והתנאים

- total number of messages: COUNT(message_id).
- IDs of these 2 users: GROUP BY sender_id, רמת פירוט משתמש.
- August 2022: סינון שורות לפי חודש ושנה לפני האגרגציה.
- highest / descending / top 2: ORDER BY COUNT(message_id) DESC LIMIT 2.

### תבנית

```sql
SELECT entity_id, COUNT(*) AS metric
FROM source_table
GROUP BY entity_id
ORDER BY metric DESC
LIMIT 2;
```

### פתרון השאלה

```sql
SELECT sender_id, COUNT(message_id) AS message_count
FROM messages
WHERE EXTRACT(YEAR FROM sent_date) = 2022
  AND EXTRACT(MONTH FROM sent_date) = 8
GROUP BY sender_id
ORDER BY message_count DESC
LIMIT 2;
```

### קשיים וטעויות בזיהוי הדפוס

זוהה עצמאית שאין צורך ב-RANK. הקיבוץ, הספירה, המיון וה-LIMIT נכתבו נכון בניסיון הראשון. סינון התקופה נשמט, לאחר משוב נוסף סונן החודש בלבד, ולבסוף נוספה השנה בעזרת דוגמת תחביר. הפתרון נבדק לוגית בלבד. כינוי המדד נוסף בתיעוד.

**הלקח:** LIMIT מספיק לבחירת N שורות בכלל האוכלוסייה. אם נדרש טיפול בתיקו לפי דירוג, או Top N בכל קבוצה, יש לשקול פונקציית חלון. אם נדרש סדר חד-משמעי בתיקו, יש להוסיף שובר שוויון לפי הדרישה.

ראו [Top N](SQL-CHEATSHEET.md#top-n) ו-[תאריכים](SQL-CHEATSHEET.md#dates).

---


<a id="rw9"></a>

### דוגמה נוספת — Cities With Completed Trades (שאלה 9)

> Assume you're given the tables containing completed trade orders and user details in a Robinhood trading system.
>
> Write a query to retrieve the top three cities that have the highest number of completed trade orders listed in descending order. Output the city name and the corresponding number of completed trade orders.

**החידוש ביחס לשאלה 7:** עמודת הקיבוץ מגיעה מטבלת המשתמשים והמדד מטבלת העסקאות. אין תלות בין שני חישובים; JOIN אינו מחייב CTE.

```sql
SELECT u.city, COUNT(t.order_id) AS total_orders
FROM users u
JOIN trades t ON u.user_id = t.user_id
WHERE t.status = 'Completed'
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;
```

הפתרון נכתב עצמאית לאחר שאלת הבהרה כללית, ונבדק לוגית בהנחה ש-user_id ייחודי ב-users. המשתמש חשב תחילה שאולי נדרשים שני שלבים אך פתר ללא CTE. לפי נוסח המקור זו שאלה 2 בספר; לא אומת מול הספר.

