# משפחה 1 — אגרגציות | פתרונות לעיון

47 פתרונות ראשיים ו־20 חלופות ב־GoogleSQL. המספור כאן תואם למסמך השאלות המעודכן. אפשר לחפש לפי השם או המספר.

## איך לקרוא את הפתרונות

תחילה נסו להגדיר מי מופיע בתוצאה ומה צריך לחשב לכל אחד. כשמופיע שלב ביניים, קראו את הטבלה שלפני הקוד ובדקו מה מייצגת כל שורה. בשאילתה עם CTE אפשר להחליף זמנית את השאילתה הסופית בשליפה מתוך ה־CTE ולבדוק את הנתונים לפני החישוב הבא.

שאילתת משנה ב־FROM ו־CTE יכולים לתאר אותה טבלת ביניים. הראשון נוח לחישוב מקומי קצר, והשני מאפשר לתת שם לכל שלב. בשאלה 25 מוצגות שתי האפשרויות. אין כאן הנחה לגבי מהירות הביצוע שלהן.

כל התאריכים לפי UTC. הדוגמאות המספריות הן מקרי בדיקה. הקוד עבר בדיקת תחביר מקומית ובדיקות לוגיות לאחר המרה ל־DuckDB. טרם הורץ ב־BigQuery.

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 1.1 — אגרגציות בסיסיות](#section-1-1) · שאלות 1, 2, 3, 39
- [תת־פרק 1.2 — אגרגציות מקובצות](#section-1-2) · שאלות 4, 5, 26, 6, 7
- [תת־פרק 1.3 — סינון רשומות וקבוצות](#section-1-3) · שאלות 8, 9, 41
- [תת־פרק 1.4 — אגרגציות מותנות](#section-1-4) · שאלות 10, 11, 12, 13, 14, 15, 16, 17
- [תת־פרק 1.5 — אגרגציות וחיבור טבלאות](#section-1-5) · שאלות 18, 19, 20, 21, 22, 23, 24
- [תת־פרק 1.6 — אגרגציה על אגרגציה עם תוצאה כללית](#section-1-6) · שאלות 27, 25, 40, 30, 44
- [תת־פרק 1.7 — אגרגציה על אגרגציה עם קיבוץ נוסף](#section-1-7) · שאלות 47, 28, 43, 29, 31, 32
- [תת־פרק 1.8 — אגרגציה מקדימה לפני חיבור](#section-1-8) · שאלות 33, 38, 34
- [תת־פרק 1.9 — שילוב חישובים בלתי תלויים](#section-1-9) · שאלות 35, 36, 37
- [תת־פרק 1.10 — תרגול מסכם והפניות למשפחה 4](#section-1-10) · שאלות 46, 42, 45

<a id="section-1-1"></a>

## תת־פרק 1.1 — אגרגציות בסיסיות

**מטרת הלימוד** · לבחור בין ספירת הזמנות, ספירת קונים שונים וחישוב סכום וממוצע.

[לתוכן העניינים](#sections) · [1.1](#q1) · [1.2](#q2) · [1.3](#q3) · [1.39](#q39)

<a id="q1"></a>

### שאלה 1.1 — היקף הזמנות

> כמה הזמנות הושלמו בשנת 2025?

**דפוס מרכזי:** אגרגציה רגילה.

**מיומנויות נלוות:** סינון תאריך.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `order_id`, `order_date` |
| פלט | כלל התקופה | `order_count` |

```sql
SELECT COUNT(*) AS order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** סופרים הזמנות, לא לקוחות. אין צורך בקיבוץ.

<a id="q2"></a>

### שאלה 1.2 — הכנסה שנתית ושווי הזמנה ממוצע

> מהי ההכנסה הכוללת מהזמנות שהושלמו בשנת 2025, ומהו סכום ההזמנה הממוצע באותה שנה?

**דפוס מרכזי:** אגרגציה רגילה.

**מיומנויות נלוות:** SUM, AVG, סינון תאריך, כמה מדדים במקביל.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount`, `order_date` |
| פלט | כלל התקופה | `revenue`, `avg_order_amount` |

```sql
SELECT SUM(amount) AS revenue,
  AVG(amount) AS avg_order_amount
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** שני המדדים מחושבים במקביל על אותה אוכלוסיית הזמנות. בכל מדד משתמשים בסכום שכבר קיים ברמת ההזמנה. הממוצע הוא להזמנה ולא ללקוח; אין צורך בקיבוץ או בחישוב מקדים.

**לעיון נוסף** · אם נדרש גם סכום ההזמנה הגבוה ביותר, אפשר לצרף `MAX(amount)` באותה שורה.

<a id="q3"></a>

### שאלה 1.3 — מספר קונים

> כמה לקוחות שונים ביצעו לפחות הזמנה אחת בשנת 2025?

**דפוס מרכזי:** אגרגציה רגילה.

**מיומנויות נלוות:** COUNT DISTINCT.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `customer_id` |
| פלט | כלל התקופה | `buyer_count` |

```sql
SELECT COUNT(DISTINCT customer_id) AS buyer_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** מזהה הלקוח קיים בשורה; ייחודיות אינה מחייבת אגרגציה מקוננת.

<a id="q39"></a>

**חיזוק לבחירה**

### שאלה 1.39 — היקף רכישות יקרות

> כמה הזמנות בשנת 2025 היו בסכום של לפחות 2,000?

**דפוס מרכזי:** אגרגציה רגילה.

**מיומנויות נלוות:** WHERE, COUNT.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount`, `order_date` |
| פלט | כלל התקופה | `order_count` |

```sql
SELECT COUNT(*) AS order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  AND amount >= 2000;
```

**דגשים:** COUNTIF הוא חלופה תקינה; תנאי על שורה בודדת אינו יוצר שלב אגרגציה נוסף.

<a id="section-1-2"></a>

## תת־פרק 1.2 — אגרגציות מקובצות

**מטרת הלימוד** · לקבוע מה מייצגת שורת תוצאה ואילו רשומות תורמות לכל קבוצה. ב־1.26 לקוח וחודש יחד מזהים שורה אחת.

[לתוכן העניינים](#sections) · [1.4](#q4) · [1.5](#q5) · [1.26](#q26) · [1.6](#q6) · [1.7](#q7)

<a id="q4"></a>

### שאלה 1.4 — פעילות לקוחות

> לכל לקוח שקנה בשנת 2025, הצג את מספר ההזמנות שלו.

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** GROUP BY.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `customer_id` |
| פלט | לקוח | `customer_id`, `order_count` |

```sql
SELECT customer_id, COUNT(*) AS order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id;
```

**דגשים:** מבקשים שורה ללקוח, לא מספר לקוחות.

<a id="q5"></a>

### שאלה 1.5 — הכנסות חודשיות

> לכל חודש שבו היו הזמנות בשנת 2025, הצג את ההכנסה הכוללת.

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** DATE_TRUNC.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `order_date`, `amount` |
| פלט | חודש | `month`, `revenue` |

```sql
SELECT DATE_TRUNC(order_date, MONTH) AS month, SUM(amount) AS revenue
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY month;
```

**דגשים:** אין דרישה להשלים חודשים ללא הזמנות.

<a id="q26"></a>

### שאלה 1.26 — פעילות חודשית לפי לקוח

> לכל לקוח ולכל חודש שבו ביצע הזמנות בשנת 2025, הצג את מזהה הלקוח, החודש, מספר ההזמנות וסך ההוצאה.

**שני מפתחות קיבוץ**

שורת הפלט מייצגת צירוף פעיל של לקוח וחודש. יש לכלול את שניהם בקיבוץ אחד.

| מה מייצגת שורה | עמודות עיקריות |
|---|---|
| הזמנה ב־2025 | `order_id, customer_id, order_date, amount` |
| לקוח בחודש פעיל | `customer_id, order_month, order_count, total_spend` |

**פתרון ראשי**

```sql
SELECT customer_id,
       DATE_TRUNC(order_date, MONTH) AS order_month,
       COUNT(*) AS order_count,
       SUM(amount) AS total_spend
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id, order_month;
```

**פתרון חלופי**

```sql
SELECT customer_id,
       DATE(EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date), 1) AS order_month,
       COUNT(*) AS order_count,
       SUM(amount) AS total_spend
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id, order_month;
```

**בחירת דרך** · החלופה בונה במפורש תאריך של היום הראשון בחודש. DATE_TRUNC קצר יותר. בשתיהן נשמרת גם השנה. אין צורך בשני שלבי סיכום.

**בדיקה ידנית** · לקוח עם שתי הזמנות בינואר ואחת בפברואר מקבל שתי שורות ובהן 2 ו־1. סכום הספירות בכל השורות צריך להשתוות לשאלה 1.

<a id="q6"></a>

**חיזוק לבחירה**

### שאלה 1.6 — פרופיל רכישות

> לכל קונה בשנת 2025, הצג מספר הזמנות, סכום הוצאה כולל וסכום הזמנה ממוצע.

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** כמה מדדים באותו קיבוץ.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `customer_id`, `amount` |
| פלט | לקוח | `customer_id`, `order_count`, `total_spend`, `avg_order_amount` |

```sql
SELECT customer_id, COUNT(*) AS order_count,
  SUM(amount) AS total_spend, AVG(amount) AS avg_order_amount
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id;
```

**דגשים:** שלוש אגרגציות מקבילות, ללא תלות ביניהן.

<a id="q7"></a>

**חיזוק לבחירה**

### שאלה 1.7 — כמות יחידות לפי מוצר

> לכל מוצר שנמכר לאורך כל התקופה, כמה יחידות נמכרו ממנו?

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** גרעין פריט, SUM.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | שורת פריט | `product_id`, `quantity` |
| פלט | מוצר | `product_id`, `units` |

```sql
SELECT product_id, SUM(quantity) AS units
FROM `interview_shop_clean.order_items`
GROUP BY product_id;
```

**דגשים:** COUNT של שורות פריט אינו מספר יחידות.

**לעיון נוסף** · לצורך בדיקה, אם שורת פריט מכילה 3 יחידות ב־50 ליחידה, ערכה לפני הנחות הוא 150. לסכום לפני הנחות מחשבים `SUM(quantity * unit_price)` כדי לשמר את המחיר של כל שורה.

<a id="section-1-3"></a>

## תת־פרק 1.3 — סינון רשומות וקבוצות

**מטרת הלימוד** · להבדיל בין תנאי על הזמנה בודדת לתנאי על פעילות מצטברת של לקוח.

[לתוכן העניינים](#sections) · [1.8](#q8) · [1.9](#q9) · [1.41](#q41)

<a id="q8"></a>

### שאלה 1.8 — רשימת קונים חוזרים

> הצג את מזהי הלקוחות שביצעו לפחות ארבע הזמנות בשנת 2025 ואת מספר ההזמנות של כל אחד.

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** HAVING.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `customer_id` |
| פלט | לקוח | `customer_id`, `order_count — רק קבוצות מתאימות` |

```sql
SELECT customer_id, COUNT(*) AS order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id
HAVING COUNT(*) >= 4;
```

**דגשים:** סינון קבוצות אינו לבדו אגרגציה שנייה; בניגוד לשאלה 25, אין ספירה של הקבוצות.

<a id="q9"></a>

**חיזוק לבחירה**

### שאלה 1.9 — קונים פעילים בעלי הוצאה גבוהה

> הצג את מזהה הלקוח, מספר ההזמנות וסך ההוצאה בשנת 2025, עבור לקוחות שביצעו לפחות ארבע הזמנות והוציאו לפחות 5,000 באותה שנה.

**דפוס מרכזי:** אגרגציה מקובצת + סינון קבוצות לפי שני מדדים.

**מיומנויות נלוות:** GROUP BY, COUNT, SUM, HAVING, AND.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר סינון התקופה | הזמנה | `customer_id`, `amount`, `order_date` |
| סיכום לקוח | לקוח | `customer_id`, `order_count`, `total_spend` |
| פלט לאחר סינון קבוצות | לקוח העומד בשני התנאים | `customer_id`, `order_count`, `total_spend` |

```sql
SELECT customer_id, COUNT(*) AS order_count,
  SUM(amount) AS total_spend
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id
HAVING COUNT(*) >= 4 AND SUM(amount) >= 5000;
```

**דגשים:** מסננים את התקופה ברמת הזמנה לפני האגרגציה. שני הספים נבדקים ברמת הלקוח אחרי הקיבוץ והם חייבים להתקיים יחד. התוצאה היא רשימת לקוחות עם המדדים שלהם, לא ספירה של הלקוחות שנותרו; לכן אין צורך באגרגציה נוספת.

<a id="q41"></a>

**חיזוק לבחירה**

### שאלה 1.41 — לקוחות עם שלוש הזמנות גדולות לפחות

> לכל לקוח שביצע בשנת 2025 לפחות שלוש הזמנות בסכום של 1,000 ומעלה כל אחת, הצג את מזהה הלקוח, מספר ההזמנות הגדולות וסכומן הכולל.

**סינון רשומות לפני סינון קבוצות**

רק הזמנות גדולות משתתפות גם בספירה וגם בסכום. לאחר בחירתן אפשר לבדוק כמה נותרו לכל קונה.

| מה מייצגת שורה | עמודות עיקריות |
|---|---|
| הזמנה גדולה ב־2025 | `customer_id, amount` |
| לקוח עם שלוש הזמנות גדולות לפחות | `customer_id, large_order_count, large_order_amount` |

**פתרון ראשי**

```sql
SELECT customer_id, COUNT(*) AS large_order_count,
       SUM(amount) AS large_order_amount
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  AND amount >= 1000
GROUP BY customer_id
HAVING COUNT(*) >= 3;
```

**פתרון חלופי**

```sql
SELECT customer_id,
       COUNTIF(amount >= 1000) AS large_order_count,
       SUM(CASE WHEN amount >= 1000 THEN amount ELSE 0 END) AS large_order_amount
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id
HAVING COUNTIF(amount >= 1000) >= 3;
```

**בחירת דרך** · הפתרון הראשון מצמצם את הקלט מוקדם. החלופה שומרת את כל הזמנות השנה ומתאימה גם אם מוסיפים את מספר כלל ההזמנות, כמו בשאלה 17.

**בדיקה ידנית** · בסכומים 100, 1,000, 1,200 ו־1,800 התשובה היא 3 ו־4,000. בשאלה 17 אותו לקוח מציג 4 הזמנות בסך הכול ו־3 גדולות.

<a id="section-1-4"></a>

## תת־פרק 1.4 — אגרגציות מותנות

**מטרת הלימוד** · לחשב כמה מדדים מאותן רשומות ולהחליט מתי ערך חסר צריך להישאר מחוץ לממוצע.

[לתוכן העניינים](#sections) · [1.10](#q10) · [1.11](#q11) · [1.12](#q12) · [1.13](#q13) · [1.14](#q14) · [1.15](#q15) · [1.16](#q16) · [1.17](#q17)

<a id="q10"></a>

### שאלה 1.10 — התפלגות סכומי הזמנות

> כמה הזמנות בשנת 2025 היו בסכום של 1,000 ומעלה וכמה היו בסכום נמוך מ־1,000? החזר את שני המספרים בשורה אחת.

**דפוס מרכזי:** אגרגציה מותנית.

**מיומנויות נלוות:** COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount` |
| פלט | כלל התקופה | `large_orders`, `small_orders` |

```sql
SELECT COUNTIF(amount >= 1000) AS large_orders,
  COUNTIF(amount < 1000) AS small_orders
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** התנאי נבדק בכל הזמנה; אין לקבץ לקוחות.

<a id="q11"></a>

### שאלה 1.11 — קונים לפי סכום הזמנה

> בשנת 2025, כמה לקוחות שונים ביצעו לפחות הזמנה אחת בסכום של 1,000 ומעלה, וכמה לקוחות שונים ביצעו לפחות הזמנה אחת בסכום נמוך מ־1,000? החזר שורה אחת. לקוח יכול להיכלל בשני המדדים.

**דפוס מרכזי:** אגרגציה מותנית ללא קיבוץ — ספירת ערכים ייחודיים.

**מיומנויות נלוות:** COUNT DISTINCT, CASE WHEN, NULL.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר סינון התקופה | הזמנה | `customer_id`, `amount`, `order_date` |
| קלט למדדים (ביטויים ברמת שורה) | הזמנה | מזהה לקוח מתאים לכל תנאי, או NULL |
| פלט | כלל התקופה | `large_order_buyers`, `small_order_buyers` |

```sql
SELECT COUNT(DISTINCT CASE WHEN amount >= 1000 THEN customer_id END)
    AS large_order_buyers,
  COUNT(DISTINCT CASE WHEN amount < 1000 THEN customer_id END)
    AS small_order_buyers
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** הביטוי המותנה מחזיר מזהה לקוח רק עבור הזמנה שעומדת בתנאי, ואחרת NULL. COUNT DISTINCT מתעלם מ־NULL וסופר כל מזהה פעם אחת בכל מדד. שני המדדים אינם אוכלוסיות זרות בהכרח: לקוח שביצע הזמנות בשתי המדרגות יכול להיספר בשתיהן. התנאי חל על סכום הזמנה בודדת, לא על סך ההוצאה ללקוח; אין צורך בקיבוץ מקדים.

<a id="q12"></a>

### שאלה 1.12 — הכנסות לפי סכום הזמנה

> מהי ההכנסה הכוללת בשנת 2025 מהזמנות בסכום של 1,000 ומעלה, ומהי ההכנסה מהזמנות בסכום נמוך מ־1,000? החזר את שני הסכומים בשורה אחת.

**דפוס מרכזי:** אגרגציה מותנית ללא קיבוץ — סכימה מותנית.

**מיומנויות נלוות:** SUM, CASE WHEN, סינון תאריך.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount`, `order_date` |
| קלט למדדים (ביטויים ברמת שורה) | הזמנה | סכום ההזמנה אם היא עומדת בתנאי, ואפס אחרת |
| פלט | כלל התקופה | `large_revenue`, `small_revenue` |

```sql
SELECT SUM(CASE WHEN amount >= 1000 THEN amount ELSE 0 END) AS large_revenue,
  SUM(CASE WHEN amount < 1000 THEN amount ELSE 0 END) AS small_revenue
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** בספירה מותנית סופרים את ההזמנות שעומדות בתנאי; בסכימה מותנית סוכמים את סכומי ההזמנות שעומדות בתנאי. שני המדדים מחושבים במקביל על הזמנות 2025, ולא נדרש קיבוץ או חישוב מקדים.

<a id="q13"></a>

### שאלה 1.13 — שווי לפי מדרגת הזמנה

> מהו סכום ההזמנה הממוצע בשנת 2025 בנפרד להזמנות בסכום 1,000 ומעלה ולהזמנות קטנות יותר? החזר שורה אחת; בהיעדר הזמנות במדרגה הממוצע חסר.

**דפוס מרכזי:** אגרגציה מותנית.

**מיומנויות נלוות:** AVG, IF, NULL.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount` |
| פלט | כלל התקופה | `avg_large`, `avg_small` |

```sql
SELECT AVG(IF(amount >= 1000, amount, NULL)) AS avg_large,
  AVG(IF(amount < 1000, amount, NULL)) AS avg_small
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** AVG מתעלמת מ־NULL, ולכן הזמנה שאינה עומדת בתנאי אינה משתתפת בממוצע. אפס במקום NULL היה מכניס הזמנות לא רלוונטיות למכנה. אם אין הזמנות מתאימות, הממוצע נשאר NULL.

<a id="q14"></a>

**חיזוק לבחירה**

### שאלה 1.14 — שיעור הזמנות גדולות

> איזה אחוז מההזמנות בשנת 2025 היו בסכום של 1,000 ומעלה?

**דפוס מרכזי:** אגרגציה מותנית.

**מיומנויות נלוות:** COUNTIF, SAFE_DIVIDE.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `amount` |
| פלט | כלל התקופה | `large_pct` |

```sql
SELECT 100 * SAFE_DIVIDE(COUNTIF(amount >= 1000), COUNT(*)) AS large_pct
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01';
```

**דגשים:** המונה והמכנה מחושבים על אותה אוכלוסייה, במקביל; אין אגרגציה על אגרגציה.

<a id="q15"></a>

**חיזוק לבחירה**

### שאלה 1.15 — מדרגות הזמנה חודשיות

> לכל חודש שבו היו הזמנות בשנת 2025, הצג את מספר ההזמנות בסכום 1,000 ומעלה ואת מספר ההזמנות בסכום נמוך יותר.

**דפוס מרכזי:** אגרגציה מקובצת ומותנית.

**מיומנויות נלוות:** DATE_TRUNC, COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | הזמנה | `order_date`, `amount` |
| פלט | חודש | `month`, `large_orders`, `small_orders` |

```sql
SELECT DATE_TRUNC(order_date, MONTH) AS month,
  COUNTIF(amount >= 1000) AS large_orders,
  COUNTIF(amount < 1000) AS small_orders
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY month;
```

**דגשים:** מקבצים לפי חודש ובודקים את הסכום בכל הזמנה.

<a id="q16"></a>

**חיזוק לבחירה**

### שאלה 1.16 — תוצאות ניסיונות תשלום

> לכל לקוח שניסה לשלם בשנת 2025, הצג כמה ניסיונות תשלום הצליחו וכמה נכשלו.

**דפוס מרכזי:** אגרגציה מקובצת ומותנית.

**מיומנויות נלוות:** COUNTIF, TIMESTAMP.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | ניסיון תשלום | `customer_id`, `status`, `attempted_at` |
| פלט | לקוח | `customer_id`, `successes`, `failures` |

```sql
SELECT customer_id, COUNTIF(status = 'success') AS successes,
  COUNTIF(status = 'failed') AS failures
FROM `interview_shop_clean.payments`
WHERE attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00' AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY customer_id;
```

**דגשים:** סופרים ניסיונות גם אם order_id חסר.

**לעיון נוסף** · נסו להשוות `COUNT(*)` ל־`COUNT(order_id)` על אותן שורות. ניסיון כושל ללא הזמנה נספר רק בראשון. גם בשאלה 37 חשוב לספור את הניסיון עצמו.

<a id="q17"></a>

### שאלה 1.17 — קונים עם הזמנות גדולות

> הצג את מזהי הלקוחות שביצעו לפחות שלוש הזמנות בסכום של 1,000 ומעלה בשנת 2025. עבור כל לקוח כזה, הצג את מספר כל ההזמנות שביצע באותה שנה ואת מספר ההזמנות שלו בסכום של 1,000 ומעלה.

**דפוס מרכזי:** אגרגציה מקובצת ומותנית + סינון קבוצות לפי מדד מותנה.

**מיומנויות נלוות:** GROUP BY, COUNT, COUNTIF, HAVING, הבחנה בין סינון שורות לבין סינון קבוצות.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר סינון התקופה | הזמנה | `customer_id`, `amount`, `order_date` |
| סיכום לקוח | לקוח | `customer_id`, `order_count`, `large_order_count` |
| פלט לאחר סינון קבוצות | לקוח עם לפחות שלוש הזמנות גדולות | `customer_id`, `order_count`, `large_order_count` |

```sql
SELECT customer_id, COUNT(*) AS order_count,
  COUNTIF(amount >= 1000) AS large_order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY customer_id
HAVING COUNTIF(amount >= 1000) >= 3;
```

**דגשים:** סינון השנה באמצעות WHERE קובע אילו הזמנות משתתפות בחישוב. COUNTIF סופר את ההזמנות הגדולות בכל קבוצת לקוח בלי להוציא את יתר ההזמנות מהחישוב של COUNT(*). HAVING מסנן קבוצות לפי תוצאת הספירה המותנית. הוספת תנאי הסכום ל־WHERE הייתה גורמת למספר כלל ההזמנות להיות זהה למספר ההזמנות הגדולות, בניגוד לדרישה. אין צורך באגרגציה נוספת: התוצאה נשארת ברמת לקוח.

**הקשר לתרגול:** בשאלות 8–9 סיננו קבוצות לפי מדדים רגילים; בשאלות 10–16 למדנו לחשב מדדים מותנים. כאן משלבים את שתי המיומנויות באותה רמת פירוט.

**לעיון נוסף** · בשאלה 41 תצטרכו להכריע מחדש אילו הזמנות משתתפות בכל מדד. בדקו אם אפשר להסיר את ההזמנות הקטנות בלי לפגוע באף עמודה.

<a id="section-1-5"></a>

## תת־פרק 1.5 — אגרגציות וחיבור טבלאות

**מטרת הלימוד** · לזהות מה משוכפל בחיבור ולהבחין בין ספירת מזהים שונים, שחזור סכום קבוע וסכימת יחידות.

[לתוכן העניינים](#sections) · [1.18](#q18) · [1.19](#q19) · [1.20](#q20) · [1.21](#q21) · [1.22](#q22) · [1.23](#q23) · [1.24](#q24)

<a id="q18"></a>

### שאלה 1.18 — הכנסה לפי ערוץ

> לכל ערוץ גיוס שבו היו הזמנות בשנת 2025, הצג את ההכנסה הכוללת.

**דפוס מרכזי:** אגרגציה מקובצת.

**מיומנויות נלוות:** JOIN רבים־לאחד.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר חיבור | הזמנה | `channel`, `amount` |
| פלט | ערוץ | `channel`, `revenue` |

```sql
SELECT c.channel, SUM(o.amount) AS revenue
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.customers` AS c USING (customer_id)
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY c.channel;
```

**דגשים:** JOIN כשלעצמו אינו אגרגציה נוספת.

<a id="q19"></a>

### שאלה 1.19 — יחידות שנרכשו לפי לקוח

> לכל לקוח, כמה יחידות מוצרים רכש בהזמנות שהושלמו בשנת 2025? כלול רק לקוחות שהזמינו לפחות פריט אחד באותה שנה.

**דפוס מרכזי:** אגרגציה מקובצת לאחר JOIN היוצר התנפחות שאינה פוגעת במדד.

**מיומנויות נלוות:** 1:N, גרעין שורת פריט, SUM.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| לאחר חיבור | שורת פריט בהזמנה | `order_id`, `customer_id`, `quantity` |
| פלט | לקוח | `customer_id`, `units` |

```sql
SELECT o.customer_id, SUM(i.quantity) AS units
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.order_items` AS i USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**דגשים:** בטבלת orders שורה אחת להזמנה; בחיבור לפריטים היא משוכפלת כמספר שורות הפריט. אולם quantity שייך לצד הרבים, וכל שורת פריט נשארת מופע אחד אם order_id ייחודי ב־orders. לכן SUM(quantity) תקין ללא קיבוץ מקדים. בהמחשה: הזמנה עם שתי שורות פריט בכמויות 2 ו־3 תורמת 5 יחידות, ולא שתי הזמנות.

<a id="q20"></a>

### שאלה 1.20 — מספר הזמנות המכילות פריטים

> לכל לקוח, כמה הזמנות שונות שהושלמו בשנת 2025 הכילו לפחות שורת פריט אחת? כלול רק לקוחות עם הזמנות כאלה.

**דפוס מרכזי:** אגרגציה מקובצת עם ספירה ייחודית לאחר JOIN.

**מיומנויות נלוות:** COUNT DISTINCT, 1:N.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| לאחר חיבור | שורת פריט בהזמנה | `order_id`, `customer_id` |
| פלט | לקוח | `customer_id`, `order_count` |

```sql
SELECT o.customer_id, COUNT(DISTINCT o.order_id) AS order_count
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.order_items` AS i USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**דגשים:** סופרים הזמנות ולא שורות פריט. COUNT(*) או COUNT(o.order_id) היו סופרים כל מופע של הזמנה לאחר החיבור. COUNT DISTINCT מבטל את שכפול המזהה בלי לשנות את גרעין החיבור. לדוגמה, הזמנה 101 עם שני פריטים והזמנה 102 עם פריט אחד יניבו שלוש שורות, אך שתי הזמנות ייחודיות. גם סינון לפי קיום פריט ללא JOIN הוא פתרון תקין; כאן מתרגלים ספירה ייחודית לאחר חיבור.

<a id="q21"></a>

### שאלה 1.21 — סכום הזמנה וכמות יחידות

> לכל הזמנה שהושלמה בשנת 2025 ומכילה לפחות שורת פריט אחת, הצג את סכום ההזמנה ואת מספר היחידות שנרכשו בה.

**דפוס מרכזי:** אגרגציה ברמת הזמנה לאחר JOIN — שחזור ערך קבוע.

**מיומנויות נלוות:** MAX או MIN על מדד קבוע בקבוצה, SUM.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| לאחר חיבור | שורת פריט בהזמנה | `order_id`, `amount`, `quantity` |
| פלט | הזמנה | `order_id`, `order_revenue`, `units` |

```sql
SELECT o.order_id, MAX(o.amount) AS order_revenue,
  SUM(i.quantity) AS units
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.order_items` AS i USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.order_id;
```

**דגשים:** amount שייך להזמנה ולכן ערכו זהה בכל שורות הפריט של אותה הזמנה. MAX או MIN מחזירים את הערך הקבוע בקבוצת order_id, ואילו SUM(quantity) סוכם את כל היחידות. לדוגמה, אם סכום הזמנה הוא 100 וכמויות הפריטים הן 2 ו־3, הפלט הוא 100 ו־5; SUM(amount) היה מחזיר 200. MAX אינו פתרון לסכום הכנסות ברמת לקוח, שבה עשויות להיות כמה הזמנות בסכומים שונים. לפני שימוש בכלל הזה צריך לוודא שהערך באמת קבוע בקבוצה.

<a id="q22"></a>

**חיזוק לבחירה**

### שאלה 1.22 — הזמנות לפי ערוץ גיוס

> לכל ערוץ גיוס שבו היו הזמנות בשנת 2025, כמה הזמנות היו בסכום 1,000 ומעלה וכמה בסכום נמוך יותר?

**דפוס מרכזי:** אגרגציה מקובצת ומותנית.

**מיומנויות נלוות:** JOIN רבים־לאחד, COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר חיבור | הזמנה | `channel`, `amount` |
| פלט | ערוץ | `channel`, `large_orders`, `small_orders` |

```sql
SELECT c.channel, COUNTIF(o.amount >= 1000) AS large_orders,
  COUNTIF(o.amount < 1000) AS small_orders
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.customers` AS c USING (customer_id)
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY c.channel;
```

**דגשים:** החיבור ללקוחות מצמיד ערוץ ללא הכפלת הזמנות.

<a id="q23"></a>

**חיזוק לבחירה**

### שאלה 1.23 — יחידות לפי קטגוריה

> לכל קטגוריית מוצר שנמכרה לאורך כל התקופה, הצג כמה יחידות נמכרו בפריטי הזמנה בכמות של שלוש יחידות ומעלה, וכמה יחידות נמכרו בפריטים בכמות קטנה יותר. הכמות נבדקת לכל פריט בנפרד, לא לכל ההזמנה.

**דפוס מרכזי:** אגרגציה מקובצת ומותנית.

**מיומנויות נלוות:** JOIN רבים־לאחד, SUM IF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור לאחר חיבור | שורת פריט | `category`, `quantity` |
| פלט | קטגוריה | `category`, `bulk_units`, `other_units` |

```sql
SELECT p.category, SUM(IF(i.quantity >= 3, i.quantity, 0)) AS bulk_units,
  SUM(IF(i.quantity < 3, i.quantity, 0)) AS other_units
FROM `interview_shop_clean.order_items` AS i
JOIN `interview_shop_clean.products` AS p USING (product_id)
GROUP BY p.category;
```

**דגשים:** מדרגת הכמות מתייחסת לשורת הפריט ולא לסך מכירות המוצר.

<a id="q24"></a>

### שאלה 1.24 — הזמנות לפי מחיר יחידה

> לכל לקוח שקנה בשנת 2025, כמה הזמנות כללו לפחות פריט אחד שמחירו ליחידה היה 100 ומעלה, וכמה כללו לפחות פריט אחד שמחירו ליחידה היה נמוך מ־100? הזמנה יכולה להיספר בשני המדדים.

**דפוס מרכזי:** ספירה ייחודית מותנית לאחר התנפחות.

**מיומנויות נלוות:** LEFT JOIN, COUNT DISTINCT, CASE WHEN, תנאי מצד הרבים ומזהה מצד האחד.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| הזמנות 2025 | הזמנה | `order_id`, `customer_id` |
| לאחר חיבור לפריטים | שורת פריט או הזמנה ללא פריטים | `customer_id`, `order_id`, `unit_price` |
| פלט | לקוח שקנה | `customer_id`, `high_price_orders`, `low_price_orders` |

```sql
SELECT o.customer_id,
  COUNT(DISTINCT CASE WHEN i.unit_price >= 100 THEN o.order_id END) AS high_price_orders,
  COUNT(DISTINCT CASE WHEN i.unit_price < 100 THEN o.order_id END) AS low_price_orders
FROM `interview_shop_clean.orders` AS o
LEFT JOIN `interview_shop_clean.order_items` AS i USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**דגשים:** תנאי המחיר נבדק בשורת הפריט, אבל סופרים הזמנות ולא פריטים. אותה הזמנה עשויה להופיע בכמה שורות מתאימות; DISTINCT על מזהה ההזמנה מונע ספירה כפולה בתוך כל מדד. הזמנה עם פריטים בשתי המדרגות נספרת בשני המדדים. LEFT JOIN שומר גם קונים שאין להזמנותיהם פירוט פריטים; תנאי המחיר נשאר בתוך המדדים.

**בדיקת נכונות:** כל ספירה בנפרד אינה יכולה לעלות על מספר ההזמנות השונות של הלקוח בשנת 2025; סכום שתי הספירות עשוי לעלות עליו בגלל החפיפה.

**הקשר לתרגול:** כמו בשאלה 20, סופרים מזהה הזמנה שהתשכפל; הפעם רק אם שורת הפריט עומדת בתנאי. אין צורך באגרגציה מקדימה.

**לעיון נוסף** · לקוח עם הזמנה ללא שורות פריט צריך להישאר עם שתי ספירות אפס. אם נדרש רק מדד המחיר הגבוה, אפשר להגביל את הפריטים בתנאי החיבור ולספור מזהי הזמנה תואמים מצד הפריטים. תנאי מחיר ב־WHERE ישמיט לקוחות ללא התאמה. כאשר נדרשים שני המדדים, שומרים את שתי מדרגות המחיר בחיבור.

<a id="section-1-6"></a>

## תת־פרק 1.6 — אגרגציה על אגרגציה עם תוצאה כללית

**מטרת הלימוד** · לחשב ערך לכל קונה ואז להחזיר מספר אחד או כמה מדדים בשורה אחת. ב־1.44 שורת הביניים מייצגת חודש.

[לתוכן העניינים](#sections) · [1.27](#q27) · [1.25](#q25) · [1.40](#q40) · [1.30](#q30) · [1.44](#q44)

<a id="q27"></a>

### שאלה 1.27 — הוצאה שנתית ממוצעת לקונה

> מהו ממוצע סך ההוצאה בשנת 2025 בקרב לקוחות שביצעו הזמנה באותה שנה?

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** CTE, SUM ואז AVG.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_totals | לקוח | `customer_id`, `total_spend` |
| פלט | כלל הקונים | `avg_customer_spend` |

**קריאת ה־CTE הראשון** · `WITH` נותן שם לתוצאת השאילתה שבתוך הסוגריים אחרי `AS`. הריצו תחילה את השאילתה הפנימית לבדה. ודאו שיש שורה אחת לכל קונה. אחר כך חשבו את הממוצע על עמודת הסכומים.

```sql
WITH customer_totals AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT AVG(total_spend) AS avg_customer_spend
FROM customer_totals;
```

**דגשים:** כל קונה מקבל משקל שווה. כאן אפשר גם SUM(amount)/COUNT(DISTINCT customer_id); הדפוס הלוגי נשמר.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT AVG(total_spend) AS avg_customer_spend
FROM (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
) AS customer_totals;
```

**בחירת כלי:** שאילתת משנה ב־FROM נוחה כאן משום שהתוצאה משמשת פעם אחת. CTE נותן שם ברור לרמת הלקוח ומקל לעקוב אחר שני שלבי החישוב.

<a id="q25"></a>

### שאלה 1.25 — קונים חוזרים

> כמה לקוחות ביצעו לפחות ארבע הזמנות בשנת 2025?

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** COUNT, קיבוץ, סינון תוצאה.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_counts | לקוח | `customer_id`, `order_count` |
| פלט | כלל הקונים | `buyer_count` |

```sql
WITH customer_counts AS (
  SELECT customer_id, COUNT(*) AS order_count
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT COUNTIF(order_count >= 4) AS buyer_count
FROM customer_counts;
```

**דגשים:** הקלט של הספירה הסופית הוא לקוח שמספר הזמנותיו כבר חושב.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT COUNT(*) AS buyer_count
FROM (
  SELECT customer_id
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
  HAVING COUNT(*) >= 4
) AS qualified_buyers;
```

**בחירת כלי:** כאן אפשר לסנן את הקבוצות כבר ב־HAVING ולספור את השורות שנותרו. ה־CTE המקורי נוח אם רוצים לשמור לכל לקוח גם את מספר ההזמנות; שתי החלופות מחזירות 0 אם אין קונים מתאימים.

<a id="q40"></a>

**חיזוק לבחירה**

### שאלה 1.40 — מספר קונים בעלי הוצאה גבוהה

> כמה קונים בשנת 2025 הוציאו במצטבר לפחות 2,000?

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** SUM, COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_totals | לקוח | `customer_id`, `total_spend` |
| פלט | כלל הקונים | `buyer_count` |

```sql
WITH customer_totals AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT COUNTIF(total_spend >= 2000) AS buyer_count
FROM customer_totals;
```

**דגשים:** אותו סף כמו בשאלה הקודמת, אבל יחידת הבדיקה היא לקוח.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT COUNT(*) AS buyer_count
FROM (
  SELECT customer_id
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
  HAVING SUM(amount) >= 2000
) AS qualified_buyers;
```

**בחירת כלי:** HAVING מסנן את הקונים לאחר סיכום הוצאותיהם. ה־CTE המקורי משאיר את כל הקונים עד הספירה ולכן נוח להרחבה למדדים נוספים; שתי החלופות מחזירות 0 כשאין קונים מתאימים.

<a id="q30"></a>

### שאלה 1.30 — פילוח קונים לפי הוצאה

> כמה קונים בשנת 2025 הוציאו במצטבר 5,000 ומעלה וכמה הוציאו פחות? החזר שורה אחת.

**דפוס מרכזי:** אגרגציה על אגרגציה + מותנית.

**מיומנויות נלוות:** SUM, COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_totals | לקוח | `customer_id`, `total_spend` |
| פלט | כלל הקונים | `high_buyers`, `low_buyers` |

```sql
WITH customer_totals AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT COUNTIF(total_spend >= 5000) AS high_buyers,
  COUNTIF(total_spend < 5000) AS low_buyers
FROM customer_totals;
```

**דגשים:** הסף חל על סך הוצאת הלקוח, לא על הזמנה בודדת.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT COUNTIF(total_spend >= 5000) AS high_buyers,
  COUNTIF(total_spend < 5000) AS low_buyers
FROM (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
) AS customer_totals;
```

**בחירת כלי:** שאילתת משנה ב־FROM יוצרת את סך ההוצאה שעליו מופעלים שני התנאים. CTE נוח כאשר רוצים לבדוק או להרחיב את מדדי הלקוח.

<a id="q44"></a>

### שאלה 1.44 — מספר לקוחות ממוצע בחודש

> מהו ממוצע מספר הקונים השונים בחודש בשנת 2025, בקרב חודשים שבהם בוצעה לפחות הזמנה אחת?

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** DATE_TRUNC, COUNT DISTINCT, AVG.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| monthly_buyers | חודש | `month`, `buyer_count` |
| פלט | כלל החודשים הפעילים | `avg_monthly_buyers` |

```sql
WITH monthly_buyers AS (
  SELECT DATE_TRUNC(order_date, MONTH) AS month,
    COUNT(DISTINCT customer_id) AS buyer_count
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY month
)
SELECT AVG(buyer_count) AS avg_monthly_buyers
FROM monthly_buyers;
```

**דגשים:** לקוח עשוי להיספר בחודשים שונים; ספירה שנתית חלקי 12 אינה שקולה.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT AVG(buyer_count) AS avg_monthly_buyers
FROM (
  SELECT DATE_TRUNC(order_date, MONTH) AS month,
    COUNT(DISTINCT customer_id) AS buyer_count
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY month
) AS monthly_buyers;
```

**בחירת כלי:** שאילתת המשנה מבטאת במפורש את הספירה החודשית שעליה מחושב ממוצע. CTE מקל לזהות את רמת החודש או להוסיף מדדים חודשיים.

<a id="section-1-7"></a>

## תת־פרק 1.7 — אגרגציה על אגרגציה עם קיבוץ נוסף

**מטרת הלימוד** · להתחיל מסיכום נתון ב־1.47, לבנות אותו עצמאית ב־1.28 ולבסוף להשוות בין קיבוץ לפי מדד, מדרגה וערוץ.

[לתוכן העניינים](#sections) · [1.47](#q47) · [1.28](#q28) · [1.43](#q43) · [1.29](#q29) · [1.31](#q31) · [1.32](#q32)

<a id="q47"></a>

### שאלה 1.47 — קונים לפי מספר הזמנות מתוך סיכום נתון

לכל קונה כבר חושב מספר ההזמנות השנתי שלו. כמה קונים יש לכל מספר הזמנות שמופיע בנתונים? החזר את מספר ההזמנות ומספר הקונים, לפי מספר הזמנות עולה.

**החלטה** · בשלב הנתון שורה מייצגת קונה. שלושה קונים חולקים את הערך 1, ולכן התוצאה עבורו היא שורה אחת ובה 3 קונים. סכימת מספרי ההזמנות הייתה סופרת הזמנות במקום קונים.

```sql
WITH customer_counts AS (
  SELECT 101 AS customer_id, 1 AS order_count UNION ALL
  SELECT 102, 3 UNION ALL
  SELECT 103, 1 UNION ALL
  SELECT 104, 4 UNION ALL
  SELECT 105, 3 UNION ALL
  SELECT 106, 1
)
SELECT order_count, COUNT(*) AS buyer_count
FROM customer_counts
GROUP BY order_count
ORDER BY order_count;
```

| מספר הזמנות | מספר קונים |
|---|---|
| 1 | 3 |
| 3 | 2 |
| 4 | 1 |

**בדיקה** · סכום הקונים הוא 6. אין שורה עבור 2 הזמנות. ב־1.28 בנו בעצמכם את אותה טבלת ביניים משורות ההזמנה.

<a id="q28"></a>

### שאלה 1.28 — התפלגות תדירות רכישה

> בשנת 2025, כמה לקוחות ביצעו הזמנה אחת, כמה ביצעו שתיים וכן הלאה? כלול רק לקוחות שקנו באותה שנה, והצג שורה לכל מספר הזמנות שבוצע בפועל.

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** שני קיבוצים.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_counts | לקוח | `customer_id`, `order_count` |
| פלט | מספר הזמנות | `order_count`, `buyer_count` |

```sql
WITH customer_counts AS (
  SELECT customer_id, COUNT(*) AS order_count
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT order_count, COUNT(*) AS buyer_count
FROM customer_counts
GROUP BY order_count;
```

**דגשים:** העמודה order_count נוצרת בשלב הראשון והופכת למפתח קיבוץ בשני.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT order_count, COUNT(*) AS buyer_count
FROM (
  SELECT customer_id, COUNT(*) AS order_count
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
) AS customer_counts
GROUP BY order_count;
```

**בחירת כלי:** שתי הדרכים יוצרות תחילה שורה ללקוח ואחר כך שורה לכל מספר הזמנות. CTE מקל להבחין בין שני הקיבוצים; שאילתת משנה מתאימה כשהתוצאה הראשונה משמשת פעם אחת.

<a id="q43"></a>

### שאלה 1.43 — תדירות ביקורים של לקוחות

> בשנת 2025, כמה לקוחות ביצעו ביקור אנושי אחד, כמה ביצעו שניים וכן הלאה? כלול רק לקוחות מזוהים שביקרו לפחות פעם אחת באותה שנה, והצג שורה לכל מספר ביקורים שבוצע בפועל.

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** שני קיבוצים, סינון אוכלוסייה.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_visits | לקוח | `customer_id`, `visit_count` |
| פלט | מספר ביקורים | `visit_count`, `customer_count` |

```sql
WITH customer_visits AS (
  SELECT customer_id, COUNT(*) AS visit_count
  FROM `interview_shop_clean.visits`
  WHERE started_at >= TIMESTAMP '2025-01-01 00:00:00+00' AND started_at < TIMESTAMP '2026-01-01 00:00:00+00' AND is_bot = FALSE AND customer_id IS NOT NULL
  GROUP BY customer_id
)
SELECT visit_count, COUNT(*) AS customer_count
FROM customer_visits
GROUP BY visit_count;
```

**דגשים:** נמנעים מקבוצה מדומה של ביקורים עם מזהה לקוח חסר.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT visit_count, COUNT(*) AS customer_count
FROM (
  SELECT customer_id, COUNT(*) AS visit_count
  FROM `interview_shop_clean.visits`
  WHERE started_at >= TIMESTAMP '2025-01-01 00:00:00+00' AND started_at < TIMESTAMP '2026-01-01 00:00:00+00' AND is_bot = FALSE AND customer_id IS NOT NULL
  GROUP BY customer_id
) AS customer_visits
GROUP BY visit_count;
```

**בחירת כלי:** שאילתת המשנה מספקת שורה אחת ללקוח; ה־CTE נוח להבחנה בין קיבוץ לפי לקוח לבין קיבוץ לפי מספר ביקורים.

<a id="q29"></a>

### שאלה 1.29 — התפלגות קונים לפי מדרגת הוצאה

> לכל מדרגה שבה היו קונים בשנת 2025, הצג שורה ובה שם המדרגה ומספר הקונים לפי סך הוצאתם באותה שנה. Low מתחת ל־5,000, Medium מ־5,000 ועד פחות מ־15,000, High מ־15,000 ומעלה.

**סיווג לאחר חישוב הוצאה שנתית**

המדרגה נקבעת לפי סך ההוצאה של קונה. קודם יוצרים שורה לקונה, ורק אז אפשר לספור כמה קונים בכל מדרגה.

| מה מייצגת שורה | עמודות עיקריות |
|---|---|
| קונה בשנה | `customer_id, total_spend` |
| מדרגה פעילה | `spend_band, buyer_count` |

**פתרון ראשי**

```sql
WITH buyer_totals AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT CASE
         WHEN total_spend < 5000 THEN 'Low'
         WHEN total_spend < 15000 THEN 'Medium'
         ELSE 'High'
       END AS spend_band,
       COUNT(*) AS buyer_count
FROM buyer_totals
GROUP BY spend_band;
```

**פתרון חלופי**

```sql
SELECT spend_band, COUNT(*) AS buyer_count
FROM (
  SELECT customer_id,
         CASE
           WHEN SUM(amount) >= 15000 THEN 'High'
           WHEN SUM(amount) >= 5000 THEN 'Medium'
           ELSE 'Low'
         END AS spend_band
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
) AS classified_buyers
GROUP BY spend_band;
```

**בחירת דרך** · הפתרון הראשון מאפשר לבדוק את ההוצאה לפני הסיווג. בחלופה מסווגים כבר בשאילתה הפנימית, מהסף הגבוה לנמוך. בשני המקרים כל קונה נכנס למדרגה אחת. לפי סכמת התרגול סכומי ההזמנות ידועים.

**בדיקה ידנית** · שתי הזמנות של 2,500 לאותו לקוח מציבות אותו פעם אחת ב־Medium. בדיוק 15,000 שייך ל־High. אם מדרגה ריקה היא אינה מופיעה. סכום הספירות שווה לתוצאת 3.

<a id="q31"></a>

### שאלה 1.31 — הוצאה ממוצעת לקונה לפי ערוץ

> לכל ערוץ גיוס עם קונים בשנת 2025, מהו ממוצע סך ההוצאה השנתית לקונה?

**דפוס מרכזי:** אגרגציה על אגרגציה + מקובצת.

**מיומנויות נלוות:** JOIN, שני קיבוצים.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_totals | לקוח | `customer_id`, `channel`, `total_spend` |
| פלט | ערוץ | `channel`, `avg_customer_spend` |

```sql
WITH customer_totals AS (
  SELECT o.customer_id, c.channel, SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
)
SELECT channel, AVG(total_spend) AS avg_customer_spend
FROM customer_totals
GROUP BY channel;
```

**דגשים:** ממוצע להזמנה לפי ערוץ היה משקלל קונים לפי מספר הזמנותיהם.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT channel, AVG(total_spend) AS avg_customer_spend
FROM (
  SELECT o.customer_id, c.channel, SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
) AS customer_totals
GROUP BY channel;
```

**בחירת כלי:** שאילתת המשנה משמשת פעם אחת ומבודדת את רמת הלקוח. CTE נותן שם לתוצאת החיבור והסיכום, ולכן נוח לקריאה כשמצטרפים עוד מדדים.

<a id="q32"></a>

### שאלה 1.32 — מדרגות הוצאה לפי ערוץ

> לכל ערוץ גיוס עם קונים בשנת 2025, כמה קונים הוציאו במצטבר 5,000 ומעלה וכמה פחות מ־5,000?

**דפוס מרכזי:** אגרגציה על אגרגציה + מקובצת ומותנית.

**מיומנויות נלוות:** JOIN, SUM, COUNTIF.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_totals | לקוח | `customer_id`, `channel`, `total_spend` |
| פלט | ערוץ | `channel`, `high_buyers`, `low_buyers` |

```sql
WITH customer_totals AS (
  SELECT o.customer_id, c.channel, SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
)
SELECT channel, COUNTIF(total_spend >= 5000) AS high_buyers,
  COUNTIF(total_spend < 5000) AS low_buyers
FROM customer_totals
GROUP BY channel;
```

**דגשים:** התנאי נבדק ברמת לקוח, לא ברמת הזמנה.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT channel, COUNTIF(total_spend >= 5000) AS high_buyers,
  COUNTIF(total_spend < 5000) AS low_buyers
FROM (
  SELECT o.customer_id, c.channel, SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
) AS customer_totals
GROUP BY channel;
```

**בחירת כלי:** שני המימושים שומרים על רמת לקוח בשלב הפנימי. CTE קריא יותר כאשר יש כמה מדדי לקוח; שאילתת המשנה שומרת את החישוב סמוך לשימוש בו.

<a id="section-1-8"></a>

## תת־פרק 1.8 — אגרגציה מקדימה לפני חיבור

**מטרת הלימוד** · לעבור מסיכום יחידות להזמנה לסינון לפי הסכום, ואז לסימון הזמנות תוך שימור כלל הקונים.

[לתוכן העניינים](#sections) · [1.33](#q33) · [1.38](#q38) · [1.34](#q34)

<a id="q33"></a>

### שאלה 1.33 — הכנסות ויחידות לפי לקוח

> לכל לקוח, הצג את ההכנסה הכוללת ואת מספר היחידות שנרכשו בהזמנות שהושלמו בשנת 2025 ומכילות לפחות שורת פריט אחת. כלול רק לקוחות עם הזמנות כאלה.

**דפוס מרכזי:** אגרגציה מקדימה להתאמת גרעין לפני JOIN.

**מיומנויות נלוות:** מניעת fan-out, קיבוץ לרמת הזמנה, CTE.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| order_units | הזמנה עם פריטים | `order_id`, `units` |
| לאחר חיבור | הזמנה שהושלמה ב־2025 עם פריטים | `customer_id`, `amount`, `units` |
| פלט | לקוח | `customer_id`, `revenue`, `units` |

```sql
WITH order_units AS (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
)
SELECT o.customer_id, SUM(o.amount) AS revenue,
  SUM(u.units) AS units
FROM `interview_shop_clean.orders` AS o
JOIN order_units AS u USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**דגשים:** חיבור גולמי לפריטים מכפיל את סכום ההזמנה. SUM(DISTINCT amount) אינו פתרון: שני סכומי הזמנה שווים יכולים להשתייך להזמנות שונות. הקיבוץ המקדים הופך את הפריטים לשורה אחת להזמנה, ולכן החיבור שומר על הגרעין הדרוש לשני המדדים. אפשר גם לקבץ לאחר החיבור לרמת הזמנה ורק אז לסכום ללקוח.

**המחשה של תוצאת הביניים (לא נתוני אמת)**

| order_id | units | amount לאחר החיבור | customer_id |
|---:|---:|---:|---:|
| 101 | 5 | 100 | 1 |
| 102 | 1 | 100 | 1 |

ההכנסה הנכונה היא 200 והכמות 6. בחיבור גולמי שבו להזמנה 101 שתי שורות פריט, SUM(amount) היה מחזיר 300, ו־SUM(DISTINCT amount) היה מחזיר 100.

**פתרון חלופי — קיבוץ לאחר החיבור באמצעות שאילתת משנה**

```sql
SELECT customer_id, SUM(order_revenue) AS revenue, SUM(units) AS units
FROM (
  SELECT o.customer_id, o.order_id, MAX(o.amount) AS order_revenue,
    SUM(i.quantity) AS units
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.order_items` AS i USING (order_id)
  WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, o.order_id
) AS order_detail
GROUP BY customer_id;
```

**בחירת כלי:** כאן MAX פועל בתוך קבוצה של הזמנה אחת, לא לקוח. שתי הדרכים מחזירות שורה לכל הזמנה לפני הסכימה ללקוח. הפתרון הראשון מונע את ההתנפחות מראש, והשני משחזר את הגרעין לאחר החיבור. זה אינו יתרון ביצועים מובטח; יש לבדוק את תוכנית הביצוע כשנדרש.

<a id="q38"></a>

### שאלה 1.38 — הזמנות מרובות יחידות והכנסותיהן

> בשנת 2025, כמה הזמנות כללו לפחות חמש יחידות בסך הכול על פני כל שורות הפריטים שלהן, ומהי ההכנסה המצטברת מהן לאחר הנחות? החזר אפס אם אין כאלה.

**דפוס מרכזי:** אגרגציה על אגרגציה.

**מיומנויות נלוות:** קיבוץ פריטים לפני JOIN, מניעת fan-out.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| order_units | הזמנה | `order_id`, `units` |
| חיבור | הזמנה | `amount`, `units` |
| פלט | כלל התקופה | `order_count`, `revenue` |

```sql
WITH order_units AS (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
)
SELECT COUNT(*) AS order_count, COALESCE(SUM(o.amount), 0) AS revenue
FROM `interview_shop_clean.orders` AS o
JOIN order_units AS u USING (order_id)
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01' AND u.units >= 5;
```

**דגשים:** סכום ההזמנה לא ניתן לסכימה אחרי חיבור גולמי לשורות פריטים.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT COUNT(*) AS order_count, COALESCE(SUM(o.amount), 0) AS revenue
FROM `interview_shop_clean.orders` AS o
JOIN (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
) AS u USING (order_id)
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01' AND u.units >= 5;
```

**בחירת כלי:** שאילתת המשנה מבטיחה שורה אחת להזמנה לפני החיבור, בדיוק כמו ה־CTE. CTE נוח כדי לזהות את הקיבוץ המקדים ולבדוק את מניעת הכפלת ההכנסה.

<a id="q34"></a>

### שאלה 1.34 — הוצאה על הזמנות עם פריטים יקרים

> לכל לקוח שקנה בשנת 2025, הצג את סך ההוצאה על כלל ההזמנות שלו ואת סך ההוצאה על הזמנות שכללו לפחות פריט אחד שמחירו ליחידה היה 100 ומעלה. התייחס לסכום המלא של כל הזמנה מתאימה, לא רק לפריטים היקרים. אם לא היו הזמנות מתאימות, הצג אפס במדד השני.

**דפוס מרכזי:** סכימה מותנית של מדד מצד האחד לאחר התאמת רמת הפירוט.

**מיומנויות נלוות:** CTE, קיבוץ לפי הזמנה, דגל התאמה, LEFT JOIN, SUM, CASE WHEN.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| item_flags | הזמנה עם פירוט פריטים | `order_id`, `has_high_price_item` |
| לאחר חיבור להזמנות בשנת 2025 | הזמנה | `customer_id`, `order_id`, `amount`, `has_high_price_item` |
| פלט | לקוח שקנה | `customer_id`, `total_spend`, `qualified_spend` |

```sql
WITH item_flags AS (
  SELECT order_id,
    COUNTIF(unit_price >= 100) > 0 AS has_high_price_item
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
)
SELECT o.customer_id,
  SUM(o.amount) AS total_spend,
  SUM(CASE WHEN f.has_high_price_item THEN o.amount ELSE 0 END) AS qualified_spend
FROM `interview_shop_clean.orders` AS o
LEFT JOIN item_flags AS f USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**דגשים:** התנאי נמצא בטבלת הפריטים, הסכום בטבלת ההזמנות. בחיבור הישיר סכום ההזמנה היה משוכפל פעם לכל פריט מתאים. יוצרים דגל אחד לכל הזמנה, ואז מחברים בלי לשכפל את הסכום. גם הזמנה ללא פריטים נשמרת במדד הכולל, אך לא תורמת למדד המותנה. SUM(DISTINCT amount) אינו פתרון: הזמנות שונות עשויות להסתכם באותו סכום.

**בדיקת נכונות:** סכום total_spend לכלל הלקוחות צריך להתאים לסך ההכנסות מהזמנות 2025 במקור. במדד המותנה יש לכלול את מלוא סכום כל הזמנה מתאימה פעם אחת.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT o.customer_id,
  SUM(o.amount) AS total_spend,
  SUM(CASE WHEN f.has_high_price_item THEN o.amount ELSE 0 END) AS qualified_spend
FROM `interview_shop_clean.orders` AS o
LEFT JOIN (
  SELECT order_id,
    COUNTIF(unit_price >= 100) > 0 AS has_high_price_item
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
) AS f USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01'
GROUP BY o.customer_id;
```

**בחירת כלי:** שני המימושים מייצרים אותה רמת פירוט. אפשר גם לבטא את בדיקת הקיום באמצעות EXISTS; כאן מטרת התרגיל היא התאמת רמת הפירוט לפני החיבור.

**הקשר לתרגול:** בשאלה 24 ספרנו מזהים ייחודיים לאחר חיבור. כאן סוכמים סכומים מלאים של הזמנות, ולכן DISTINCT על המזהה בתוך COUNT כבר אינו מספיק. האגרגציה המקדימה מונעת התנפחות וגם מרכזת את התנאי ברמת ההזמנה.

<a id="section-1-9"></a>

## תת־פרק 1.9 — שילוב חישובים בלתי תלויים

**מטרת הלימוד** · לסכם שני מקורות בנפרד לפי הזמנה, לפצל תוצאות תשלום ולבסוף לחבר לפי לקוח ותאריך פעילות מתאים.

[לתוכן העניינים](#sections) · [1.35](#q35) · [1.36](#q36) · [1.37](#q37)

<a id="q35"></a>

### שאלה 1.35 — יחידות וניסיונות תשלום להזמנה

> לכל הזמנה שהושלמה בשנת 2025, הצג את מספר היחידות ואת מספר ניסיונות התשלום המשויכים להזמנה. כלול גם הזמנות שאין להן שורות פריט או ניסיונות תשלום, והצג אפס במדד שאין בו פעילות. את ניסיונות התשלום יש למדוד לפי שיוכם להזמנה, ללא סינון נוסף לפי מועד הניסיון.

**דפוס מרכזי:** התאמת גרעין של כמה מקורות מרובי רשומות ושימור אוכלוסייה.

**מיומנויות נלוות:** fan trap, שני סיכומים עצמאיים, LEFT JOIN.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| order_units | הזמנה שיש לה פריטים | `order_id`, `units` |
| order_attempts | הזמנה שיש לה ניסיונות תשלום משויכים | `order_id`, `attempt_count` |
| פלט לאחר שני חיבורים | כל הזמנה שהושלמה בשנת 2025 | `order_id`, `units`, `attempt_count` |

```sql
WITH order_units AS (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
), order_attempts AS (
  SELECT order_id, COUNT(*) AS attempt_count
  FROM `interview_shop_clean.payments`
  WHERE order_id IS NOT NULL
  GROUP BY order_id
)
SELECT o.order_id, COALESCE(u.units, 0) AS units,
  COALESCE(a.attempt_count, 0) AS attempt_count
FROM `interview_shop_clean.orders` AS o
LEFT JOIN order_units AS u USING (order_id)
LEFT JOIN order_attempts AS a USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01';
```

**דגשים:** חיבור גולמי של שני המקורות המרובים לאותה הזמנה יוצר מכפלה בין הפריטים לניסיונות. הקיבוץ הנפרד לכל order_id מבטיח לכל צד לכל היותר שורה להזמנה. LEFT JOIN שומר גם הזמנות שחסר להן מקור אחד או שניים. COALESCE משמש כאן כדי לייצג חוסר פעילות כאפס בהתאם לדרישה העסקית, לא כתרגיל עצמאי בטיפול ב־NULL. אין לסנן attempted_at לפי השנה: השנה מתייחסת להזמנה, וכל ניסיון המשויך אליה נכלל. ניסיון עם order_id חסר אינו מיוחס להזמנה.

**המחשה של תוצאות ביניים (לא נתוני אמת)**

| order_id | units לאחר סיכום פריטים | attempt_count לאחר סיכום תשלומים | units בפלט | attempt_count בפלט |
|---:|---:|---:|---:|---:|
| 101 | 5 | 2 | 5 | 2 |
| 102 | 1 | חסר | 1 | 0 |
| 103 | חסר | 1 | 0 | 1 |
| 104 | חסר | חסר | 0 | 0 |

למשל להזמנה 101 עם שתי שורות פריט בכמויות 2 ו־3 ושני ניסיונות תשלום, חיבור גולמי מייצר ארבע שורות; סכימת הכמות הייתה מחזירה 10 וספירה רגילה של הניסיונות הייתה מחזירה 4.

**פתרון חלופי — שאילתות משנה ב־JOIN**

```sql
SELECT o.order_id, COALESCE(u.units, 0) AS units,
  COALESCE(a.attempt_count, 0) AS attempt_count
FROM `interview_shop_clean.orders` AS o
LEFT JOIN (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
) AS u USING (order_id)
LEFT JOIN (
  SELECT order_id, COUNT(*) AS attempt_count
  FROM `interview_shop_clean.payments`
  WHERE order_id IS NOT NULL
  GROUP BY order_id
) AS a USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01';
```

**בחירת כלי:** CTE מאפשר להציג ולבחון כל סיכום בנפרד. שאילתות משנה מציגות את הסיכום סמוך לחיבור שמשתמש בו. שתי החלופות שומרות בדיוק על אותה אוכלוסיית הזמנות.

<a id="q36"></a>

### שאלה 1.36 — יחידות ותוצאות תשלום להזמנה

> לכל הזמנה שהושלמה בשנת 2025, הצג כמה יחידות מוצרים נרכשו בה, כמה מניסיונות התשלום עבורה הצליחו וכמה נכשלו. הצג אפס במדד שאין בו פעילות. כלול את כל ניסיונות התשלום המשויכים להזמנה, ללא תלות במועד הניסיון.

**דפוס מרכזי:** אגרגציה מותנית בחיבור כמה מקורות מרובי רשומות.

**מיומנויות נלוות:** אגרגציה מקדימה, COUNTIF, SUM, LEFT JOIN, COALESCE.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| items_per_order | הזמנה עם פריטים | `order_id`, `total_units` |
| payments_per_order | הזמנה עם ניסיונות תשלום משויכים | `order_id`, `successful_attempts`, `failed_attempts` |
| פלט לאחר חיבור | הזמנה משנת 2025 | `order_id`, `total_units`, `successful_attempts`, `failed_attempts` |

```sql
WITH items_per_order AS (
  SELECT order_id, SUM(quantity) AS total_units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
),
payments_per_order AS (
  SELECT order_id,
    COUNTIF(status = 'success') AS successful_attempts,
    COUNTIF(status = 'failed') AS failed_attempts
  FROM `interview_shop_clean.payments`
  WHERE order_id IS NOT NULL
  GROUP BY order_id
)
SELECT o.order_id,
  COALESCE(i.total_units, 0) AS total_units,
  COALESCE(p.successful_attempts, 0) AS successful_attempts,
  COALESCE(p.failed_attempts, 0) AS failed_attempts
FROM `interview_shop_clean.orders` AS o
LEFT JOIN items_per_order AS i USING (order_id)
LEFT JOIN payments_per_order AS p USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01';
```

**דגשים:** חיבור פריטים וניסיונות תשלום ישירות לפי הזמנה עלול להכפיל את שני המקורות זה ביחס לזה. COUNTIF אינו מגן מפני השכפול. מחשבים כל מקור בנפרד ברמת הזמנה, ואז מחברים כדי לשמור שורה אחת להזמנה. לא מסננים attempted_at, מפני שהתקופה מתייחסת להזמנה.

**בדיקת נכונות:** מספר שורות הפלט שווה למספר הזמנות 2025. סכום היחידות ושתי ספירות התשלום צריכים להתאים לחישובים הנפרדים על פריטים ועל תשלומים המשויכים לאותה אוכלוסיית הזמנות.

**פתרון חלופי — שאילתות משנה ב־FROM**

```sql
SELECT o.order_id,
  COALESCE(i.total_units, 0) AS total_units,
  COALESCE(p.successful_attempts, 0) AS successful_attempts,
  COALESCE(p.failed_attempts, 0) AS failed_attempts
FROM `interview_shop_clean.orders` AS o
LEFT JOIN (
  SELECT order_id, SUM(quantity) AS total_units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
) AS i USING (order_id)
LEFT JOIN (
  SELECT order_id,
    COUNTIF(status = 'success') AS successful_attempts,
    COUNTIF(status = 'failed') AS failed_attempts
  FROM `interview_shop_clean.payments`
  WHERE order_id IS NOT NULL
  GROUP BY order_id
) AS p USING (order_id)
WHERE o.order_date >= DATE '2025-01-01' AND o.order_date < DATE '2026-01-01';
```

**בחירת כלי:** CTE מאפשר לבדוק את שני הסיכומים בנפרד; שאילתות משנה שקולות כאן. אפשר גם לספור מזהי ניסיונות ייחודיים מותנים לאחר חיבור, אך זה לבדו אינו מתקן את סכימת היחידות.

**הקשר לתרגול:** בשאלה 35 ספרנו את כל ניסיונות התשלום. כאן מחלקים אותם למדדים מותנים בתוך אותו סיכום מוקדם. כאן ה־CTE משמש לתיקון מבנה הנתונים, בניגוד לשאלות 25–28 שבהן החישוב השני נדרש מהגדרת המדד עצמו.

<a id="q37"></a>

### שאלה 1.37 — הוצאה שנתית וניסיונות תשלום כושלים

> לכל לקוח שקנה בשנת 2025, הצג את סך הוצאתו בשנה ואת מספר ניסיונות התשלום הכושלים שלו באותה שנה לפי מועד הניסיון ב־UTC, כולל ניסיונות שאינם משויכים להזמנה. הצג אפס בהיעדר כישלונות.

**שני מדדים ממקורות שונים לפי לקוח**

הזמנות קובעות מי יופיע. את הכישלונות סופרים לפי לקוח ומועד ניסיון, גם בהיעדר מזהה הזמנה. מסכמים כל מקור בנפרד כדי למנוע הכפלה.

| מה מייצגת שורה | עמודות עיקריות |
|---|---|
| קונה ב־2025 | `customer_id, total_spend` |
| לקוח שחווה כישלון ב־2025 | `customer_id, failed_attempts` |
| קונה לאחר החיבור | `customer_id, total_spend, failed_attempts` |

**פתרון ראשי**

```sql
WITH buyers AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
),
failures AS (
  SELECT customer_id, COUNT(*) AS failed_attempts
  FROM `interview_shop_clean.payments`
  WHERE status = 'failed'
    AND attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
  GROUP BY customer_id
)
SELECT b.customer_id, b.total_spend,
       COALESCE(f.failed_attempts, 0) AS failed_attempts
FROM buyers AS b
LEFT JOIN failures AS f USING (customer_id);
```

**פתרון חלופי**

```sql
WITH buyers AS (
  SELECT customer_id, SUM(amount) AS total_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY customer_id
)
SELECT b.customer_id, b.total_spend,
       COUNT(p.payment_id) AS failed_attempts
FROM buyers AS b
LEFT JOIN `interview_shop_clean.payments` AS p
  ON p.customer_id = b.customer_id
 AND p.status = 'failed'
 AND p.attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
 AND p.attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY b.customer_id, b.total_spend;
```

**בחירת דרך** · בחלופה מסכמים רק הזמנות. שומרים את ההוצאה כמפתח קיבוץ וסופרים מזהי ניסיון בצד המחובר. תנאי התשלום ב־ON משמרים קונים בלי כישלונות. COUNT(*) היה סופר גם את שורת הקונה ללא התאמה.

**בדיקה ידנית** · קונה עם שתי הזמנות ושלושה כישלונות, אחד מהם בלי הזמנה, צריך לקבל שלושה כישלונות ואת סכום שתי ההזמנות פעם אחת. לקוח עם כישלונות בלבד אינו מופיע.

<a id="section-1-10"></a>

## תת־פרק 1.10 — תרגול מסכם והפניות למשפחה 4

**מטרת הלימוד** · לסכם את המשפחה ב־1.46. את 1.42 ו־1.45 תרגלו כחיזוק אחרי 4.2 ו־4.22 בהתאמה.

[לתוכן העניינים](#sections) · [1.46](#q46) · [1.42](#q42) · [1.45](#q45)

<a id="q46"></a>

### שאלה 1.46 — פעילות קונים והיקף מכירות לפי ערוץ

> לכל ערוץ גיוס שבו היו קונים בשנת 2025, הצג את מספר הקונים השונים, סך ההכנסה לאחר הנחות ומספר היחידות שנרכשו. כלול גם הזמנות ללא שורות פריט וייחס להן אפס יחידות.

**שלושה מדדים ברמות שונות**

הקונים מזוהים לפי לקוח, ההכנסה שייכת להזמנה והכמות שייכת לפריט. מרכזים יחידות להזמנה ושומרים כל הזמנה עד הסיכום לערוץ.

| מה מייצגת שורה | עמודות עיקריות |
|---|---|
| הזמנה עם פריטים | `order_id, units` |
| הזמנה בערוץ כולל הזמנות ללא פריטים | `channel, customer_id, order_id, amount, units` |
| ערוץ עם קונים | `channel, buyers, revenue, units` |

**פתרון ראשי**

```sql
WITH units_per_order AS (
  SELECT order_id, SUM(quantity) AS units
  FROM `interview_shop_clean.order_items`
  GROUP BY order_id
)
SELECT c.channel, COUNT(DISTINCT o.customer_id) AS buyers,
       SUM(o.amount) AS revenue,
       SUM(COALESCE(u.units, 0)) AS units
FROM `interview_shop_clean.orders` AS o
JOIN `interview_shop_clean.customers` AS c USING (customer_id)
LEFT JOIN units_per_order AS u USING (order_id)
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
GROUP BY c.channel;
```

**פתרון חלופי**

```sql
WITH order_metrics AS (
  SELECT o.order_id, o.customer_id,
         MAX(o.amount) AS amount,
         COALESCE(SUM(i.quantity), 0) AS units
  FROM `interview_shop_clean.orders` AS o
  LEFT JOIN `interview_shop_clean.order_items` AS i USING (order_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.order_id, o.customer_id
)
SELECT c.channel, COUNT(DISTINCT m.customer_id) AS buyers,
       SUM(m.amount) AS revenue, SUM(m.units) AS units
FROM order_metrics AS m
JOIN `interview_shop_clean.customers` AS c USING (customer_id)
GROUP BY c.channel;
```

**בחירת דרך** · החלופה משתמשת בכלל משאלה 21. MAX משחזר את סכום ההזמנה רק משום שמזהה ההזמנה קובע סכום יחיד. SUM(DISTINCT amount) עלול לאחד בטעות הזמנות שונות בסכום זהה. שתי הגרסאות מניחות התאמה ללקוח יחיד.

**בדיקה ידנית** · שתי הזמנות של אותו קונה בסך 2,500 כל אחת, באחת 2 ו־3 יחידות ובשנייה אין פריטים, צריכות לתרום קונה אחד, 5,000 הכנסה ו־5 יחידות. השוו הכנסה לכל ערוץ עם שאלה 18.

**חיזוק במשפחה 4 בלבד** · 1.42 אחרי 4.2, ו־1.45 אחרי 4.22.

<a id="q42"></a>

**חיזוק לבחירה**

### שאלה 1.42 — היקף פעילות תשלומים חודשי

> לכל חודש עם ניסיונות תשלום בשנת 2025, מהו מספר הניסיונות הכולל ומהו אחוז הניסיונות שנכשלו?

**דפוס מרכזי:** אגרגציה מקובצת ומותנית.

**מיומנויות נלוות:** DATE_TRUNC, SAFE_DIVIDE.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| מקור | ניסיון תשלום | `attempted_at`, `status` |
| פלט | חודש | `month`, `attempts`, `failure_pct` |

```sql
SELECT DATE_TRUNC(DATE(attempted_at), MONTH) AS month,
  COUNT(*) AS attempts,
  100 * SAFE_DIVIDE(COUNTIF(status = 'failed'), COUNT(*)) AS failure_pct
FROM `interview_shop_clean.payments`
WHERE attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00' AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY month;
```

**דגשים:** תאריך המרה ל־DATE לפי UTC; אין סינון של שורות failed לפני חישוב המכנה.

<a id="q45"></a>

**חיזוק לבחירה**

### שאלה 1.45 — קונים פעילים ובעלי הוצאה גבוהה

> לכל ערוץ גיוס עם קונים בשנת 2025, הצג את מספר הקונים הכולל ואת אחוז הקונים שביצעו לפחות שלוש הזמנות והוציאו במצטבר לפחות 5,000 באותה שנה.

**דפוס מרכזי:** אגרגציה על אגרגציה + מקובצת ומותנית.

**מיומנויות נלוות:** JOIN, COUNT, SUM, SAFE_DIVIDE.

**שלבי פתרון ומבנה הטבלאות**

| שלב | מה מייצגת שורה | עמודות עיקריות |
|---|---|---|
| customer_metrics | לקוח | `customer_id`, `channel`, `order_count`, `total_spend` |
| פלט | ערוץ | `channel`, `buyers`, `qualified_pct` |

```sql
WITH customer_metrics AS (
  SELECT o.customer_id, c.channel, COUNT(*) AS order_count,
    SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
)
SELECT channel, COUNT(*) AS buyers,
  100 * SAFE_DIVIDE(COUNTIF(order_count >= 3 AND total_spend >= 5000), COUNT(*)) AS qualified_pct
FROM customer_metrics
GROUP BY channel;
```

**דגשים:** שני התנאים חלים על אותו לקוח; המכנה כולל את כל הקונים, לא רק מי שעומד בתנאים.

**פתרון חלופי — שאילתת משנה ב־FROM**

```sql
SELECT channel, COUNT(*) AS buyers,
  100 * SAFE_DIVIDE(COUNTIF(order_count >= 3 AND total_spend >= 5000), COUNT(*)) AS qualified_pct
FROM (
  SELECT o.customer_id, c.channel, COUNT(*) AS order_count,
    SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c USING (customer_id)
  WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  GROUP BY o.customer_id, c.channel
) AS customer_metrics
GROUP BY channel;
```

**בחירת כלי:** שאילתת המשנה מתאימה כאשר מדדי הלקוח משמשים פעם אחת. CTE מקל לקרוא, לבדוק ולהרחיב את מספר ההזמנות, סך ההוצאה והספירה הסופית.
