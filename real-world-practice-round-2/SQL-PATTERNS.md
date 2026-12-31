# חוברת התרגול והדפוסים · סבב 2

[פרוטוקול התיעוד](README.md) · [צ׳יט שיט](SQL-CHEATSHEET.md) · [מפתח המשפחות](../README.md)

**נקודת המשך** · תרגיל 04, השאלה ה־22 ברצף הכולל. אין תרגיל פתוח.

**בקרת תוכן** · הבדיקה הראשונה תתבצע לאחר תרגיל 05.

## מפתח נושאי

| נושא מקצועי | תרגיל |
|---|---|
| חישובים אריתמטיים ברמת השורה | [01 — Pharmacy Analytics (Part 1)](#ex-01) |
| אגרגציה על חישוב אריתמטי ברמת השורה | [02 — Pharmacy Analytics (Part 2)](#ex-02) |
| עיגול ועיצוב מדד מספרי לתצוגה | [03 — Pharmacy Analytics (Part 3)](#ex-03) |

<a id="ex-01"></a>

## תרגיל 01 — חישובים אריתמטיים ברמת השורה

[Pharmacy Analytics (Part 1)](https://datalemur.com/questions/top-profitable-drugs) · DataLemur · קושי לא אומת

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

הנושא המרכזי, חישובים אריתמטיים ברמת השורה, אינו משפחה קיימת במאגר. המיומנות המשנית, בחירת Top N, משויכת למשפחה 6 — דירוג ובחירת רשומות, תת־נושא 6.1 — בחירת רשומות מכלל האוכלוסייה.

<a id="ex-02"></a>

## תרגיל 02 — אגרגציה על חישוב אריתמטי ברמת השורה

DataLemur · Pharmacy Analytics (Part 2)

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

## תרגיל 03 — עיגול ועיצוב מדד מספרי לתצוגה

DataLemur · Pharmacy Analytics (Part 3)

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
