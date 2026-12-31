# חוברת התרגול והדפוסים · סבב 2

[פרוטוקול התיעוד](README.md) · [צ׳יט שיט](SQL-CHEATSHEET.md) · [מפתח המשפחות](../README.md)

**נקודת המשך** · תרגיל 02, השאלה ה־20 ברצף הכולל. אין תרגיל פתוח.

**בקרת תוכן** · הבדיקה הראשונה תתבצע לאחר תרגיל 05.

## מפתח לפי משפחה ותת־נושא

| משפחה | תת־נושא | דפוס מקצועי וקישור לתרגיל | שיוך נוסף |
|---|---|---|---|

| 6 | 6.1 | [בחירת שלוש התרופות בעלות הרווח הגבוה ביותר לפי חישוב ברמת השורה](#ex-01) | 6.5 |

<!-- הוספת תרגילים לפי עשרת רכיבי הפרוטוקול. שומרים את המספר הקבוע וממקמים לפי הנושא. -->

# משפחה 6 — דירוג ובחירת רשומות
## 6.1 — בחירת רשומות מכלל האוכלוסייה
<a id="ex-01"></a>

### בחירת שלוש התרופות בעלות הרווח הגבוה ביותר לפי חישוב ברמת השורה
**תרגיל 01 | [Pharmacy Analytics (Part 1)](https://datalemur.com/questions/top-profitable-drugs) | DataLemur | קושי לא אומת**

**2. השאלה באנגלית (נוסח הלומד)**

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

**3. עקרון הזיהוי:** בחירת N רשומות מכלל הטבלה לפי מדד שניתן לחשב ישירות משתי עמודות באותה שורה. אין צורך בשינוי רמת הפירוט או בחישוב ביניים נפרד.

**4. שאלת הזיהוי:** האם המדד שלפיו בוחרים את N הרשומות ניתן לחישוב ישירות בכל שורה, והאם הבחירה היא מכלל הטבלה ולא מכל קבוצה?

**5. ניתוח הרמזים**

| ביטוי | משמעות עסקית | השלכה |
|---|---|---|
| top 3 most profitable drugs | שלוש התרופות הרווחיות ביותר | ORDER BY DESC, LIMIT 3 |
| Total Profit = Total Sales - Cost of Goods Sold | רווח כספי, לא שיעור רווח | total_sales - cogs |
| no ties | אין שוויון ברווחים | אין צורך במנגנון הכרעה בשוויון |
| highest to lowest | סדר יורד | DESC |
| each drug ... one manufacturer | יצרן יחיד לתרופה | אין דרישה לקיבוץ לפי יצרן; אין בכך לבדו הוכחת ייחודיות שורה |

**6. ניתוח החישובים:** מקור: שורת מוצר עם מכירות ועלות כוללות. החישוב הוא חיסור ברמת השורה. אין שלב ביניים נפרד. פלט: שורה לכל אחת משלוש התרופות הנבחרות. הפתרון מניח שורה אחת לכל תרופה כפי שמשתמע מהדוגמה ומהפתרון שהתקבל; אם קיימות שורות מרובות לתרופה נדרש לבחון קיבוץ.

**7. ניתוח התנאים**

| תנאי | תפקיד | מועד | מימוש |
|---|---|---|---|
| שלוש התרופות המובילות | הגבלת פלט, לא סינון שורות לפי ערך | אחרי המיון | LIMIT 3 |
| אין שוויון | הנחת מקור | בעת בחירת הרשומות | אין צורך בתנאי נוסף |

אין WHERE, HAVING, JOIN או תנאי בתוך מדד. אין דרישה להוציא תרופות מפסידות.

**8. תבנית הפתרון (PostgreSQL ו-GoogleSQL)**

```sql
SELECT entity, metric_a - metric_b AS calculated_metric
FROM source_table
ORDER BY calculated_metric DESC
LIMIT 3;
```

מחשבים את המדד, ממיינים לפיו ומגבילים את הפלט. [צ׳יט שיט — בחירת N רשומות לפי מדד מחושב](SQL-CHEATSHEET.md#top-n-row-metric).

**9. פתרון מלא — ניסיון הלומד שהתקבל באתר**

```sql
SELECT drug, total_sales-cogs  as total_profit FROM pharmacy_sales
order by 2 DESC
limit 3
```

פתרון עיון קריא עם שם המדד במקום מיקום העמודה:

```sql
SELECT drug, total_sales - cogs AS total_profit
FROM pharmacy_sales
ORDER BY total_profit DESC
LIMIT 3;
```

בדיקת קצה: Burkhart מניבה 77810.27 ולכן אינה בשלישייה. אם יש פחות משלוש רשומות יוחזרו כולן. ערכי NULL אינם מוגדרים בשאלה; במציאות יש לקבוע מדיניות מפורשת.

**10. תהליך הפתרון האישי ודגשים לחזרה:** הלומד ביקש לפתור לבד, העלה השערה שנדרש CTE ושאל אם היא נכונה. נשאל מה יחושב בתוכו ומה בשאילתה החיצונית, ולאחר מכן קיבל רמז מפורש ש-CTE אפשרי אך אינו הכרחי. כתב בעצמו את השאילתה לעיל ללא CTE. לא נצפתה טעות תחביר או לוגיקה בשאילתה. הלקח: חישוב מדד ומיון לפיו אינם מחייבים CTE; בדוק אם נדרש שלב ביניים אמיתי. שימוש ב-CTE כאן אפשרי אך מיותר.

**מידת סיוע:** רמז לגבי נחיצות CTE; הקוד נכתב עצמאית.
**בסיס אימות:** הלומד דיווח Accepted ב-DataLemur; לא בוצעה הרצה עצמאית ב-BigQuery.
