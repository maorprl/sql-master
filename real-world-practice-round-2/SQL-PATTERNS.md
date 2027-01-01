# חוברת התרגול והדפוסים · סבב 2

[פרוטוקול התיעוד](README.md) · [צ׳יט שיט](SQL-CHEATSHEET.md) · [מפתח המשפחות](../README.md)

**נקודת המשך** · תרגיל 11, השאלה ה־29 ברצף הכולל. אין תרגיל פתוח.

**בקרת תוכן** · הושלמה ביקורת תקופתית לתרגילים 01–10. הבדיקה הבאה לאחר תרגיל 15.

## מפתח נושאי

| נושא מקצועי | תרגיל |
|---|---|
| חישובים אריתמטיים בין עמודות | [01 — Pharmacy Analytics (Part 1)](#ex-01) |
| אגרגציה על ביטוי חשבוני | [02 — Pharmacy Analytics (Part 2)](#ex-02) |
| עיגול ועיצוב מספרים לתצוגה | [03 — Pharmacy Analytics (Part 3)](#ex-03) |
| אגרגציה על אגרגציה | [04 — Patient Support Analysis (Part 1)](#ex-04) |
| מספור רשומות בתוך קבוצה וסינון לפי המספר הסידורי | [05 — User's Third Transaction](#ex-05) |
| דירוג ערכים עם כפילויות וללא דילוגים | [06 — Second Highest Salary](#ex-06) |
| חישוב יחס בין אגרגציות מותנות | [07 — Sending vs. Opening Snaps](#ex-07) |
| דירוג תוצאות אגרגציה בתוך קבוצות | [08 — Highest-Grossing Items](#ex-08) |
| דירוג רשומות בתוך קבוצות לפי מדד קיים | [09 — Top Three Salaries](#ex-09) |
| חישוב יחס בין ספירות ייחודיות לאחר חיבור 1:N | [10 — Signup Activation Rate](#ex-10) |


## סיווג תרגילים — יסוד ושילוב

הסיווג חל על סבב 2 בלבד. תרגיל יסוד מתמקד בדפוס מרכזי אחד, גם אם יש בו כמה פעולות SQL. תרגיל שילוב מחייב זיהוי של מספר דפוסים מרכזיים וסידורם לפי תלות לוגית. שאלת מפתח היא סימון נפרד לחשיבות התרגול החוזר, ולא סוג תרגיל או דירוג קושי.

| תרגיל | נושא | סוג | שאלת מפתח |
|---|---|---|---|
| [01](#ex-01) | חישובים אריתמטיים בין עמודות | יסוד | לא |
| [02](#ex-02) | אגרגציה על ביטוי חשבוני | יסוד | כן |
| [03](#ex-03) | עיגול ועיצוב מספרים לתצוגה | יסוד | לא |
| [04](#ex-04) | אגרגציה על אגרגציה | יסוד | כן |
| [05](#ex-05) | מספור רשומות בתוך קבוצה וסינון לפי המספר הסידורי | יסוד | כן |
| [06](#ex-06) | דירוג ערכים עם כפילויות וללא דילוגים | יסוד | כן |
| [07](#ex-07) | חישוב יחס בין אגרגציות מותנות | יסוד | כן |
| [08](#ex-08) | דירוג תוצאות אגרגציה בתוך קבוצות | שילוב | כן |
| [09](#ex-09) | דירוג רשומות בתוך קבוצות לפי מדד קיים | יסוד | כן |
| [10](#ex-10) | חישוב יחס בין ספירות ייחודיות לאחר חיבור 1:N | שילוב | כן |

שאלה שנדחתה להמשך: Tweets' Rolling Averages — מסגרות חלון וממוצע נע; אינה נספרת כתרגיל שהושלם.

## מפתח מיומנויות

| נושא | תרגילים |
|---|---|
| חישובים אריתמטיים ופונקציות מתמטיות | [01](#ex-01) · [02](#ex-02) · [03](#ex-03) · [07](#ex-07) · [10](#ex-10) |
| סינון שורות | [02](#ex-02) · [07](#ex-07) · [08](#ex-08) |
| אגרגציות | [02](#ex-02) · [03](#ex-03) · [04](#ex-04) · [07](#ex-07) · [08](#ex-08) · [10](#ex-10) |
| אגרגציות מותנות | [07](#ex-07) · [10](#ex-10) |
| חיבור טבלאות | [07](#ex-07) · [09](#ex-09) · [10](#ex-10) |
| חישובים יחסיים | [07](#ex-07) · [10](#ex-10) |
| סינון קבוצות | [04](#ex-04) |
| פונקציות טקסט | [03](#ex-03) |
| פונקציות חלון | [05](#ex-05) · [06](#ex-06) · [08](#ex-08) · [09](#ex-09) |
| טבלאות ביניים | [04](#ex-04) · [05](#ex-05) · [06](#ex-06) · [07](#ex-07) · [08](#ex-08) · [09](#ex-09) |
| סינון לפי תוצאת פונקציית חלון | [05](#ex-05) · [06](#ex-06) · [08](#ex-08) · [09](#ex-09) |
| הסרת כפילויות | [06](#ex-06) |
| מיון והגבלת תוצאות | [01](#ex-01) · [02](#ex-02) · [03](#ex-03) · [06](#ex-06) · [09](#ex-09) |
| פונקציות תאריך | [08](#ex-08) |

<a id="ex-01"></a>

## תרגיל 01 — חישובים אריתמטיים בין עמודות

[Pharmacy Analytics (Part 1)](https://datalemur.com/questions/top-profitable-drugs) · DataLemur · קושי לא אומת

**מיומנויות לפי נושא**

- **חישובים אריתמטיים ופונקציות מתמטיות** — חיסור בין עמודות (`-`).
- **מיון והגבלת תוצאות** — מיון לפי הרווח המחושב (`ORDER BY ... DESC`) והגבלת מספר הרשומות (`LIMIT`).

### השאלה המקורית

CVS Health is trying to better understand its pharmacy sales, and how well different products are selling. Each drug can only be produced by one manufacturer.

Write a query to find the top 3 most profitable drugs sold, and how much profit they made. Assume that there are no ties in the profits. Display the result from the highest to the lowest total profit.

Definition: cogs stands for Cost of Goods Sold which is the direct cost associated with producing the drug. Total Profit = Total Sales - Cost of Goods Sold.

Schema: pharmacy_sales (product_id integer, units_sold integer, total_sales decimal, cogs decimal, manufacturer varchar, drug varchar).

| product_id | units_sold | total_sales | cogs | manufacturer | drug |
|---|---:|---:|---:|---|---|
| 9 | 37410 | 293452.54 | 208876.01 | Eli Lilly | Zyprexa |
| 34 | 94698 | 600997.19 | 521182.16 | AstraZeneca | Surmontil |
| 61 | 77023 | 500101.61 | 419174.97 | Biogen | Varicose Relief |
| 136 | 144814 | 1084258 | 1006447.73 | Biogen | Burkhart |

Expected output:

| drug | total_profit |
|---|---:|
| Zyprexa | 84576.53 |
| Varicose Relief | 80926.64 |
| Surmontil | 79815.03 |

### ניתוח הפתרון

- **מה מחשבים?** רווח כספי: `total_sales - cogs`.
- **באיזו רמת פירוט?** שורה לכל תרופה. שני הערכים נמצאים באותה שורה, ולכן החישוב נעשה ישירות ב-`SELECT`, ללא אגרגציה או CTE. ההנחה היא שורה אחת לתרופה; אם יש כמה שורות לתרופה, יש לבחון צורך בקיבוץ.
- **כיצד בוחרים את התוצאות?** ממיינים לפי הרווח בסדר יורד ומחזירים שלוש רשומות באמצעות `LIMIT 3`. השאלה מניחה שאין שוויון ברווחים.

### פתרון SQL

```sql
SELECT
    drug,
    total_sales - cogs AS total_profit
FROM pharmacy_sales
ORDER BY total_profit DESC
LIMIT 3;
```

### שיוך למאגר הקיים

הנושא המרכזי, חישובים אריתמטיים בין עמודות, אינו משפחה קיימת במאגר. המיומנות המשנית, בחירת Top N, משויכת למשפחה 6 — דירוג ובחירת רשומות, תת־נושא 6.1 — בחירת רשומות מכלל האוכלוסייה.

<a id="ex-02"></a>

## תרגיל 02 — אגרגציה על ביטוי חשבוני

DataLemur · Pharmacy Analytics (Part 2)

**מיומנויות לפי נושא**

- **חישובים אריתמטיים ופונקציות מתמטיות** — חיסור (`-`) וערך מוחלט (`ABS`).
- **סינון שורות** — בחירת תרופות מפסידות לפי ההפרש בין מכירות לעלות (`WHERE`).
- **אגרגציות** — קיבוץ לפי יצרן (`GROUP BY`), ספירת תרופות (`COUNT`) וסכימת הפסדים (`SUM`).
- **מיון והגבלת תוצאות** — מיון לפי סכום ההפסדים (`ORDER BY ... DESC`).

### השאלה המקורית

CVS Health is analyzing its pharmacy sales data, and how well different products are selling in the market. Each drug is exclusively manufactured by a single manufacturer.

Write a query to identify the manufacturers associated with the drugs that resulted in losses for CVS Health and calculate the total amount of losses incurred.

Output the manufacturer's name, the number of drugs associated with losses, and the total losses in absolute value. Display the results sorted in descending order with the highest losses displayed at the top.

Schema (same table as exercise 01): pharmacy_sales (product_id integer, units_sold integer, total_sales decimal, cogs decimal, manufacturer varchar, drug varchar).

### ניתוח הפתרון

- **חישוב ברמת התרופה:** ההפרש בין המכירות לעלות, `total_sales - cogs`.
- **סינון:** רק תרופות שההפרש שלהן שלילי משתתפות בחישוב. לכן משתמשים ב-`WHERE` לפני הקיבוץ, ולא באגרגציה מותנית. יצרן רווחי בסך הכול עדיין יכול להיכלל.
- **חישוב ברמת היצרן:** סופרים את התרופות המפסידות וסוכמים את הפסדיהן בערך מוחלט. ממיינים לפי סכום ההפסדים, לא לפי מספר התרופות.

**איך מזהים את הדפוס?** הביטוי `total amount of losses` דורש שני חישובים ברמות פירוט שונות: תחילה מחשבים את ההפסד בכל שורה, ואז סוכמים את ההפסדים לכל יצרן. אפשר לבצע את החישוב האריתמטי ישירות בתוך `SUM`, ללא CTE. זו אינה אגרגציה על אגרגציה.

`SUM(ABS(total_sales - cogs))` מחשב את ההפסד החיובי לכל תרופה וסוכם אותו. מאחר שכל ההפרשים שנותרו שליליים, גם `ABS(SUM(total_sales - cogs))` שקול כאן.

**מלכודת:** הדרישה היא לסכום הפסדי התרופות המפסידות, לא להפסד נטו של היצרן. אין לקזז רווחי תרופות אחרות מההפסדים; גם יצרן רווחי עשוי להיכלל בתוצאה.

[צ׳יט שיט — ערך מוחלט (ABS)](SQL-CHEATSHEET.md#abs)

### פתרון SQL

```sql
SELECT
    manufacturer,
    COUNT(drug) AS drug_count,
    SUM(ABS(total_sales - cogs)) AS total_loss
FROM pharmacy_sales
WHERE total_sales - cogs < 0
GROUP BY manufacturer
ORDER BY total_loss DESC;
```

הפתרון מניח שורה אחת לכל תרופה ושם תרופה שאינו NULL, בהתאם למבנה התרגיל הקודם.

### שיוך למאגר הקיים

משפחה 1 — אגרגציות: 1.2 אגרגציות מקובצות, בשילוב 1.3 סינון רשומות וקבוצות. החישוב האריתמטי בתוך האגרגציה הוא הדגש המקצועי בתרגיל.

<a id="ex-03"></a>

## תרגיל 03 — עיגול ועיצוב מספרים לתצוגה

DataLemur · Pharmacy Analytics (Part 3)

**מיומנויות לפי נושא**

- **חישובים אריתמטיים ופונקציות מתמטיות** — חילוק (`/`) ועיגול (`ROUND`).
- **אגרגציות** — קיבוץ לפי יצרן (`GROUP BY`) וסכימת מכירות (`SUM`).
- **פונקציות טקסט** — שרשור סימן המטבע והיחידה לערך המעוגל (`CONCAT`).
- **מיון והגבלת תוצאות** — מיון לפי הסכום המקורי בסדר יורד ולפי שם היצרן בסדר עולה במקרה של שוויון (`ORDER BY ... DESC, ... ASC`).

### השאלה המקורית

CVS Health wants to gain a clearer understanding of its pharmacy sales and the performance of various products.

Write a query to calculate the total drug sales for each manufacturer. Round the answer to the nearest million and report your results in descending order of total sales. In case of any duplicates, sort them alphabetically by the manufacturer name.

Since this data will be displayed on a dashboard viewed by business stakeholders, please format your results as follows: "$36 million".

Schema (same table as exercise 01): pharmacy_sales (product_id integer, units_sold integer, total_sales decimal, cogs decimal, manufacturer varchar, drug varchar).

### ניתוח הפתרון

- **חישוב:** שורה לכל יצרן; סוכמים את המכירות באמצעות `SUM(total_sales)`.
- **תצוגה:** מחלקים את הסכום במיליון (1,000,000), מעגלים למספר השלם הקרוב באמצעות `ROUND`, ומשרשרים את סימן הדולר ואת הטקסט `' million'` באמצעות `CONCAT`.
- **מיון ראשי ומשני:** ממיינים לפי סכום המכירות המקורי בסדר יורד (`DESC`), ובמקרה של שוויון בסכום המקורי לפי שם היצרן בסדר אלפביתי עולה (`ASC`). לכל קריטריון כיוון עצמאי; ברירת המחדל היא ASC. לפי הפתרון הרשמי שסופק, שוויון לאחר עיגול בלבד אינו מפעיל את המיון המשני.

**מלכודת — מיון לפי ערך מעוצב:** CONCAT מחזיר טקסט, ולכן מיון לפי sales_mil אינו מיון מספרי. למשל, במיון טקסטואלי יורד "$9 million" עשוי להופיע לפני "$36 million". יש למיין לפי סכום המכירות המקורי ולא לפי הטקסט או הסכום המעוגל.

[צ׳יט שיט — ROUND](SQL-CHEATSHEET.md#round) · [CONCAT](SQL-CHEATSHEET.md#concat)

### פתרון SQL

```sql
SELECT
    manufacturer,
    CONCAT('$', ROUND(SUM(total_sales) / 1000000), ' million') AS sales_mil
FROM pharmacy_sales
GROUP BY manufacturer
ORDER BY SUM(total_sales) DESC, manufacturer ASC;
```

### שיוך למאגר הקיים

משפחה 1 — אגרגציות, 1.2 אגרגציות מקובצות. עיגול ועיצוב מדד לתצוגה הם מיומנויות רוחביות, ולא משפחה עצמאית במאגר.

<a id="ex-04"></a>

## תרגיל 04 — אגרגציה על אגרגציה

DataLemur · Patient Support Analysis (Part 1) · Easy · תרגיל יסוד

**מיומנויות לפי נושא**

- **אגרגציות** — קיבוץ לפי מבוטח (`GROUP BY`), ספירת שיחות לכל מבוטח (`COUNT(case_id)`) וספירת המבוטחים לאחר הסינון (`COUNT(*)`).
- **סינון קבוצות** — בחירת מבוטחים עם שלוש שיחות לפחות (`HAVING`).
- **טבלאות ביניים** — שמירת תוצאת האגרגציה הראשונה לאחר סינון הקבוצות לצורך אגרגציה נוספת (`CTE`).

### השאלה המקורית

UnitedHealth Group (UHG) has a program called Advocate4Me, which allows policy holders (or, members) to call an advocate and receive support for their health care needs – whether that's claims and benefits support, drug coverage, pre- and post-authorisation, medical records, emergency assistance, or member portal services.

Write a query to find how many UHG policy holders made three, or more calls, assuming each call is identified by the **case_id** column.

Schema: callers (policy_holder_id integer, case_id varchar, call_category varchar, call_date timestamp, call_duration_secs integer).

| policy_holder_id | case_id | call_category | call_date | call_duration_secs |
|---|---|---|---|---:|
| 1 | f1d012f9-9d02-4966-a968-bf6c5bc9a9fe | emergency assistance | 2023-04-13T19:16:53Z | 144 |
| 1 | 41ce8fb6-1ddd-4f50-ac31-07bfcce6aaab | authorisation | 2023-05-25T09:09:30Z | 815 |
| 2 | 9b1af84b-eedb-4c21-9730-6f099cc2cc5e | claims assistance | 2023-01-26T01:21:27Z | 992 |
| 2 | 8471a3d4-6fc7-4bb2-9fc7-4583e3638a9e | emergency assistance | 2023-03-09T10:58:54Z | 128 |
| 2 | 38208fae-bad0-49bf-99aa-7842ba2e37bc | benefits | 2023-06-05T07:35:43Z | 6 |

### ניתוח הפתרון

**איך מזהים את הדפוס?** הביטוי "three, or more calls" מחייב ספירת שיחות לכל מבוטח; הביטוי "how many UHG policy holders" מחייב ספירה נוספת של המבוטחים שעומדים בתנאי. המדד הסופי מחייב חישוב מדד אחר ברמת פירוט שונה.

| שלב | חישוב | רמת הפירוט |
|---|---|---|
| אגרגציה ראשונה | COUNT(case_id) | שורה לכל מבוטח |
| סינון קבוצות | HAVING COUNT(case_id) >= 3 | שורה לכל מבוטח מתאים |
| אגרגציה שנייה | COUNT(*) | שורה אחת |

זהו תרגיל יסוד ל-CTE: טבלת הביניים מאפשרת לספור את תוצאות האגרגציה הראשונה. בניגוד לתרגיל 02, כאן שני החישובים הם אגרגציות. אין צורך במיון בטבלת הביניים. גם שאילתת משנה במקום CTE אפשרית.

### פתרון SQL

```sql
WITH cte AS (
    SELECT
        policy_holder_id,
        COUNT(case_id) AS call_count
    FROM callers
    GROUP BY policy_holder_id
    HAVING COUNT(case_id) >= 3
)
SELECT COUNT(*) AS policy_holder_count
FROM cte;
```

בדוגמה התוצאה היא 1. הפתרון מניח שכל שיחה מיוצגת פעם אחת; אם אותו case_id חוזר במספר שורות, יש לבחון COUNT(DISTINCT case_id).

### שיוך למאגר הקיים

משפחה 1 — אגרגציה על אגרגציה וסינון קבוצות.

<a id="ex-05"></a>

## תרגיל 05 — מספור רשומות בתוך קבוצה וסינון לפי המספר הסידורי

DataLemur · User's Third Transaction · Medium · תרגיל יסוד

**מיומנויות לפי נושא**

- **פונקציות חלון** — מספור עסקאות (`ROW_NUMBER`), חלוקה לפי משתמש (`PARTITION BY`) ומיון כרונולוגי בתוך החלון (`ORDER BY`).
- **טבלאות ביניים** — שמירת המספר הסידורי לכל עסקה לצורך סינון בשלב הבא (`CTE`).
- **סינון לפי תוצאת פונקציית חלון** — בחירת העסקה השלישית בשאילתה החיצונית (`WHERE rn = 3`). חלופה ב־BigQuery היא `QUALIFY`.

### השאלה המקורית

This is the same question as problem #11 in the SQL Chapter of [Ace the Data Science Interview](https://amzn.to/3kF79Fx)!

Assume you are given the table below on Uber transactions made by users. Write a query to obtain the third transaction of every user. Output the user id, spend and transaction date.

Schema: transactions (user_id integer, spend decimal, transaction_date timestamp).

| user_id | spend | transaction_date |
|---|---:|---|
| 111 | 100.50 | 01/08/2022 12:00:00 |
| 111 | 55.00 | 01/10/2022 12:00:00 |
| 121 | 36.00 | 01/18/2022 12:00:00 |
| 145 | 24.99 | 01/26/2022 12:00:00 |
| 111 | 89.60 | 02/05/2022 12:00:00 |

Expected output:

| user_id | spend | transaction_date |
|---|---:|---|
| 111 | 89.60 | 02/05/2022 12:00:00 |

### ניתוח הפתרון

**איך מזהים את הדפוס?** "third transaction" דורש בחירת רשומה לפי מיקומה בסדר כרונולוגי; "every user" דורש מספור נפרד לכל משתמש. נדרשת העסקה עצמה, לא מדד מסכם לכל משתמש.

- PARTITION BY user_id מחלק את העסקאות לקבוצות לפי משתמש, בלי לאחד שורות כמו GROUP BY.
- ORDER BY transaction_date ASC בתוך OVER קובע את סדר המספור מהישן לחדש. ASC הוא ברירת המחדל.
- ROW_NUMBER מעניק מספר סידורי לכל עסקה ומתחיל מחדש בכל קבוצה. רמת הפירוט נשארת שורה לכל עסקה.

**למה מסננים בשאילתה החיצונית?** לפי סדר הביצוע הלוגי של SQL, `WHERE` מסנן את שורות הקלט לפני חישוב פונקציות החלון. בשלב הזה עדיין אין לכל עסקה מספר סידורי, ולכן אי אפשר לכתוב `WHERE rn = 3` באותה רמת שאילתה שבה מחשבים את `rn`.

בתוך ה־`CTE` ממספרים את כל העסקאות של כל משתמש. בשאילתה החיצונית `rn` כבר זמין כעמודת קלט, ולכן אפשר לסנן לפיו. בדוגמה רק למשתמש 111 יש עסקה שלישית. ב־PostgreSQL אפשר גם להשתמש בשאילתת משנה, וב־BigQuery אפשר לסנן ישירות אחרי חישוב החלון באמצעות `QUALIFY`.

טבלת הביניים בדוגמה (מסודרת לצורך המחשה):

| user_id | spend | transaction_date | rn |
|---|---:|---|---:|
| 111 | 100.50 | 01/08/2022 | 1 |
| 111 | 55.00 | 01/10/2022 | 2 |
| 111 | 89.60 | 02/05/2022 | 3 |
| 121 | 36.00 | 01/18/2022 | 1 |
| 145 | 24.99 | 01/26/2022 | 1 |

ORDER BY בתוך OVER קובע את המספור; ORDER BY בסוף SELECT קובע רק את סדר הצגת התוצאות ואינו נדרש כאן. עמודות הפלט צריכות להיות זמינות ב-CTE (במפורש או באמצעות SELECT *), אך פונקציית החלון עצמה אינה מחייבת להציג את עמודות החלוקה והמיון.

**מלכודת:** אם שתי עסקאות של אותו משתמש חולקות תאריך ושעה זהים, ROW_NUMBER אינו מבטיח סדר קבוע ביניהן. במקרה כזה נדרש קריטריון מיון נוסף שמכריע את השוויון, אם קיים. בסכמה שסופקה אין מזהה עסקה ייחודי.

בניגוד לתרגיל 04, ה-CTE אינו משמש לאגרגציה על אגרגציה אלא לסינון לפי תוצאת פונקציית חלון.

[צ׳יט שיט — ROW_NUMBER](SQL-CHEATSHEET.md#row-number) · [השוואת פונקציות דירוג](SQL-CHEATSHEET.md#ranking-functions)

### פתרון SQL

```sql
WITH cte AS (
    SELECT
        user_id,
        spend,
        transaction_date,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY transaction_date ASC
        ) AS rn
    FROM transactions
)
SELECT user_id, spend, transaction_date
FROM cte
WHERE rn = 3;
```

### שיוך למאגר הקיים

משפחה 6 — דירוג ובחירת רשומות בתוך קבוצות.


<a id="ex-06"></a>

## תרגיל 06 — דירוג ערכים עם כפילויות וללא דילוגים

[Second Highest Salary](https://datalemur.com/questions/sql-second-highest-salary) · DataLemur

**מיומנויות לפי נושא**

- **פונקציות חלון** — דירוג ערכים זהים באותו דירוג ללא דילוגים (`DENSE_RANK`), מיון יורד בתוך החלון (`ORDER BY salary DESC`).
- **טבלאות ביניים** — חישוב הדירוג לצורך סינון בשלב הבא (`CTE`).
- **סינון לפי תוצאת פונקציית חלון** — בחירת דירוג 2 (`WHERE salary_rank = 2`).
- **הסרת כפילויות** — החזרת כל משכורת מתאימה פעם אחת (`DISTINCT`).
- **מיון והגבלת תוצאות** — בפתרון החלופי, מיון ערכים ייחודיים ובחירת הערך השני (`ORDER BY`, `LIMIT`, `OFFSET`).

### השאלה המקורית

Imagine you're an HR analyst at a tech company tasked with analyzing employee salaries. Your manager is keen on understanding the pay distribution and asks you to determine the second highest salary among all employees.

It's possible that multiple employees may share the same second highest salary. In case of duplicate, display the salary only once.

Schema: employee (employee_id integer, name string, salary integer, department_id integer, manager_id integer).

| employee_id | name | salary | department_id | manager_id |
|---|---|---:|---|---|
| 1 | Emma Thompson | 3800 | 1 | 6 |
| 2 | Daniel Rodriguez | 2230 | 1 | 7 |
| 3 | Olivia Smith | 2000 | 1 | 8 |

Expected output:

| second_highest_salary |
|---:|
| 2230 |

### ניתוח הפתרון

**איך מזהים את הדפוס?** "second highest salary" מתייחס לערך השני בגובהו, לא לעובד השני. האפשרות של משכורות זהות מחייבת להבחין בין דירוג רשומות לדירוג ערכים ייחודיים.

| salary | ROW_NUMBER | RANK | DENSE_RANK |
|---:|---:|---:|---:|
| 5000 | 1 | 1 | 1 |
| 5000 | 2 | 1 | 1 |
| 4000 | 3 | 3 | 2 |
| 4000 | 4 | 3 | 2 |
| 3000 | 5 | 5 | 3 |

- ROW_NUMBER ממספר כל רשומה בנפרד; RANK נותן דירוג זהה לערכים זהים אך מדלג על דירוגים; DENSE_RANK נותן דירוג זהה ללא דילוגים. לכן רק DENSE_RANK על הרשומות המקוריות מבטיח שהערך השני בגובהו יקבל דירוג 2.
- ORDER BY salary DESC בתוך OVER מדרג מהגבוה לנמוך. ללא PARTITION BY הדירוג הוא בכלל החברה. PARTITION BY היה מחלק את החישוב לקבוצות פנימיות, למשל מחלקות, ולא קובע אילו עמודות יוצגו.
- פונקציית החלון שומרת על רמת הפירוט המקורית: שורה לכל עובד. היא אינה מסירה כפילויות.
- WHERE מתבצע לפני פונקציות החלון, ולכן מחשבים את הדירוג ב־CTE ומסננים בשאילתה החיצונית. DISTINCT מסיר את כפילויות המשכורת שנותרו לאחר הסינון. מציגים רק את עמודת המשכורת בשם הנדרש.

[צ׳יט שיט — השוואת פונקציות דירוג](SQL-CHEATSHEET.md#ranking-functions)

### פתרון SQL

```sql
WITH ranked_salaries AS (
    SELECT
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM employee
)
SELECT DISTINCT salary AS second_highest_salary
FROM ranked_salaries
WHERE salary_rank = 2;
```

**פתרון חלופי ללא פונקציות חלון:** כאשר נדרש רק הערך השני בגובהו, אפשר להסיר כפילויות תחילה, למיין ולדלג על הערך הראשון.

```sql
SELECT DISTINCT salary AS second_highest_salary
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
```

שני הפתרונות מניחים משכורות שאינן NULL; אם קיימים ערכים חסרים יש לסנן אותם לפני הדירוג או המיון. אם אין שני ערכים שונים, הפתרונות מחזירים אפס שורות; השאלה שסופקה אינה דורשת להחזיר NULL במקרה כזה.

### שיוך למאגר הקיים

משפחה 6 — דירוג ובחירת רשומות מכלל האוכלוסייה.


<a id="ex-07"></a>

## תרגיל 07 — חישוב יחס בין אגרגציות מותנות

[Sending vs. Opening Snaps](https://datalemur.com/questions/time-spent-snaps) · DataLemur · קושי לא אומת

**מיומנויות לפי נושא**

- **חיבור טבלאות** — הצמדת קבוצת גיל לפעילות לפי מזהה משתמש (`JOIN`).
- **סינון שורות** — הכללת פעילויות שליחה ופתיחה בלבד (`WHERE a.activity_type IN ('send', 'open')`).
- **אגרגציות** — קיבוץ לפי קבוצת גיל (`GROUP BY`).
- **אגרגציות מותנות** — סכימת זמן בנפרד לפי סוג פעילות (`SUM(CASE WHEN ... THEN ... ELSE 0 END)`).
- **חישובים יחסיים** — חלוקת כל מדד בסכום שני המדדים והמרה לאחוזים תוך מניעת חלוקה באפס (`100.0 * send_time / NULLIF(send_time + open_time, 0)`, ובאופן מקביל עבור `open_time`).
- **חישובים אריתמטיים ופונקציות מתמטיות** — חיבור, חילוק, כפל ועיגול לשתי ספרות (`+`, `/`, `*`, `ROUND`).
- **טבלאות ביניים** — בפתרון החלופי, חישוב שני הסכומים פעם אחת לצורך שימוש חוזר בהם (`CTE`).

### השאלה המקורית

This is the same question as problem #25 in the SQL Chapter of Ace the Data Science Interview!

Assume you're given tables with information on Snapchat users, including their ages and time spent sending and opening snaps.

Write a query to obtain a breakdown of the time spent sending vs. opening snaps as a percentage of total time spent on these activities grouped by age group. Round the percentage to 2 decimal places in the output.

Notes:

- Calculate the following percentages:
  - time spent sending / (Time spent sending + Time spent opening)
  - Time spent opening / (Time spent sending + Time spent opening)
- To avoid integer division in percentages, multiply by 100.0 and not 100.

Effective April 15th, 2023, the solution has been updated and optimised.

Schema: activities (activity_id integer, user_id integer, activity_type string ('send', 'open', 'chat'), time_spent float, activity_date datetime).

Schema: age_breakdown (user_id integer, age_bucket string).

activities example input (DataLemur):

| activity_id  | user_id  | activity_type  | time_spent  | activity_date |
| --- | --- | --- | --- | --- |
| 7274  | 123  | open  | 4.50  | 06/22/2022 12:00:00 |
| 2425  | 123  | send  | 3.50  | 06/22/2022 12:00:00 |
| 1413  | 456  | send  | 5.67  | 06/23/2022 12:00:00 |
| 1414  | 789  | chat  | 11.00  | 06/25/2022 12:00:00 |
| 2536  | 456  | open  | 3.00  | 06/25/2022 12:00:00 |

age_breakdown example input:

| user_id  | age_bucket |
| --- | --- |
| 123  | 31-35 |
| 456  | 26-30 |
| 789  | 21-25 |

Example output:

| age_bucket  | send_perc  | open_perc |
| --- | --- | --- |
| 26-30  | 65.40  | 34.60 |
| 31-35  | 43.75  | 56.25 |

### ניתוח הפתרון

**איך מזהים את הדפוס?** הביטוי "grouped by age group" קובע את רמת הפירוט: שורה לכל קבוצת גיל. הביטוי "time spent sending vs. opening" דורש שני סכומים מאותה עמודה לפי תנאים שונים. הביטוי "as a percentage of total time spent on these activities" דורש יחס בין המדדים, כאשר המכנה כולל רק שליחה ופתיחה, ולא chat.

תחילה מחברים את הפעילויות לקבוצות הגיל. בהנחה של שורה אחת לכל משתמש בטבלת הגיל, החיבור שומר על רמת הפירוט של הפעילויות. לאחר מכן מחשבים שני סכומים מותנים לכל קבוצת גיל.

| מדד | חישוב |
|---|---|
| send_time | SUM של time_spent רק עבור send |
| open_time | SUM של time_spent רק עבור open |
| send_perc | 100.0 * send_time / (send_time + open_time) |
| open_perc | 100.0 * open_time / (send_time + open_time) |

**המחשה מספרית (נתונים להמחשה בלבד):** לאחר החיבור לטבלת קבוצות הגיל, נניח שאלו הפעילויות:

| age_bucket | activity_type | time_spent |
|---|---|---:|
| 21-25 | send | 10 |
| 21-25 | send | 20 |
| 21-25 | open | 70 |
| 21-25 | chat | 50 |

האגרגציות המותנות מחזירות שורה אחת לקבוצת הגיל:

| age_bucket | send_time | open_time |
|---|---:|---:|
| 21-25 | 30 | 70 |

המכנה הוא 100 ולא 150, משום ש־chat אינו חלק מהמדד. אחוז השליחה הוא 30% ואחוז הפתיחה 70%. בפתרון הישיר אין חובה ליצור את טבלת הביניים בפועל; היא ממחישה את שני המדדים שעליהם מבוסס החישוב.

**מלכודות:** יש לסגור כל SUM אחרי END, להקיף את המכנה כולו בסוגריים, ולוודא שהוא כולל את שני סוגי הפעילות פעם אחת כל אחד. יש להכפיל ב־100.0 לפני החלוקה כדי להימנע מחלוקת שלמים. NULLIF מונע חלוקה באפס. שתי השאילתות מניחות תוצאה מסוג `numeric` ב־PostgreSQL. אם `time_spent` מוגדר בפועל כ־`double precision`, יש להמיר את היחס ל־`numeric` לפני העיגול לשתי ספרות, כמפורט בצ׳יט שיט.

**בחירת דרך המימוש:** החישוב הישיר כולל שישה ביטויי אגרגציה מותנית, אך רק שני מדדים שונים. זהו תרגיל חשוב להבנת אגרגציות מותנות ויחס ביניהן. CTE מאפשר להגדיר את שני המדדים פעם אחת ולחשב את האחוזים בשאילתה החיצונית. אין כאן אגרגציה על אגרגציה: רמת הפירוט נשארת שורה לכל קבוצת גיל, והחישוב החיצוני הוא אריתמטי בלבד. ה־CTE אינו הכרחי ואינו מבטיח שיפור ביצועים.

[צ׳יט שיט — מניעת חלוקה באפס](SQL-CHEATSHEET.md#safe-division) · [עיגול והמרת טיפוס](SQL-CHEATSHEET.md#round) · [אגרגציות מותנות](SQL-CHEATSHEET.md#conditional-distinct-count)

### פתרון SQL — חישוב ישיר (PostgreSQL)

```sql
SELECT
    ab.age_bucket,
    ROUND(
        100.0 * SUM(CASE WHEN a.activity_type = 'send'
                         THEN a.time_spent ELSE 0 END)
        / NULLIF(
            SUM(CASE WHEN a.activity_type = 'send'
                     THEN a.time_spent ELSE 0 END)
            + SUM(CASE WHEN a.activity_type = 'open'
                       THEN a.time_spent ELSE 0 END),
            0
        ), 2) AS send_perc,
    ROUND(
        100.0 * SUM(CASE WHEN a.activity_type = 'open'
                         THEN a.time_spent ELSE 0 END)
        / NULLIF(
            SUM(CASE WHEN a.activity_type = 'send'
                     THEN a.time_spent ELSE 0 END)
            + SUM(CASE WHEN a.activity_type = 'open'
                       THEN a.time_spent ELSE 0 END),
            0
        ), 2) AS open_perc
FROM activities a
JOIN age_breakdown ab ON a.user_id = ab.user_id
WHERE a.activity_type IN ('send', 'open')
GROUP BY ab.age_bucket;
```

### פתרון חלופי — CTE

```sql
WITH age_activity_totals AS (
    SELECT
        ab.age_bucket,
        SUM(CASE WHEN a.activity_type = 'send'
                 THEN a.time_spent ELSE 0 END) AS send_time,
        SUM(CASE WHEN a.activity_type = 'open'
                 THEN a.time_spent ELSE 0 END) AS open_time
    FROM activities a
    JOIN age_breakdown ab ON a.user_id = ab.user_id
    WHERE a.activity_type IN ('send', 'open')
    GROUP BY ab.age_bucket
)
SELECT
    age_bucket,
    ROUND(100.0 * send_time
        / NULLIF(send_time + open_time, 0), 2) AS send_perc,
    ROUND(100.0 * open_time
        / NULLIF(send_time + open_time, 0), 2) AS open_perc
FROM age_activity_totals;
```

בדוגמה, לקבוצת 21–25 יש רק פעילות `chat`. הסינון לפני הקיבוץ מוציא אותה מהפלט. `CASE` מפריד בין שני הסכומים בתוך הקבוצות שנותרו. `NULLIF` עדיין נחוץ אם זמני השליחה והפתיחה מסתכמים באפס. ב־BigQuery אפשר להשתמש גם ב־`SAFE_DIVIDE`.

### שיוך למאגר הקיים

אגרגציות מותנות (משפחה 1) וחישובים יחסיים.


<a id="ex-08"></a>

## תרגיל 08 — דירוג תוצאות אגרגציה בתוך קבוצות

[Highest-Grossing Items](https://datalemur.com/questions/sql-highest-grossing) · DataLemur · שאלת מפתח — שילוב

**מיומנויות לפי נושא**

- **סינון שורות** — בחירת עסקאות בשנת 2022 (`WHERE EXTRACT(YEAR FROM transaction_date) = 2022`).
- **פונקציות תאריך** — חילוץ השנה מתאריך העסקה (`EXTRACT(YEAR FROM transaction_date)`).
- **אגרגציות** — סכימת הוצאות לכל מוצר בכל קטגוריה (`SUM`, `GROUP BY`).
- **פונקציות חלון** — דירוג המדד המחושב בנפרד בכל קטגוריה (`DENSE_RANK`, `PARTITION BY`, `ORDER BY ... DESC`).
- **טבלאות ביניים** — הפרדת חישוב המדד מהדירוג באמצעות שתי טבלאות ביניים תלויות (`WITH product_totals AS (...), ranked_products AS (...)`).
- **סינון לפי תוצאת פונקציית חלון** — בחירת שני הדירוגים הראשונים (`WHERE product_rank <= 2`). חלופה ב־BigQuery היא `QUALIFY`.

### השאלה המקורית

This is the same question as problem #12 in the SQL Chapter of Ace the Data Science Interview!

Assume you're given a table containing data on Amazon customers and their spending on products in different category, write a query to identify the top two highest-grossing products within each category in the year 2022. The output should include the category, product, and total spend.

| Column Name | Type |
|---|---|
| category | string |
| product | string |
| user_id | integer |
| spend | decimal |
| transaction_date | timestamp |

product_spend example input (DataLemur):

| category  | product  | user_id  | spend  | transaction_date |
| --- | --- | --- | --- | --- |
| appliance  | refrigerator  | 165  | 246.00  | 12/26/2021 12:00:00 |
| appliance  | refrigerator  | 123  | 299.99  | 03/02/2022 12:00:00 |
| appliance  | washing machine  | 123  | 219.80  | 03/02/2022 12:00:00 |
| electronics  | vacuum  | 178  | 152.00  | 04/05/2022 12:00:00 |
| electronics  | wireless headset  | 156  | 249.90  | 07/08/2022 12:00:00 |
| electronics  | vacuum  | 145  | 189.00  | 07/15/2022 12:00:00 |

Example output:

| category  | product  | total_spend |
| --- | --- | --- |
| appliance  | refrigerator  | 299.99 |
| appliance  | washing machine  | 219.80 |
| electronics  | vacuum  | 341.00 |
| electronics  | wireless headset  | 249.90 |

### ניתוח הפתרון

**איך מזהים את השילוב?** מפרקים את הדרישה העסקית לשלושה רכיבים תלויים:

| ביטוי בשאלה | משמעות מקצועית | פעולה |
|---|---|---|
| highest-grossing products / total spend | המדד לדירוג הוא סך ההוצאות למוצר, ולא הוצאה בעסקה בודדת | SUM + GROUP BY |
| within each category | ההשוואה נערכת בין מוצרים באותה קטגוריה בלבד | PARTITION BY category |
| top two | בוחרים את שני הדירוגים הראשונים בכל קטגוריה | דירוג וסינון לפי תוצאת החלון |
| in the year 2022 | רק עסקאות השנה משתתפות במדד | WHERE לפני האגרגציה |

השאלה המכריעה היא האם המדד שלפיו מדרגים כבר קיים ברמת הפירוט של הישות המדורגת. כאן שורת המקור היא עסקה, ואילו הישות המדורגת היא מוצר בתוך קטגוריה. לכן חייבים לחשב את סך ההוצאות לפני שמדרגים. דירוג ישיר של spend היה מדרג עסקאות, ולא מוצרים.

**שלב 1 — בניית אוכלוסיית החישוב וחישוב המדד.** מסננים לשנת 2022 ומקבצים לפי category ו־product. נדרשות שתי העמודות בקיבוץ כדי לקבל שורה לכל מוצר בכל קטגוריה, ולא שורה לכל קטגוריה בלבד או סכום מוצר החוצה קטגוריות.

המחשה עצמאית (נתונים סינתטיים, לא דוגמת המקור):

| category | product | spend | year |
|---|---|---:|---:|
| Electronics | A | 60 | 2022 |
| Electronics | A | 60 | 2022 |
| Electronics | B | 100 | 2022 |
| Electronics | C | 80 | 2022 |
| Electronics | C | 500 | 2021 |
| Books | D | 40 | 2022 |
| Books | D | 30 | 2022 |
| Books | E | 50 | 2022 |
| Books | F | 20 | 2022 |

לאחר הסינון והאגרגציה מתקבלת טבלת product_totals:

| category | product | total_spend |
|---|---|---:|
| Electronics | A | 120 |
| Electronics | B | 100 |
| Electronics | C | 80 |
| Books | D | 70 |
| Books | E | 50 |
| Books | F | 20 |

מוצר A מוביל אף שאף אחת מעסקאותיו אינה הגדולה ביותר בקטגוריה. העסקה של C משנת 2021 אינה משתתפת בחישוב. כך ניתן לראות מדוע סינון השנה והאגרגציה חייבים להקדים את הדירוג.

**שלב 2 — דירוג המדד בתוך כל קטגוריה.** כעת total_spend קיים כעמודה ברמת המוצר בקטגוריה. משתמשים ב־DENSE_RANK עם PARTITION BY category ו־ORDER BY total_spend DESC. החלון אינו מאחד שורות: הוא מוסיף דירוג לכל מוצר ומתחיל מחדש בכל קטגוריה.

| category | product | total_spend | product_rank |
|---|---|---:|---:|
| Electronics | A | 120 | 1 |
| Electronics | B | 100 | 2 |
| Electronics | C | 80 | 3 |
| Books | D | 70 | 1 |
| Books | E | 50 | 2 |
| Books | F | 20 | 3 |

**למה GROUP BY כולל שתי עמודות ואילו PARTITION BY רק אחת?** GROUP BY קובע את רמת הפירוט של המדד: מוצר בתוך קטגוריה. PARTITION BY קובע את אוכלוסיית ההשוואה: כל המוצרים באותה קטגוריה. אילו היינו מחלקים את החלון גם לפי product, כל קבוצה הייתה מכילה מוצר אחד בלבד וכל מוצר היה מקבל דירוג 1. ללא PARTITION BY היינו מדרגים את כל המוצרים יחד.

**שלב 3 — סינון לפי הדירוג.** WHERE בשאילתה החיצונית בוחר product_rank <= 2. בשלב שבו מחשבים את פונקציית החלון, WHERE כבר בוצע לוגית, ולכן אי אפשר לסנן לפיה באותה רמת שאילתה ב־PostgreSQL. ה־CTE השני הופך את הדירוג לעמודת קלט זמינה לסינון. ב־BigQuery ניתן להשתמש ב־QUALIFY כחלופה.

| category | product | total_spend |
|---|---|---:|
| Electronics | A | 120 |
| Electronics | B | 100 |
| Books | D | 70 |
| Books | E | 50 |

הטבלאות מסודרות לצורך המחשה בלבד; ללא ORDER BY חיצוני אין הבטחה לסדר הצגת הפלט.

**בחירת דרך המימוש ומלכודות:**

- ORDER BY עם LIMIT 2 מחזיר שתי רשומות מכלל התוצאה, ולא שתיים מכל קטגוריה. HAVING מסנן קבוצות לפי מדד האגרגציה אך אינו מחשב מיקום יחסי בתוך קטגוריה.
- DENSE_RANK מתאים לבחירת שני ערכי ההוצאות הגבוהים ביותר בכל קטגוריה; בשוויון הוא עלול להחזיר יותר משני מוצרים. אם נדרשים בדיוק שני מוצרים, משתמשים ב־ROW_NUMBER עם שובר שוויון מוגדר. השאלה אינה קובעת מדיניות שוויון.
- שני ה־CTE מפרידים בין חישוב המדד לבין הדירוג. זו בחירה לימודית, לא דרישה תחבירית: ניתן לחשב את האגרגציה ואת החלון באותה שאילתה מקובצת באמצעות ORDER BY SUM(spend) בתוך OVER, ואז לסנן ברמה החיצונית. שלושת השלבים הלוגיים עדיין קיימים.
- בניגוד לתרגיל 04, החישוב השני אינו אגרגציה נוספת אלא דירוג. בדומה לתרגיל 05, החלון שומר על רמת הפירוט והסינון נעשה לאחריו; בדומה לתרגיל 06, יש לבחור את פונקציית הדירוג לפי משמעות השוויון.

**כלל זיהוי להעברה:** כאשר מבקשים Top N של ישויות בתוך קבוצות לפי מדד מחושב, שואלים תחילה מהי הישות המדורגת והאם המדד כבר קיים ברמתה. אם לא, מחשבים אותו ברמת הישות, מדרגים בתוך קבוצת ההשוואה ורק אז מסננים. למשל, שלושת הלקוחות בעלי סך הרכישות הגבוה ביותר בכל אזור: אגרגציה לפי אזור ולקוח, דירוג לפי אזור, וסינון לשלושת הראשונים.

### פתרון SQL

```sql
WITH product_totals AS (
    SELECT
        category,
        product,
        SUM(spend) AS total_spend
    FROM product_spend
    WHERE EXTRACT(YEAR FROM transaction_date) = 2022
    GROUP BY category, product
),
ranked_products AS (
    SELECT
        category,
        product,
        total_spend,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_spend DESC
        ) AS product_rank
    FROM product_totals
)
SELECT
    category,
    product,
    total_spend
FROM ranked_products
WHERE product_rank <= 2;
```


[צ׳יט שיט — פונקציות דירוג](SQL-CHEATSHEET.md#ranking-functions)

### שיוך למאגר הקיים

אגרגציות (משפחה 1) ודירוג ובחירת רשומות בתוך קבוצות.


<a id="ex-09"></a>

## תרגיל 09 — דירוג רשומות בתוך קבוצות לפי מדד קיים

[Top Three Salaries](https://datalemur.com/questions/sql-top-three-salaries) · DataLemur · Medium · שאלת מפתח — יסוד

**מיומנויות לפי נושא**

- **פונקציות חלון** — דירוג משכורות ללא דילוגים בשוויון, בנפרד לכל מחלקה (`DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC)`).
- **טבלאות ביניים** — חישוב הדירוג ושמירת מזהה המחלקה לצורך סינון וחיבור בשלב הבא (`CTE`).
- **חיבור טבלאות** — הצמדת שם המחלקה לאחר חישוב הדירוג (`INNER JOIN department AS d ON s.department_id = d.department_id`).
- **סינון לפי תוצאת פונקציית חלון** — בחירת שלושת הדירוגים הראשונים (`WHERE s.ranking <= 3`). חלופה ב־BigQuery היא `QUALIFY`.
- **מיון והגבלת תוצאות** — מיון לפי מחלקה, משכורת ושם עובד (`ORDER BY d.department_name ASC, s.salary DESC, s.name ASC`).

### השאלה

English restatement of the source: Identify employees earning one of the three highest distinct salaries in their own department. Return department name, employee name and salary, retaining employees with tied salaries. Sort by department name ascending, salary descending and employee name ascending. Use a ranking window function that handles ties.

Original sorting instruction supplied in the exercise: “In case of duplicates, sort the results of department name in ascending order, then by salary in descending order. If multiple employees have the same salary, then order them alphabetically.”

Schema:

| Table | Column | Type |
|---|---|---|
| employee | employee_id | integer |
| employee | name | string |
| employee | salary | integer |
| employee | department_id | integer |
| employee | manager_id | integer |
| department | department_id | integer |
| department | department_name | string |

Source example input (employee):

| employee_id | name | salary | department_id | manager_id |
|---:|---|---:|---:|---:|
| 1 | Emma Thompson | 3800 | 1 | 6 |
| 2 | Daniel Rodriguez | 2230 | 1 | 7 |
| 3 | Olivia Smith | 2000 | 1 | 8 |
| 4 | Noah Johnson | 6800 | 2 | 9 |
| 5 | Sophia Martinez | 1750 | 1 | 11 |
| 6 | Liam Brown | 13000 | 3 | NULL |
| 7 | Ava Garcia | 12500 | 3 | NULL |
| 8 | William Davis | 6800 | 2 | NULL |
| 9 | Isabella Wilson | 11000 | 3 | NULL |
| 10 | James Anderson | 4000 | 1 | 11 |

department:

| department_id | department_name |
|---:|---|
| 1 | Data Analytics |
| 2 | Data Science |

Expected output:

| department_name | name | salary |
|---|---|---:|
| Data Analytics | James Anderson | 4000 |
| Data Analytics | Emma Thompson | 3800 |
| Data Analytics | Daniel Rodriguez | 2230 |
| Data Science | Noah Johnson | 6800 |
| Data Science | William Davis | 6800 |

### ניתוח הפתרון

**איך מזהים את הדפוס?** שלוש המשכורות הגבוהות בכל מחלקה הן Top N בתוך קבוצות, ולא Top N מכל הטבלה. הישות המדורגת היא עובד, קבוצת ההשוואה היא מחלקה והמדד הוא salary. בניגוד לתרגיל 08, המדד כבר קיים ברמת העובד ולכן אין צורך ב־SUM או GROUP BY. החלון שומר על שורה לכל עובד.

**בחירת פונקציית החלון:** נדרש דירוג של ערכי משכורת שונים, תוך שימור כל העובדים בעלי משכורת זהה. לדוגמה, עבור משכורות 100, 100, 90, 80, DENSE_RANK מחזיר 1, 1, 2, 3; RANK מחזיר 1, 1, 3, 4; ROW_NUMBER מעניק מספר שונה לכל עובד. לכן DENSE_RANK מאפשר להחזיר את כל העובדים בשלוש מדרגות השכר הגבוהות, גם אם מספרם גדול משלושה.

**שלב 1 — חישוב הדירוג.** PARTITION BY department_id מתחיל את הדירוג מחדש בכל מחלקה. ORDER BY salary DESC נותן למשכורת הגבוהה ביותר דירוג 1. ללא ORDER BY כל הרשומות בקבוצה יקבלו דירוג 1 ב־PostgreSQL; ללא DESC הדירוג יתחיל מהמשכורת הנמוכה ביותר.

טבלת ranked_salary מתוך דוגמת המקור (מסודרת לצורך המחשה):

| department_id | name | salary | ranking |
|---:|---|---:|---:|
| 1 | James Anderson | 4000 | 1 |
| 1 | Emma Thompson | 3800 | 2 |
| 1 | Daniel Rodriguez | 2230 | 3 |
| 1 | Olivia Smith | 2000 | 4 |
| 1 | Sophia Martinez | 1750 | 5 |
| 2 | Noah Johnson | 6800 | 1 |
| 2 | William Davis | 6800 | 1 |
| 3 | Liam Brown | 13000 | 1 |
| 3 | Ava Garcia | 12500 | 2 |
| 3 | Isabella Wilson | 11000 | 3 |

**שלב 2 — סינון והעשרת התוצאה.** WHERE ranking <= 3 בוחר את הדירוגים 1–3. WHERE באותה רמת שאילתה מתבצע לפני החלון, ולכן נדרשת רמה חיצונית ב־PostgreSQL. הכינוי ranking שייך לביטוי החלון בתוך SELECT, לא לסוגריים הסוגרים את ה־CTE. ב־BigQuery אפשר להשתמש גם ב־QUALIFY.

**מתי מחברים את טבלת המחלקות?**

| עמודה | מקור | תפקיד |
|---|---|---|
| department_id | employee | חלוקה לקבוצות ומפתח חיבור |
| salary | employee | דירוג ותצוגה |
| name | employee | תצוגה |
| department_name | department | תצוגה |

כל הנתונים הדרושים לדירוג קיימים ב־employee. לכן אין צורך ב־department בתוך ה־CTE; מספיק לשמור את department_id ב־SELECT כדי לחבר בהמשך. בדוגמת המקור אין מחלקה 3 בטבלת department, ולכן העובדים שלה אינם מופיעים בפלט לאחר INNER JOIN.

אפשר גם לבצע את החיבור לפני הדירוג. בהנחה של לכל היותר התאמה אחת לכל מזהה מחלקה, וכאשר הדירוג מחולק לפי department_id, שתי הדרכים מחזירות את אותם עובדים ודירוגים עבור המחלקות המתאימות. מחלקות ללא התאמה מוסרות בשלמותן ואינן משפיעות על דירוג מחלקות אחרות. אם מחלקים לפי department_name במקום מזהה, נדרשת גם ייחודיות שמות המחלקות; אחרת מחלקות שונות עלולות להתאחד. באופן כללי, יש לבדוק אם חיבור משנה את אוכלוסיית החישוב או את רמת הפירוט לפני שמזיזים אותו. אין להסיק מכך יתרון ביצועים מובטח.

**שלב 3 — מיון הפלט.** ORDER BY בתוך OVER קובע את הדירוג; ORDER BY החיצוני קובע את סדר ההצגה. ממיינים תחילה לפי שם מחלקה עולה, לאחר מכן משכורת יורדת ולבסוף שם עובד עולה. Noah ו־William מקבלים שניהם דירוג 1, אך Noah מוצג ראשון. אין להוסיף name למיון בתוך DENSE_RANK: פעולה כזו תשנה את הגדרת השוויון ועלולה לתת דירוגים שונים למשכורות זהות.

**כלל זיהוי להעברה:** כאשר מבקשים רשומות מובילות בכל קבוצה לפי מדד קיים, מדרגים ישירות ברמת הרשומה, מסננים לפי הדירוג ומצרפים מידע לתצוגה לפי הצורך. כאשר המדד אינו קיים ברמת הישות המדורגת, מוסיפים אגרגציה מקדימה כמו בתרגיל 08.

[צ׳יט שיט — פונקציות דירוג](SQL-CHEATSHEET.md#ranking-functions)

### פתרון SQL

```sql
WITH ranked_salary AS (
    SELECT
        name,
        salary,
        department_id,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS ranking
    FROM employee
)
SELECT
    d.department_name,
    s.name,
    s.salary
FROM ranked_salary AS s
INNER JOIN department AS d
    ON s.department_id = d.department_id
WHERE s.ranking <= 3
ORDER BY d.department_name ASC, s.salary DESC, s.name ASC;
```

### שיוך למאגר הקיים

דירוג ובחירת רשומות בתוך קבוצות; חיבור טבלאות כמיומנות רוחבית.


<a id="ex-10"></a>

## תרגיל 10 — חישוב יחס בין ספירות ייחודיות לאחר חיבור 1:N

[Signup Activation Rate](https://datalemur.com/questions/signup-confirmation-rate) · DataLemur · Medium · שאלת מפתח — שילוב

**מיומנויות לפי נושא**

- **חיבור טבלאות** — שימור כלל הנרשמים בחיבור 1:N (`LEFT JOIN texts t ON e.email_id = t.email_id`).
- **אגרגציות** — ספירת משתמשים ייחודיים לאחר חיבור (`COUNT(DISTINCT e.user_id)`).
- **אגרגציות מותנות** — ספירת משתמשים ייחודיים שאישרו הרשמה (`COUNT(DISTINCT CASE WHEN t.signup_action = 'Confirmed' THEN e.user_id END)`).
- **חישובים יחסיים** — חלוקת ספירת המאשרים בספירת הנרשמים, תוך מניעת חלוקת שלמים וחלוקה באפס (`1.0 * numerator / NULLIF(denominator, 0)`).
- **חישובים אריתמטיים ופונקציות מתמטיות** — עיגול היחס (`ROUND(expression, 2)`).

### השאלה המקורית

New TikTok users sign up with their emails. They confirmed their signup by replying to the text confirmation to activate their accounts. Users may receive multiple text messages for account confirmation until they have confirmed their new account.

A senior analyst is interested to know the activation rate of specified users in the **emails** table. Write a query to find the activation rate. Round the percentage to 2 decimal places.

Definitions:

- **emails** table contain the information of user signup details.
- **texts** table contains the users' activation information.

Assumptions:

- The analyst is interested in the activation rate of specific users in the **emails** table, which may not include all users that could potentially be found in the **texts** table.
- For example, user 123 in the **emails** table may not be in the **texts** table and vice versa.

emails example input:

| email_id | user_id | signup_date |
|---:|---:|---|
| 125 | 7771 | 06/14/2022 00:00:00 |
| 236 | 6950 | 07/01/2022 00:00:00 |
| 433 | 1052 | 07/09/2022 00:00:00 |

texts schema: text_id integer, email_id integer, signup_action varchar.

emails schema: email_id integer, user_id integer, signup_date datetime.

texts example input (DataLemur):

| text_id | email_id | signup_action |
|---:|---:|---|
| 6878 | 125 | Confirmed |
| 6920 | 236 | Not Confirmed |
| 6994 | 236 | Confirmed |

Example output (DataLemur):

| confirm_rate |
|---:|
| 0.67 |

Expected output (separate test case):

| activation_rate |
|---:|
| 0.33 |

הפלט `0.33` שייך לבדיקה נפרדת שנתוני הקלט המלאים שלה אינם זמינים. השאילתה משתמשת בשם העמודה `activation_rate` לפי פלט הבדיקה.

### ניתוח הפתרון

**1. מי נמצא במכנה?** מתחילים מכל המשתמשים הייחודיים ב־`emails`. כל משתמש תורם פעם אחת למכנה, גם אם לא קיבל הודעה. הפלט הוא יחס אחד לכל האוכלוסייה ולכן אין צורך ב־`GROUP BY`.

**2. מה משתכפל בחיבור?** בהנחה ש־`email_id` ייחודי ב־`emails`, לכל הרשמה יכולות להיות כמה הודעות ב־`texts`. זהו קשר 1:N. היעדר התאמות אינו קובע את סוג הקשר. `LEFT JOIN` משמר את כל ההרשמות ומתעלם מהודעות ללא הרשמה מתאימה. כך נראית דוגמת המקור אחרי החיבור.

| email_id | user_id | text_id | signup_action |
|---:|---:|---:|---|
| 125 | 7771 | 6878 | Confirmed |
| 236 | 6950 | 6920 | Not Confirmed |
| 236 | 6950 | 6994 | Confirmed |
| 433 | 1052 | NULL | NULL |

שתי ההודעות של הרשמה 236 משכפלות את שורת ההרשמה מצד ה־1 בתוצאת החיבור (Fan-out). ספירת השורות הייתה נותנת מכנה 4 ויחס שגוי של `2/4`. ספירת משתמשים ייחודיים נותנת `2/3`, כלומר `0.67`. `DISTINCT` בתוך הספירה מגן על המדד ומשאיר את ארבע שורות החיבור כפי שהן.

**3. מה סופרים במונה?** משתמש שהפעיל את החשבון לפחות פעם אחת. `COUNT(CASE WHEN ... THEN 1 END)` סופר שורות מתאימות. `SUM(CASE WHEN ... THEN 1 ELSE 0 END)` סוכם דגלים ומשיג אותה ספירה בקלט שאינו ריק. כאן צריך לזהות משתמשים שונים, ולכן מחזירים את `e.user_id` מתוך `CASE` וסופרים אותו עם `DISTINCT`. בתרגיל [07](#ex-07) השאלה היא כמה זמן הצטבר, ולכן שם סוכמים את `time_spent` עצמו.

**בדיקת קצה להמחשה בלבד** — נניח שהמערכת שמרה שני אישורים לאותו משתמש.

| user_id | signup_action |
|---|---|
| A | Not Confirmed |
| A | Confirmed |
| A | Confirmed |
| B | Not Confirmed |
| C | NULL |

יש חמש שורות, אך שלושה משתמשים ורק משתמש מאושר אחד. COUNT(user_id) מחזיר 5; COUNT(CASE WHEN signup_action = 'Confirmed' THEN 1 END) מחזיר 2. היחס הנכון הוא 1/3. גם אם בפועל יש לכל משתמש לכל היותר אישור אחד, אין צורך להסתמך על כך.

**יישום הספירה הייחודית:** במכנה COUNT(DISTINCT e.user_id) מחזיר 3. במונה CASE מחזיר A רק בשורות שאושרו ו־NULL בכל היתר. COUNT מתעלם מ־NULL ו־DISTINCT מאחד את שני מופעי A, ולכן מתקבל 1. שימוש ב־THEN 1 בתוך COUNT DISTINCT היה סופר לכל היותר ערך אחד לכל האוכלוסייה, ולא משתמשים שונים.

| מדד | מקור הישות הנספרת | מקור התנאי |
|---|---|---|
| מכנה | emails.user_id (צד 1 בחיבור לפי email_id, בהנחת ייחודיות) | ללא תנאי |
| מונה | emails.user_id | texts.signup_action (צד N) |

הטבלה שממנה מגיע התנאי אינה בהכרח הטבלה שממנה מגיעה הישות הנספרת. אין להעביר את תנאי Confirmed ל־WHERE, משום שהוא יסיר נרשמים שלא אישרו ויפגע במכנה.

**חישוב היחס** — כפל ב־`1.0` לפני החלוקה מונע חלוקת שלמים ב־PostgreSQL. שתי הדוגמאות מציגות יחס בין 0 ל־1, לכן אין כפל ב־100. כשאין נרשמים, `NULLIF` הופך את המכנה ל־`NULL` והיחס אינו מוגדר.

**חלופה רעיונית:** אפשר להכין מראש רשומה אחת לכל משתמש עם דגל הפעלה, ואז לחשב ממוצע של דגל 0/1. הפתרון הישיר מתאים כאן משום ששני המדדים הם ספירות ייחודיות; אין צורך ב־CTE רק בגלל חיבור 1:N. DISTINCT אינו פתרון כללי לכל מדד משוכפל, למשל סכומים כספיים.

[צ׳יט שיט — ספירה ייחודית מותנית](SQL-CHEATSHEET.md#conditional-distinct-count) · [עיגול](SQL-CHEATSHEET.md#round) · [מניעת חלוקה באפס](SQL-CHEATSHEET.md#safe-division)

### פתרון SQL

```sql
SELECT
    ROUND(
        1.0 * COUNT(DISTINCT CASE
            WHEN t.signup_action = 'Confirmed' THEN e.user_id
        END)
        / NULLIF(COUNT(DISTINCT e.user_id), 0),
        2
    ) AS activation_rate
FROM emails e
LEFT JOIN texts t
    ON e.email_id = t.email_id;
```

### שיוך למאגר הקיים

חישובים יחסיים, אגרגציות מותנות ומניעת Fan-out כמיומנות רוחבית.
