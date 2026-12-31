# חוברת התרגול והדפוסים · סבב 2

[פרוטוקול התיעוד](README.md) · [צ׳יט שיט](SQL-CHEATSHEET.md) · [מפתח המשפחות](../README.md)

**נקודת המשך** · תרגיל 02, השאלה ה־20 ברצף הכולל. אין תרגיל פתוח.

**בקרת תוכן** · הבדיקה הראשונה תתבצע לאחר תרגיל 05.

## מפתח נושאי

| נושא מקצועי | תרגיל |
|---|---|
| חישובים אריתמטיים ברמת השורה | [01 — Pharmacy Analytics (Part 1)](#ex-01) |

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

[צ׳יט שיט — חישוב אריתמטי](SQL-CHEATSHEET.md#row-arithmetic) · [בחירת Top N](SQL-CHEATSHEET.md#top-n-row-metric)

### פתרון SQL

```sql
SELECT
    drug,
    total_sales - cogs AS total_profit
FROM pharmacy_sales
ORDER BY total_profit DESC
LIMIT 3;
```

**אימות:** פתרון שקול באמצעות `ORDER BY 2 DESC` התקבל באתר לפי דיווח הלומד. התחביר המוצג מתאים גם ל-GoogleSQL; לא הורץ ב-BigQuery.

### שיוך למאגר הקיים

הנושא המרכזי, חישובים אריתמטיים ברמת השורה, אינו משפחה קיימת במאגר. המיומנות המשנית, בחירת Top N, משויכת למשפחה 6 — דירוג ובחירת רשומות, תת־נושא 6.1 — בחירת רשומות מכלל האוכלוסייה.
