# חוברת תרגול SQL · זיהוי דפוסים מתוך שאלות עסקיות

[צ׳יט שיט לפי תרחיש](SQL-CHEATSHEET.md) · [יומן הניסיונות](PRACTICE-LOG.md) · [פערים לחזרה](GAPS.md)

בחר נושא ונסה לענות לפני פתיחת הפתרון. מה מייצגת שורה בתוצאה? מה תפקיד כל תנאי? האם חישוב אחד תלוי בתוצאה של אחר?

<a id="מפתח-לפי-משפחות-המאגר"></a>

## מפתח לפי נושא

| שאלת זיהוי | סדר החזרה המומלץ |
|---|---|
| [על מי חל התנאי?](#topic-filter) | [Unfinished Parts](#rw4) · [Data Science Skills](#rw2) |
| [איזו רשומה צריכה להתאים?](#topic-joins) | [Well Paid Employees](#rw11) · [Second Day Confirmation](#rw15) · [Page With No Likes](#rw3) |
| [מה מחשבים לכל קבוצה?](#topic-metrics) | [Average Review Ratings](#rw10) · [Cards Issued Difference](#rw17) · [Average Post Hiatus (Part 1)](#rw6) |
| [איך כל שורה משתתפת במדד?](#topic-conditional) | [Laptop vs. Mobile Viewership](#rw5) · [QuickBooks vs TurboTax](#rw13) · [Final Account Balance](#rw12) · [App Click-through Rate (CTR)](#rw14) · [Compressed Mean](#rw18) |
| [מי מוביל בכלל התוצאה?](#topic-top) | [Teams Power Users](#rw7) · [Cities With Completed Trades](#rw9) |
| [מתי תוצאה אחת הופכת לקלט של חישוב נוסף?](#topic-stages) | [Histogram of Tweets](#rw1) · [Duplicate Job Listings](#rw8) · [IBM db2 Product Analytics](#rw16) |

המספר RW מחבר ליומן. כל תרגיל מופיע פעם אחת. השאלות באנגלית מבוססות על הנוסח מהתרגול. הפתרונות הם גרסאות עיון ב־PostgreSQL, עם שמות ותיקונים לפי הצורך. מידת העזרה מתייחסת לניסיון שלך.

<a id="topic-filter"></a>

## על מי חל התנאי?

בתרגילי הציוצים והכישורים התחלת מהתנאי. זה שלד שימושי. אחרי הסינון בדוק אם שורה בודדת מספיקה כדי להחליט מי נכנס לפלט.

<a id="rw4"></a>

### שורה עם ערך חסר · Unfinished Parts

[DataLemur](https://datalemur.com/questions/tesla-unfinished-parts) · RW-004 · רמז

> Tesla is investigating production bottlenecks and they need your help to extract the relevant data. Write a query to determine which parts have begun the assembly process but are not yet finished.
> 
> Assumptions:
> - parts_assembly table contains all parts currently in production, each at varying stages of the assembly process.
> - An unfinished part is one that lacks a finish_date.

**מה בניסוח מכוון לפתרון?** ההנחה שכל החלקים כבר בייצור משאירה בדיקה אחת לכל שלב. תאריך סיום חסר מסמן שלב פתוח.

**בתרגול שלך** · כתבת מיד את תנאי החוסר הנכון. בפלט הסופי החזרת גם את שלב ההרכבה, כפי שמופיע בפתרון שסיפקת.

**דגש לחזרה** · אם לאותו חלק יש שני שלבים פתוחים, DISTINCT על שם החלק יסתיר אחד מהם.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT part, assembly_step
FROM parts_assembly
WHERE finish_date IS NULL;
```

</details>

**בצ׳יט שיט** · [ערך חסר, רשימה או תבנית טקסט](SQL-CHEATSHEET.md#conditions) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw2"></a>

### כל הדרישות מתקיימות אצל אותו מועמד · Data Science Skills

[DataLemur](https://datalemur.com/questions/matching-skills) · RW-002 · פתרון מודרך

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

**מה בניסוח מכוון לפתרון?** המילה `all` חלה על המועמד. בכל שורה יש כישור יחיד. מסננים לכישורים הרלוונטיים ואז בודקים כמה מהם יש לכל מועמד.

**בתרגול שלך** · התחלת ב־AND ועברת ל־IN. אחרי הכוונה הוספת GROUP BY ו־HAVING COUNT(*) >= 3. הספירה נכונה בהנחת היעדר כפילויות. בפלט נדרש רק מזהה ממוין.

**דגש לחזרה** · מועמד 345 עובר את סינון השורות פעמיים ועדיין נפסל כקבוצה. בלי הבטחת ייחודיות סופרים COUNT(DISTINCT skill).

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(*) = 3
ORDER BY candidate_id;
```

</details>

**בצ׳יט שיט** · [ערך חסר, רשימה או תבנית טקסט](SQL-CHEATSHEET.md#conditions) · [מתי מסננים קבוצה שלמה?](SQL-CHEATSHEET.md#having) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="topic-joins"></a>

## איזו רשומה צריכה להתאים?

התחל מהמשמעות של זוג השורות. פעם אחת מחפשים זוג להשוואה, פעם אחרת בוחנים את התאריכים שלו, ולבסוף מחפשים ישויות שאין להן זוג.

<a id="rw11"></a>

### שתי רשומות מאותה טבלה · Well Paid Employees

[DataLemur](https://datalemur.com/questions/sql-well-paid-employees) · RW-011 · רמז

> Companies often perform salary analyses to ensure fair compensation practices. One useful analysis is to check if there are any employees earning more than their direct managers. As a HR Analyst, you're asked to identify all employees who earn more than their direct managers. The result should include the employee's ID and name.

**מה בניסוח מכוון לפתרון?** המנהל הישיר הוא העובד שהמזהה שלו רשום בשדה manager_id של העובד הנבדק. רק לאחר יצירת הזוג משווים משכורות.

**בתרגול שלך** · זיהית בעצמך את האפשרות של SELF JOIN. בתחילה חיברת מזהה עובד לעצמו. אחרי הבהרת הכיוון בחרת בכינויים worker ו־manager והשלמת את ההשוואה והפלט.

**דגש לחזרה** · אצל אמה מספר המנהל הוא 6. לכן מחפשים את עובד 6 בצד המנהל. עובד בלי מנהל ייכלל בדוח היררכיה עם LEFT JOIN, אך אין לו שכר מנהל להשוואה כאן.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT worker.employee_id, worker.name
FROM employee AS worker
JOIN employee AS manager ON worker.manager_id = manager.employee_id
WHERE manager.salary < worker.salary;
```

</details>

**בצ׳יט שיט** · [עובד והמנהל הישיר שלו](SQL-CHEATSHEET.md#self) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw15"></a>

### הפרש ימים כתנאי · Second Day Confirmation

[DataLemur](https://datalemur.com/questions/second-day-confirmation) · RW-015 · רמז

> Assume you're given tables with information about TikTok user sign-ups and confirmations through email and text. New users on TikTok sign up using their email addresses, and upon sign-up, each user receives a text message confirmation to activate their account. Write a query to display the user IDs of those who did not confirm their sign-up on the first day, but confirmed on the second day.

**מה בניסוח מכוון לפתרון?** מחברים לפי email_id כדי להצמיד את האישור להרשמה הנכונה. נדרשים גם סטטוס אישור וגם היום הקלנדרי הבא.

**בתרגול שלך** · את החיבור ואת תנאי האישור כתבת בעצמך. ביקשת את תחביר הפרש הימים. IN עם ערך יחיד תקין ושקול כאן ל־=.

**דגש לחזרה** · הרשמה ב־23:55 ואישור ב־00:05 למחרת נמצאים בימים עוקבים. הפתרון שנכתב מניח אישור מוצלח אחד להרשמה. אם ייתכנו אישורים חוזרים, צריך לשלול גם אישור ביום הראשון.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT user_id FROM emails e
JOIN texts t ON e.email_id = t.email_id
WHERE CAST(action_date AS DATE) - CAST(signup_date AS DATE) = 1
  AND signup_action IN ('Confirmed');
```

אם מותר לאשר יותר מפעם אחת, הוסף DISTINCT ל־SELECT החיצוני ואת התנאי הבא ל־WHERE לפני סיום השאילתה.

```sql
AND NOT EXISTS (
    SELECT 1
    FROM texts AS first_day
    WHERE first_day.email_id = e.email_id
      AND first_day.signup_action = 'Confirmed'
      AND CAST(first_day.action_date AS DATE) = CAST(e.signup_date AS DATE)
)
```

</details>

**בצ׳יט שיט** · [ערך חסר, רשימה או תבנית טקסט](SQL-CHEATSHEET.md#conditions) · [הפרש בין תאריכים והיום הבא](SQL-CHEATSHEET.md#days) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw3"></a>

### אין רשומה תואמת · Page With No Likes

[DataLemur](https://datalemur.com/questions/sql-page-with-no-likes) · RW-003 · רמז

> Assume you're given two tables containing data about Facebook Pages and their respective likes (as in "Like a Facebook Page").
> 
> Write a query to return the IDs of the Facebook pages that have zero likes. The output should be sorted in ascending order based on the page IDs.

דוגמת בדיקה עם תאריך חסר. רק עמוד 103 נותר ללא התאמה.

| p.page_id | pl.page_id | pl.liked_date |
|---|---|---|
| 101 | 101 | 2022-05-01 |
| 102 | 102 | NULL |
| 103 | NULL | NULL |

**מה בניסוח מכוון לפתרון?** עמוד ללא לייקים קיים בטבלת העמודים. מחברים את כל העמודים ומשאירים רק את אלה שלא נמצא להם לייק.

**בתרגול שלך** · בחרת LEFT JOIN בעצמך. התחלת ב־liked_date IS NULL ועברת לבדיקת המפתח. תיקנת גם את עמודות הפלט. המיון נוסף בפתרון הייחוס. העלית בעצמך גם את האפשרות לבדוק קיום.

**דגש לחזרה** · היעדר התאמה גורר תאריך חסר. הכיוון ההפוך אינו מובטח. לייק עם תאריך חסר עדיין שייך לעמוד. ראה בצ׳יט שיט גם NOT EXISTS, NOT IN ו־EXCEPT.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT p.page_id
FROM pages p
LEFT JOIN page_likes pl
    ON p.page_id = pl.page_id
WHERE pl.page_id IS NULL
ORDER BY p.page_id ASC;
```

</details>

**בצ׳יט שיט** · [רק ישויות ללא התאמה](SQL-CHEATSHEET.md#absence) · [כל הישויות, גם כשמספר האירועים אפס](SQL-CHEATSHEET.md#sql16) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="topic-metrics"></a>

## מה מחשבים לכל קבוצה?

נסח מה מייצגת שורת פלט. חודש יכול להיות מפתח קיבוץ, תכונה של נתון שכבר סוכם, או גבול לסינון. שני מדדים שמחושבים מאותן שורות יכולים להופיע באותו SELECT.

<a id="rw10"></a>

### חודש ומוצר כמפתח משותף · Average Review Ratings

[DataLemur](https://datalemur.com/questions/sql-avg-review-ratings) · RW-010 · רמז

> Given the reviews table, write a query to retrieve the average star rating for each product, grouped by month. The output should display the month as a numerical value, product ID, and average star rating rounded to two decimal places. Sort the output first by month and then by product ID.

**מה בניסוח מכוון לפתרון?** לכל צירוף של חודש ומוצר יש ממוצע אחד. החודש הוא ערך שמציגים ומקבצים לפיו. אין דרישה לבחור חודש מסוים.

**בתרגול שלך** · קיבלת true ו־false כשכתבת השוואה. לאחר הבהרת התחביר חילצת חודש, קיבצת לפי שתי העמודות והשלמת את המיון.

**דגש לחזרה** · שני מוצרים באותו חודש צריכים שתי שורות. קיבוץ לפי מספר חודש בלבד בממד הזמן מאחד שנים. בשאלה הזאת מבקשים מספר חודש.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT EXTRACT(MONTH FROM submit_date) AS mth,
       product_id,
       ROUND(AVG(stars), 2) AS avg_stars
FROM reviews
GROUP BY 1, 2
ORDER BY 1, 2;
```

</details>

**בצ׳יט שיט** · [חודש כעמודת פלט וקיבוץ](SQL-CHEATSHEET.md#month) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw17"></a>

### טווח בין שני קצוות · Cards Issued Difference

[DataLemur](https://datalemur.com/questions/cards-issued-difference) · RW-017 · רמז

> Your team at JPMorgan Chase is preparing to launch a new credit card, and to gain some insights, you're analyzing how many credit cards were issued each month.
> 
> Write a query that outputs the name of each credit card and the difference in the number of issued cards between the month with the highest issuance cards and the lowest issuance. Arrange the results based on the largest disparity.

**מה בניסוח מכוון לפתרון?** הטבלה כבר מכילה כמות חודשית לכל כרטיס. highest ו־lowest מצביעים על שני ערכי קיצון. מחשבים את ההפרש וממיינים מהגדול לקטן.

**בתרגול שלך** · הצעת CASE ואז SUM פחות SUM. אחרי שקיבלת את MAX ו־MIN כתבת בעצמך את החיסור, הקיבוץ והמיון.

**דגש לחזרה** · עבור 20, 90 ו־50 התוצאה היא 70 גם אם 90 היה בחודש האמצעי. אם כל שורה הייתה הנפקה אחת, היה צריך לספור קודם לכל כרטיס וחודש.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT card_name, MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;
```

</details>

**בצ׳יט שיט** · [טווח בין קצוות באותה קבוצה](SQL-CHEATSHEET.md#sql17) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw6"></a>

### הפרש ימים כמדד · Average Post Hiatus (Part 1)

[DataLemur](https://datalemur.com/questions/sql-average-post-hiatus-1) · RW-006 · רמז

> Given a table of Facebook posts, for each user who posted at least twice in 2021, write a query to find the number of days between each user’s first post of the year and last post of the year in the year 2021. Output the user and number of the days between each user's first and last post.

**מה בניסוח מכוון לפתרון?** השנה מגבילה את הפוסטים. לפחות פעמיים מגביל את המשתמשים. רק אז מציגים לכל משתמש את המרחק בין תאריכי הקצה.

**בתרגול שלך** · בנית שלד עם קיבוץ וסף ספירה לפני חישוב התאריכים. תיקנת את השנה מ־2022 ל־2021. נעזרת בבחירת פונקציות הקצה ובהמרה מ־TIMESTAMP לתאריך ב־PostgreSQL.

**דגש לחזרה** · שני פוסטים באותו יום מזכים את המשתמש בתוצאה 0. ב[שאלת TikTok](#rw15) הפרש הימים קובע אילו שורות נשארות. כאן הוא עמודת פלט.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT user_id,
       CAST(MAX(post_date) AS DATE) - CAST(MIN(post_date) AS DATE) AS days_between
FROM posts
WHERE EXTRACT(YEAR FROM post_date) = 2021
GROUP BY user_id
HAVING COUNT(post_id) >= 2;
```

</details>

**בצ׳יט שיט** · [מתי מסננים קבוצה שלמה?](SQL-CHEATSHEET.md#having) · [שנה, חודש ורבעון בסינון](SQL-CHEATSHEET.md#dates) · [הפרש בין תאריכים והיום הבא](SQL-CHEATSHEET.md#days) · [טווח בין קצוות באותה קבוצה](SQL-CHEATSHEET.md#sql17) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="topic-conditional"></a>

## איך כל שורה משתתפת במדד?

בהתחלה כל צפייה שווה אחת. בהמשך שם המוצר קובע לאיזו עמודה מצרפים אותה, סוג תנועה קובע את הסימן, ולבסוף משתמשים בשני סכומים או בשתי ספירות לחישוב יחס.

<a id="rw5"></a>

### שתי ספירות זו לצד זו · Laptop vs. Mobile Viewership

[DataLemur](https://datalemur.com/questions/laptop-mobile-viewership) · RW-005 · פתרון מודרך

> Assume you're given the table on user viewership categorised by device type where the three types are laptop, tablet, and phone.
> 
> Write a query that calculates the total viewership for laptops and mobile devices where mobile is defined as the sum of tablet and phone viewership. Output the total viewership for laptops as laptop_reviews and the total viewership for mobile devices as mobile_views.

**מה בניסוח מכוון לפתרון?** הפלט הוא שורה אחת ובה שתי ספירות. Mobile הוא שם עסקי לשני ערכים אפשריים של סוג המכשיר.

**בתרגול שלך** · בדקת ספירה לפי משתמש וספירה כללית. זיהית שהן לא מחזירות את המבנה המבוקש וביקשת תחביר. ניסית OR בתוך CASE ובהמשך כללת laptop ואז mobile בתנאי הניידים. הפתרון המלא הוצג.

**דגש לחזרה** · OR תקין בין השוואות שלמות לפני THEN. כאן IN מקצר את הביטוי. הנתונים מכילים phone ו־tablet. שם העמודה laptop_views נלקח מדוגמת הפלט.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT
    COUNT(CASE WHEN device_type = 'laptop' THEN 1 END) AS laptop_views,
    COUNT(CASE WHEN device_type IN ('tablet', 'phone') THEN 1 END) AS mobile_views
FROM viewership;
```

</details>

**בצ׳יט שיט** · [ערך חסר, רשימה או תבנית טקסט](SQL-CHEATSHEET.md#conditions) · [ספירה, סכום וממוצע בתנאי](SQL-CHEATSHEET.md#conditional) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw13"></a>

### ספירה לפי חלק משם מוצר · QuickBooks vs TurboTax

[DataLemur](https://datalemur.com/questions/quickbooks-vs-turbotax) · RW-013 · רמז ופתרון מלא · תרגום לאנגלית של השחזור שסיפקת, ללא אימות הנוסח המקורי

> Count the tax filings made with TurboTax products and with QuickBooks products. Return the two totals side by side.

**מה בניסוח מכוון לפתרון?** כל הגשה תורמת לספירת המותג ששמו מופיע במוצר. גרסאות שונות של אותו מותג נספרות יחד.

**בתרגול שלך** · אחרי ההשוואה לשאלת המכשירים כתבת את הביטוי הראשון עם LIKE והתחלת את השני. ביקשת את הפתרון המלא.

**דגש לחזרה** · בחמש שורות הדוגמה שסיפקת יש 3 ו־2. התוצאה 7 ו־2 שייכת לדוגמה שהורחבה לתשע שורות ולא אומתה בהרצה.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT COUNT(CASE WHEN product LIKE '%TurboTax%' THEN 1 END) AS turbotax_total,
       COUNT(CASE WHEN product LIKE '%QuickBooks%' THEN 1 END) AS quickbooks_total
FROM filed_taxes;
```

</details>

**בצ׳יט שיט** · [ערך חסר, רשימה או תבנית טקסט](SQL-CHEATSHEET.md#conditions) · [ספירה, סכום וממוצע בתנאי](SQL-CHEATSHEET.md#conditional) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw12"></a>

### סכום עם סימן לכל חשבון · Final Account Balance

[DataLemur](https://datalemur.com/questions/final-account-balance) · RW-012 · פתרון מודרך

> Given a table containing information about bank deposits and withdrawals made using Paypal, write a query to retrieve the final account balance for each account, taking into account all the transactions recorded in the table with the assumption that there are no missing transactions.

**מה בניסוח מכוון לפתרון?** כל תנועה משתתפת. סוג התנועה קובע אם היא מגדילה את היתרה או מקטינה אותה. החשבון קובע את רמת הפלט.

**בתרגול שלך** · נדרשה הכוונה כדי לזהות את התנאי. הניסיון הראשון ללא GROUP BY החזיר שגיאה. הוספת קיבוץ לפי חשבון.

**דגש לחזרה** · בחשבון 101 החישוב הוא 10 + 20 − 5 = 25. ELSE שלילי בטוח רק אם כל תנועה שאינה הפקדה היא משיכה.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT account_id, SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END) AS final_balance
FROM transactions
GROUP BY account_id;
```

</details>

**בצ׳יט שיט** · [ספירה, סכום וממוצע בתנאי](SQL-CHEATSHEET.md#conditional) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw14"></a>

### שיעור משתי ספירות · App Click-through Rate (CTR)

[DataLemur](https://datalemur.com/questions/click-through-rate) · RW-014 · רמז ופתרון מלא

> Assume you have an events table on Facebook app analytics. Write a query to calculate the click-through rate (CTR) for the app in 2022 and round the results to 2 decimal places.

> Percentage of click-through rate (CTR) = 100.0 × Number of clicks / Number of impressions.

**מה בניסוח מכוון לפתרון?** לכל אפליקציה סופרים קליקים וחשיפות מאותה שנת פעילות. מחלקים את הספירות ומעגלים את האחוז הסופי.

**בתרגול שלך** · זיהית ספירה מותנית וכתבת מונה, מכנה וקיבוץ. בניסיון שלך חסרו סינון 2022, דיוק עשרוני ועיגול. ביקשת פתרון מלא.

**דגש לחזרה** · קליק אחד מתוך שלוש חשיפות צריך להחזיר 33.33. NULLIF מגן מחלוקה באפס. שם עמודת הזמן timestamp הוא הנחה לפי מבנה התרגיל.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT app_id,
       ROUND(100.0 * COUNT(CASE WHEN event_type = 'click' THEN 1 END)
       / NULLIF(COUNT(CASE WHEN event_type = 'impression' THEN 1 END), 0), 2) AS ctr
FROM events
WHERE EXTRACT(YEAR FROM timestamp) = 2022
GROUP BY app_id;
```

</details>

**בצ׳יט שיט** · [שנה, חודש ורבעון בסינון](SQL-CHEATSHEET.md#dates) · [ספירה, סכום וממוצע בתנאי](SQL-CHEATSHEET.md#conditional) · [אחוז, חלוקה באפס ועיגול](SQL-CHEATSHEET.md#ctr) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw18"></a>

### ממוצע מטבלת שכיחויות · Compressed Mean

[DataLemur](https://datalemur.com/questions/alibaba-compressed-mean) · RW-018 · חשיפה לפתרון

> You're trying to find the mean number of items per order on Alibaba, rounded to 1 decimal place using tables which includes information on the count of items in each order (item_count table) and the corresponding number of orders for each item count (order_occurrences table).

שתי העמודות בטבלה אחת, items_per_order, לפי הסכמה שצורפה.

| item_count | order_occurrences |
|---:|---:|
| 1 | 500 |
| 2 | 1000 |
| 3 | 800 |
| 4 | 1000 |

**מה בניסוח מכוון לפתרון?** המילים per order מגדירות את המכנה. כל שורה מייצגת הזמנות רבות. מכפילים את גודל ההזמנה בשכיחות שלה ורק אז סוכמים.

**בתרגול שלך** · אמרת במפורש שקראת את הפתרון מיד. ביקשת לפרק את פעולת הכפל ואת ההמרה לעשרוני. עדיין אין ניסיון עצמאי שעל פיו אפשר להעריך שליטה.

**דגש לחזרה** · בדוגמה 8,900 פריטים חלקי 3,300 הזמנות נותנים 2.7 בעיגול. AVG על ארבעת הגדלים היה נותן 2.5. זו בדיקת הבנה, לא טעות שביצעת.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT ROUND(
    SUM(item_count::DECIMAL * order_occurrences)
    / SUM(order_occurrences), 1
) AS mean
FROM items_per_order;
```

</details>

**בצ׳יט שיט** · [אחוז, חלוקה באפס ועיגול](SQL-CHEATSHEET.md#ctr) · [ממוצע משוקלל והמרת טיפוס](SQL-CHEATSHEET.md#sql18) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="topic-top"></a>

## מי מוביל בכלל התוצאה?

בשני התרגילים דורשים רשימה אחת של מובילים. בדוק מאיפה מגיע מפתח הקיבוץ ומה בדיוק נספר לפני המיון.

<a id="rw7"></a>

### שני מובילים בחודש מסוים · Teams Power Users

[DataLemur](https://datalemur.com/questions/teams-power-users) · RW-007 · רמז

> Write a query to identify the top 2 Power Users who sent the highest number of messages on Microsoft Teams in August 2022. Display the IDs of these 2 users along with the total number of messages they sent. Output the results in descending order based on the count of the messages.

**מה בניסוח מכוון לפתרון?** מבקשים שני שולחים בכלל החודש. מסננים לתקופה, סופרים לכל שולח, ממיינים ומגבילים לשניים.

**בתרגול שלך** · זיהית בעצמך ש־LIMIT מתאים. תחילה כתבת את הקיבוץ והמיון בלי תקופה, אחר כך הוספת חודש ולבסוף גם שנה בסיוע.

**דגש לחזרה** · אוגוסט לבדו כולל גם שנים אחרות. אם מבקשים שני שולחים בכל חודש, ההגבלה צריכה לחול בנפרד בכל חודש.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT sender_id, COUNT(message_id) AS message_count
FROM messages
WHERE EXTRACT(YEAR FROM sent_date) = 2022
  AND EXTRACT(MONTH FROM sent_date) = 8
GROUP BY sender_id
ORDER BY message_count DESC
LIMIT 2;
```

</details>

**בצ׳יט שיט** · [שנה, חודש ורבעון בסינון](SQL-CHEATSHEET.md#dates) · [בחירת מובילים לפי ספירה](SQL-CHEATSHEET.md#top-n) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw9"></a>

### שלוש ערים אחרי חיבור · Cities With Completed Trades

[DataLemur](https://datalemur.com/questions/completed-trades) · RW-009 · עצמאי לאחר שאלת הבהרה כללית

> Assume you're given the tables containing completed trade orders and user details in a Robinhood trading system.
> 
> Write a query to retrieve the top three cities that have the highest number of completed trade orders listed in descending order. Output the city name and the corresponding number of completed trade orders.

**מה בניסוח מכוון לפתרון?** העיר נמצאת בטבלת המשתמשים והעסקאות בטבלת המסחר. לאחר החיבור וסינון Completed אפשר לספור ישירות לפי עיר.

**בתרגול שלך** · חשדת שיידרשו שני שלבים. אחרי הבהרה כללית כתבת בעצמך פתרון עם חיבור, קיבוץ ומיון, בלי CTE.

**דגש לחזרה** · בדוק ש־user_id ייחודי ב־users כדי שעסקה לא תוכפל. כמו ב[שאלת השולחים](#rw7), הספירה עצמה היא מדד המיון.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
SELECT u.city, COUNT(t.order_id) AS total_orders
FROM users u
JOIN trades t ON u.user_id = t.user_id
WHERE t.status = 'Completed'
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;
```

</details>

**בצ׳יט שיט** · [בחירת מובילים לפי ספירה](SQL-CHEATSHEET.md#top-n) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="topic-stages"></a>

## מתי תוצאה אחת הופכת לקלט של חישוב נוסף?

נסה להשלים את המשפט ״בטבלת הביניים יש שורה לכל ___, ובתוצאה יש שורה לכל ___״. בשאלות הבאות משתנה מה שסופרים. השווה ל[פער בהנפקות](#rw17), שבו שני הקצוות מחושבים באותה קבוצה.

<a id="rw1"></a>

### סופרים משתמשים לפי מספר ציוצים · Histogram of Tweets

[DataLemur](https://datalemur.com/questions/sql-histogram-tweets) · RW-001 · רמז

> Given a table of tweets, write a query to obtain a histogram of tweets posted per user in 2022.
> 
> Output the tweet count per user as the bucket and the number of users who fall into that bucket.

**מה בניסוח מכוון לפתרון?** `tweet count per user` הוא החישוב הראשון. `as the bucket` אומר שהתוצאה שלו מגדירה קבוצות חדשות. מספר המשתמשים בכל קבוצה הוא החישוב השני. השנה רק מסננת ציוצים.

**בתרגול שלך** · התרגיל נשמע לך מוכר והעלית גם סיווג מותנה. פתרת מהראש בלי לפתוח את התרגיל הדומה. בתחילה חסר קיבוץ פנימי והכינויים הוחלפו. תיקנת תוך כדי ודיווחת שהפתרון התקבל באתר.

**דגש לחזרה** · אם שלושה משתמשים פרסמו 2, 2 ו־5 ציוצים, נקבל שני משתמשים בדלי 2 ואחד בדלי 5. שמות העמודות בפתרון הייחוס מבהירים מה נספר בכל שלב.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
WITH per_user AS (
    SELECT user_id, COUNT(tweet_id) AS tweet_count
    FROM tweets
    WHERE EXTRACT(YEAR FROM tweet_date) = 2022
    GROUP BY user_id
)
SELECT tweet_count AS tweet_bucket, COUNT(*) AS users_num
FROM per_user
GROUP BY tweet_count;
```

</details>

**בצ׳יט שיט** · [שנה, חודש ורבעון בסינון](SQL-CHEATSHEET.md#dates) · [ספירה על תוצאה מחושבת](SQL-CHEATSHEET.md#cte) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw8"></a>

### קבוצות כפולות מול חברות ייחודיות · Duplicate Job Listings

[DataLemur](https://datalemur.com/questions/duplicate-job-listings) · RW-008 · פתרון מודרך

> Assume you're given a table containing job postings from various companies on the LinkedIn platform. Write a query to retrieve the count of companies that have posted duplicate job listings.
> 
> Definition:
> - Duplicate job listings are defined as two job listings within the same company that share identical titles and descriptions.

**מה בניסוח מכוון לפתרון?** זהות מודעה נקבעת לפי חברה, כותרת ותיאור. שומרים צירופים שהופיעו לפחות פעמיים. אחר כך סופרים כמה חברות שונות מיוצגות בצירופים שנשארו.

**בתרגול שלך** · בהתחלה פירשת את התנאי כהוצאת הכפילויות. תיקנת את הסף ואת שלוש עמודות הקיבוץ, אבל ניסית לספור חברות ייחודיות בתוך הקבוצה ובהמשך רק להחזיר את הספירה. נדרשה הכוונה לחלוקה בין השלבים.

**דגש לחזרה** · חברה עם שתי משרות שונות שכל אחת פורסמה פעמיים תופיע פעמיים בטבלת הביניים ותיספר פעם אחת בפלט. לכן החוצה צריך להעביר את מזהה החברה.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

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

</details>

**בצ׳יט שיט** · [מתי מסננים קבוצה שלמה?](SQL-CHEATSHEET.md#having) · [ספירה על תוצאה מחושבת](SQL-CHEATSHEET.md#cte) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)

<a id="rw16"></a>

### היסטוגרמה עם דלי אפס · IBM db2 Product Analytics

[DataLemur](https://datalemur.com/questions/sql-ibm-db2-product-analytics) · RW-016 · פתרון מודרך

> IBM is analyzing how their employees are utilizing the Db2 database by tracking the SQL queries executed by their employees. The objective is to generate data to populate a histogram that shows the number of unique queries run by employees during the third quarter of 2023 (July to September). Additionally, it should count the number of employees who did not run any queries during this period.
> 
> Display the number of unique queries as histogram categories, along with the count of employees who executed that number of unique queries.

מפתח העובד הוא employee_id. לכל שאילתה מזהה ייחודי query_id ומועד התחלה query_starttime.

**מה בניסוח מכוון לפתרון?** כמו ב[שאלת הציוצים](#rw1), סופרים אירועים לישות ואז ישויות לכל מספר אירועים. הדרישה לכלול עובדים ללא שאילתות קובעת שמתחילים ברשימת העובדים. הרבעון מגביל את התאמת השאילתות.

**בתרגול שלך** · זיהית שתי ספירות ובחרת LEFT JOIN. התחלת בסינון שנה ב־WHERE. נדרשה עזרה במיקום התנאי, בהוספת הרבעון לצד השנה ובמעבר מהכינוי הפנימי e לקיבוץ החיצוני. השלמת את השאילתה לפני שהצגת את הפתרון הרשמי. בפתרון שלמטה נוספו שם מדד תיאורי ומיון.

**דגש לחזרה** · עובד שהריץ שאילתה רק ביוני חייב להופיע בדלי אפס. בפנים COUNT על המפתח הימני מחזיר אפס. בחוץ COUNT(*) סופר עובדים. query_id הוא מפתח ראשי ואין כאן חיבור נוסף שמשכפל אותו.

<details>
<summary>פתרון מלא ב־PostgreSQL</summary>

```sql
WITH per_employee AS (
    SELECT e.employee_id, COUNT(q.query_id) AS query_count
    FROM employees AS e
    LEFT JOIN queries AS q
      ON e.employee_id = q.employee_id
     AND EXTRACT(YEAR FROM q.query_starttime) = 2023
     AND EXTRACT(QUARTER FROM q.query_starttime) = 3
    GROUP BY e.employee_id
)
SELECT query_count AS unique_queries, COUNT(*) AS employee_count
FROM per_employee
GROUP BY query_count
ORDER BY unique_queries;
```

</details>

**בצ׳יט שיט** · [כל הישויות, גם כשמספר האירועים אפס](SQL-CHEATSHEET.md#sql16) · [שנה, חודש ורבעון בסינון](SQL-CHEATSHEET.md#dates) · [ספירה על תוצאה מחושבת](SQL-CHEATSHEET.md#cte) · [חזרה למפתח](#מפתח-לפי-משפחות-המאגר)
