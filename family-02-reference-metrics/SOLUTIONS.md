# משפחה 2 — השוואה והצמדה של מדדים מחושבים | פתרונות לעיון

[מסלול הלימוד](../LEARNING-PATH.md) · [סכמה וכללים](../SCHEMA.md) · [מפת מעבר](../MIGRATION.md)

18 שאלות. סדר הלימוד נקבע במסלול. כל הזמנים לפי UTC. אין צורך במיון אלא אם צוין אחרת.

המזהים המקוריים נשמרו גם כשהסדר השתנה. שלוש משימות החזרה משלבות מימוש נוסף של שאלה קיימת. 2.13 נשמרת לשלב מאוחר אחרי 6.9.

הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. מכנה אפס מחזיר NULL.

הגדירו מה משווים, מי נכלל בחישוב הרף והאם הוא משותף לכולם או תלוי ברשומה. סקלריות מתארת את צורת התוצאה. מתאם מתאר תלות ברשומה החיצונית. שאילתה יכולה להיות גם סקלרית וגם מתואמת.

<a id="sections"></a>

## תוכן עניינים

- [2.1 — סינון לפי מדד כללי](#section-2-1) · 1, 3, 22
- [2.2 — הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה](#section-2-2) · 4, 5, 23
- [2.3 — הצמדת מדד כללי לרשומות](#section-2-3) · 2
- [2.4 — השוואה למדד המבוסס על אגרגציה קודמת](#section-2-4) · 6, 8, 7
- [2.5 — השוואה למדד קבוצתי](#section-2-5) · 9, 10, 11
- [2.6 — השוואה התלויה ברשומה הנוכחית](#section-2-6) · 12, 29
- [2.7 — תרגול עצמאי משולב](#section-2-7) · 24, 26, 13

<a id="section-2-1"></a>

## תת־פרק 2.1 — סינון לפי מדד כללי

[לתוכן העניינים](#sections) · [2.1](#q1) · [2.3](#q3) · [2.22](#q22)

להשוות הזמנה או קבוצה לערך יחיד באמצעות שאילתת משנה סקלרית ב־WHERE וב־HAVING.

<a id="q1"></a>

**ליבה**

### שאלה 2.1 — הזמנות חריגות בגודלן

הצג מזהה וסכום לכל הזמנה ב־2025 שסכומה מעל ממוצע ההזמנות בשנה זו.

**מה מייצגת שורה בכל שלב** · הזמנה → ערך שנתי יחיד → הזמנה

שאילתת המשנה מחזירה מספר אחד להשוואה לכל שורה.

```sql
SELECT
  order_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · הזמנה ששווה לממוצע אינה עוברת. בניגוד לסף קבוע, הממוצע תלוי בנתונים.

**דרך נוספת**

החיבור בטוח כי לסיכום ללא קיבוץ יש שורה אחת.

```sql
WITH benchmark AS (
  SELECT
    AVG(amount) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  order_id,
  amount
FROM `interview_shop_clean.orders`
CROSS JOIN benchmark
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > ref;
```

<a id="q3"></a>

**ליבה**

### שאלה 2.3 — ממוצע הזמנה לקונה

אילו קונים ב־2025 שילמו בממוצע להזמנה יותר מהממוצע לכל הזמנה בשנה זו? הצג מזהה וממוצע אישי.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה

הצד האישי מחושב אחרי קיבוץ. הצד הכללי משקלל כל הזמנה פעם אחת.

```sql
SELECT
  customer_id,
  AVG(amount) AS buyer_avg
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  customer_id
HAVING
  AVG(amount) > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · ממוצע של ממוצעי לקוחות מעניק משקל שווה לכל לקוח ומשנה את השאלה.

<a id="q22"></a>

**חיזוק לבחירה**

### שאלה 2.22 — הזמנות מול הממוצע

כמה הזמנות בשנת 2025 היו גבוהות מממוצע סכום ההזמנה באותה שנה?

**מה מייצגת שורה בכל שלב** · הזמנה → ספירה אחת

מסננים לפי ממוצע השנה ואז סופרים.

```sql
SELECT
  COUNT(*) AS above_avg_orders
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · גם ללא התאמות מתקבלת שורה אחת עם אפס.

**דרך נוספת**

שתי הדרכים מפרידות בין חישוב הרף לספירה.

```sql
WITH benchmark AS (
  SELECT
    AVG(amount) AS avg_amount
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  COUNT(*) AS above_avg_orders
FROM `interview_shop_clean.orders` AS o
CROSS JOIN benchmark AS b
WHERE
  o.order_date >= DATE '2025-01-01'
  AND o.order_date < DATE '2026-01-01'
  AND o.amount > b.avg_amount;
```


<a id="section-2-2"></a>

## תת־פרק 2.2 — הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה

[לתוכן העניינים](#sections) · [2.4](#q4) · [2.5](#q5) · [2.23](#q23)

להפריד את תקופת הייחוס מתקופת הפלט.

<a id="q4"></a>

**ליבה**

### שאלה 2.4 — רף מהשנה הקודמת

הצג מזהה וסכום להזמנות ב־2025 שעברו את ממוצע סכום ההזמנות ב־2024.

**מה מייצגת שורה בכל שלב** · שתי שנים → הזמנה

מפרידים את גבולות הזמן של הסף משל הפלט.

```sql
SELECT
  order_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
  );
```

**בדיקה ודגש** · אם אין הזמנות ב־2024 אין רף להשוואה ולכן הפלט ריק.

<a id="q5"></a>

**ליבה**

### שאלה 2.5 — דצמבר מול השנה כולה

הצג את מזהי הזמנות דצמבר 2025 שסכומן מעל הממוצע של כל שנת 2025.

**מה מייצגת שורה בכל שלב** · שנה → הזמנה בדצמבר

דצמבר מגביל רק את הפלט.

```sql
SELECT
  order_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND order_date >= DATE '2025-12-01'
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · בדקו שממוצע הייחוס זהה לזה של שאלה 1.

<a id="q23"></a>

**חיזוק לבחירה**

### שאלה 2.23 — השוואת שווי בין שנים

כמה הזמנות בשנת 2025 היו בסכום גבוה מממוצע סכום ההזמנה בשנת 2024?

**מה מייצגת שורה בכל שלב** · שתי שנים → ספירה אחת

הספירה מתייחסת ל־2025 והסף ל־2024.

```sql
SELECT
  COUNT(*) AS order_count
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
  );
```

**בדיקה ודגש** · הבדילו בין אפס התאמות להיעדר נתוני ייחוס.

**דרך נוספת**

אפשר לבדוק את הסף בנפרד לפני הספירה.

```sql
WITH benchmark AS (
  SELECT
    AVG(amount) AS avg_amount
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2024-01-01'
    AND order_date < DATE '2025-01-01'
)
SELECT
  COUNT(*) AS order_count
FROM `interview_shop_clean.orders` AS o
CROSS JOIN benchmark AS b
WHERE
  o.order_date >= DATE '2025-01-01'
  AND o.order_date < DATE '2026-01-01'
  AND o.amount > b.avg_amount;
```


<a id="section-2-3"></a>

## תת־פרק 2.3 — הצמדת מדד כללי לרשומות

[לתוכן העניינים](#sections) · [2.2](#q2)

להציג מדד בשאילתת משנה ב־SELECT ואז להשתמש בו פעמיים באמצעות CTE ו־CROSS JOIN.

<a id="practice3"></a>

### מימוש נוסף · הצגת ממוצע שנתי לצד הזמנה (4.1)

הצג לכל הזמנת 2025 את המזהה, הסכום וממוצע ההזמנות השנתי באותה שורה.

השתמשו בשאילתת משנה סקלרית ב־SELECT. ודאו שכל הזמנה נשמרת פעם אחת.

```sql
SELECT order_id, amount,
       (SELECT AVG(amount)
        FROM `interview_shop_clean.orders`
        WHERE EXTRACT(YEAR FROM order_date) = 2025) AS year_avg
FROM `interview_shop_clean.orders`
WHERE EXTRACT(YEAR FROM order_date) = 2025;
```

<a id="q2"></a>

**ליבה**

### שאלה 2.2 — פער מהממוצע השנתי

לכל הזמנה ב־2025 הצג מזהה, סכום, ממוצע שנתי והפרש חתום של הסכום מהממוצע.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

מצמידים את אותו ערך לכל הזמנה ומשאירים גם פערים שליליים.

```sql
WITH benchmark AS (
  SELECT
    AVG(amount) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  order_id,
  amount,
  ref,
  amount - ref AS gap
FROM `interview_shop_clean.orders`
CROSS JOIN benchmark
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · מספר השורות זהה למספר ההזמנות. סכום הפערים קרוב לאפס.


<a id="section-2-4"></a>

## תת־פרק 2.4 — השוואה למדד המבוסס על אגרגציה קודמת

[לתוכן העניינים](#sections) · [2.6](#q6) · [2.8](#q8) · [2.7](#q7)

לבנות טבלת ביניים ב־FROM ולהגדיר מי תורם לממוצע.

<a id="practice4"></a>

### מימוש נוסף · הוצאה שנתית ממוצעת לקונה (1.28)

מהו ממוצע סך ההוצאה בשנת 2025 בקרב לקוחות שביצעו הזמנה באותה שנה?

השתמשו בשאילתת משנה ב־FROM. בדקו שכל קונה תורם סכום אחד גם אם הזמין פעמים רבות.

```sql
SELECT AVG(total_spending) AS avg_customer_spending
FROM (
    SELECT customer_id, SUM(amount) AS total_spending
    FROM `interview_shop_clean.orders`
    WHERE EXTRACT(YEAR FROM order_date) = 2025
    GROUP BY customer_id
) AS customer_spending;
```

<a id="q6"></a>

**ליבה**

### שאלה 2.6 — תדירות רכישה גבוהה

הצג קונים שמספר הזמנותיהם ב־2025 גבוה מממוצע מספר ההזמנות לקונה באותה שנה ואת מספר ההזמנות שלהם.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה → ממוצע לקונים

בונים שורה לכל קונה כדי לתת לכל קונה משקל שווה.

```sql
WITH counts AS (
  SELECT
    customer_id,
    COUNT(*) AS n
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id
)
SELECT
  customer_id,
  n
FROM counts
WHERE
  n > (
    SELECT
      AVG(n)
    FROM counts
  );
```

**בדיקה ודגש** · לקוחות ללא הזמנות אינם בקבוצת הייחוס.

<a id="q8"></a>

**ליבה**

### שאלה 2.8 — קונים קבועים מעל הממוצע

מבין מי שקנו לפחות שלוש פעמים ב־2025, מי הוציא מעל ממוצע ההוצאה השנתית של אותה קבוצת קונים? הצג מזהה וסכום.

**מה מייצגת שורה בכל שלב** · קונה → קונה זכאי

מגדירים את הזכאות לפני חישוב הממוצע.

```sql
WITH eligible AS (
  SELECT
    customer_id,
    SUM(amount) AS spend,
    COUNT(*) AS n
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id
  HAVING
    COUNT(*) >= 3
)
SELECT
  customer_id,
  spend
FROM eligible
WHERE
  spend > (
    SELECT
      AVG(spend)
    FROM eligible
  );
```

**בדיקה ודגש** · קונה עם שתי הזמנות יקרות אינו משפיע על הסף.

<a id="q7"></a>

**חיזוק לבחירה**

### שאלה 2.7 — הוצאה שנתית מול קוני השנה שעברה

אילו קונים הוציאו ב־2025 יותר מממוצע ההוצאה השנתית לקונה ב־2024? הצג מזהה וסכום.

**מה מייצגת שורה בכל שלב** · קונה בכל שנה → קונה ב־2025

מחשבים בנפרד את סכומי שתי השנים.

```sql
WITH prior AS (
  SELECT
    customer_id,
    SUM(amount) AS spend
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2024-01-01'
    AND order_date < DATE '2025-01-01'
  GROUP BY
    customer_id
)
SELECT
  customer_id,
  SUM(amount) AS spend
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  customer_id
HAVING
  SUM(amount) > (
    SELECT
      AVG(spend)
    FROM prior
  );
```

**בדיקה ודגש** · גם מי שלא קנה ב־2024 זכאי להופיע.

**דרך נוספת**

טבלה אחת של לקוח ושנה מאפשרת לבדוק את שתי אוכלוסיות הקונים.

```sql
WITH yearly AS (
  SELECT
    customer_id,
    EXTRACT(YEAR FROM order_date) AS yr,
    SUM(amount) AS spend
  FROM `interview_shop_clean.orders`
  WHERE
    (
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
    )
    OR (
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
    )
  GROUP BY
    customer_id,
    yr
)
SELECT
  customer_id,
  spend
FROM yearly
WHERE
  yr = 2025
  AND spend > (
    SELECT
      AVG(spend)
    FROM yearly
    WHERE
      yr = 2024
  );
```


<a id="section-2-5"></a>

## תת־פרק 2.5 — השוואה למדד קבוצתי

[לתוכן העניינים](#sections) · [2.9](#q9) · [2.10](#q10) · [2.11](#q11)

לחשב מדד לכל קבוצה ולחבר במפתח המתאים בלי לשכפל שורות.

<a id="q9"></a>

**ליבה**

### שאלה 2.9 — הזמנות מעל הממוצע האישי

הצג מזהה הזמנה, לקוח וסכום להזמנות 2025 הגבוהות מממוצע ההזמנות של אותו לקוח ב־2025.

**מה מייצגת שורה בכל שלב** · הזמנה → לקוח → הזמנה

יוצרים ממוצע אחד ללקוח ומחברים לפי המזהה.

```sql
WITH refs AS (
  SELECT
    customer_id,
    AVG(amount) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id
)
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
JOIN refs
  USING (customer_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > ref;
```

**בדיקה ודגש** · לקוח עם הזמנה אחת לא יעבור את הסף. הזמנות ללא לקוח מזוהה אינן נכללות.

**דרך נוספת**

זו שאילתת משנה מתואמת. חזרו אליה אחרי שאלה 12 ובדקו שהרף מחושב עבור הלקוח בשורה החיצונית.

```sql
SELECT
  a.order_id,
  a.customer_id,
  a.amount
FROM `interview_shop_clean.orders` AS a
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND a.amount > (
    SELECT
      AVG(z.amount)
    FROM `interview_shop_clean.orders` AS z
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND z.customer_id = a.customer_id
  );
```

<a id="q10"></a>

**ליבה**

### שאלה 2.10 — שינוי מול ההיסטוריה האישית

הצג מזהה הזמנה, לקוח וסכום להזמנות 2025 מעל הממוצע האישי ב־2024. כלול רק לקוחות שקנו בשתי השנים.

**מה מייצגת שורה בכל שלב** · לקוח ב־2024 → הזמנה ב־2025

שומרים את החיבור הקודם ומחליפים את אוכלוסיית הייחוס.

```sql
WITH refs AS (
  SELECT
    customer_id,
    AVG(amount) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2024-01-01'
    AND order_date < DATE '2025-01-01'
  GROUP BY
    customer_id
)
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
JOIN refs
  USING (customer_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > ref;
```

**בדיקה ודגש** · לקוח ללא היסטוריה אינו מקבל ממוצע אפס.

<a id="q11"></a>

**ליבה**

### שאלה 2.11 — הוצאה חריגה בערוץ

לכל קונה שהוציא ב־2025 יותר מממוצע ההוצאה לקונה בערוץ הגיוס שלו הצג ערוץ, מזהה וסך הוצאה.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה → ערוץ → קונה

מסכמים לכל קונה ורק אז מחשבים את ממוצע הערוץ.

```sql
WITH buyers AS (
  SELECT
    customer_id,
    channel,
    SUM(amount) AS spend
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id,
    channel
), refs AS (
  SELECT
    channel,
    AVG(spend) AS ref
  FROM buyers
  GROUP BY
    channel
)
SELECT
  a.channel,
  a.customer_id,
  a.spend
FROM buyers AS a
JOIN refs AS z
  ON a.channel IS NOT DISTINCT FROM z.channel
WHERE
  a.spend > z.ref;
```

**בדיקה ודגש** · ערוץ עם קונה אחד לא יניב קונה חריג.


<a id="section-2-6"></a>

## תת־פרק 2.6 — השוואה התלויה ברשומה הנוכחית

[לתוכן העניינים](#sections) · [2.12](#q12) · [2.29](#q29)

לזהות את ההפניה מהשאילתה הפנימית לרשומה החיצונית ואת השפעתה על קבוצת ההשוואה.

<a id="q12"></a>

**ליבה**

### שאלה 2.12 — מחירי קטלוג בתוך קטגוריה

הצג מזהה מוצר, קטגוריה ומחיר למוצרים שמחיר המחירון שלהם מעל הממוצע בקטגוריה.

**מה מייצגת שורה בכל שלב** · מוצר → מוצר

שאילתת המשנה משתמשת בקטגוריה של המוצר הנבדק.

```sql
SELECT
  a.product_id,
  a.category,
  a.price
FROM `interview_shop_clean.products` AS a
WHERE
  a.price > (
    SELECT
      AVG(z.price)
    FROM `interview_shop_clean.products` AS z
    WHERE
      z.category = a.category
  );
```

**בדיקה ודגש** · הכינויים מונעים השוואה שגויה של העמודה לעצמה.

<a id="practice6"></a>

### מימוש נוסף · הזמנות מעל הממוצע האישי (2.9)

חזרו לשאלה 2.9 אחרי 2.12.

ממשו באמצעות שאילתת משנה מתואמת. השוו את מזהי ההזמנות לפתרון הראשון.

בדקו מול [החלופה המתואמת](#q9).

<a id="q29"></a>

**ליבה**

### שאלה 2.29 — מחיר מוצר מול יתר מוצרי הקטגוריה

לכל מוצר, הצג את מזהה המוצר, מחיר המחירון שלו ומחיר המחירון הממוצע של יתר המוצרים באותה קטגוריה. אם אין מוצרים נוספים בקטגוריה, הצג ערך חסר.

מחשבים ממוצע עבור הקטגוריה של המוצר הנוכחי ומוציאים רק את המזהה שלו.

```sql
SELECT p.product_id, p.price,
       (SELECT AVG(other.price)
        FROM `interview_shop_clean.products` AS other
        WHERE other.category IS NOT DISTINCT FROM p.category
          AND other.product_id <> p.product_id) AS avg_other_products
FROM `interview_shop_clean.products` AS p;
```

**בדיקה** · במחירים 100, 100 ו־300 שני המוצרים הראשונים מקבלים 200 והשלישי מקבל 100. מוצר יחיד נשמר עם NULL. קטגוריות חסרות נחשבות לקבוצה אחת.


<a id="section-2-7"></a>

## תת־פרק 2.7 — תרגול עצמאי משולב

[לתוכן העניינים](#sections) · [2.24](#q24) · [2.26](#q26) · [2.13](#q13)

להבחין בין סינון רשומות לספירה מותנית ולנמק את סדר החישובים. 2.13 נדחית לאחר 6.9.

<a id="q24"></a>

**ליבה**

### שאלה 2.24 — מחיר עסקה מול מחירון הקטגוריה

הצג מזהה הזמנה ומספר שורה לכל פריט ב־2025 שמחיר היחידה שלו גבוה מממוצע מחירי המחירון של כל מוצרי הקטגוריה.

**מה מייצגת שורה בכל שלב** · קטגוריה → שורת פריט

את הרף מחשבים מהקטלוג כדי שמוצר פופולרי לא יקבל משקל יתר.

```sql
WITH refs AS (
  SELECT
    category,
    AVG(price) AS ref
  FROM `interview_shop_clean.products`
  GROUP BY
    category
)
SELECT
  order_id,
  line_id
FROM `interview_shop_clean.order_items`
JOIN `interview_shop_clean.orders`
  USING (order_id)
JOIN `interview_shop_clean.products`
  USING (product_id)
JOIN refs
  USING (category)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND unit_price > ref;
```

**בדיקה ודגש** · שתי שורות של אותו מוצר הן שתי עסקאות נפרדות.

<a id="q26"></a>

**שילוב**

### שאלה 2.26 — קונים מעל ממוצע הערוץ

לכל ערוץ גיוס שבו היו קונים בשנת 2025, כמה מהם הוציאו באותה שנה סכום כולל גבוה מממוצע סך ההוצאה לקונה באותו ערוץ?

**מה מייצגת שורה בכל שלב** · קונה → השוואה → ערוץ

מצמידים ממוצע לכל קונה ואז סופרים התאמות בכל ערוץ.

```sql
WITH customer_totals AS (
  SELECT
    o.customer_id,
    c.channel,
    SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c
    USING (customer_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    o.customer_id,
    c.channel
), channel_avg AS (
  SELECT
    channel,
    AVG(total_spend) AS avg_spend
  FROM customer_totals
  GROUP BY
    channel
)
SELECT
  t.channel,
  COUNTIF(t.total_spend > a.avg_spend) AS above_avg_buyers
FROM customer_totals AS t
JOIN channel_avg AS a
  ON t.channel IS NOT DISTINCT FROM a.channel
GROUP BY
  t.channel;
```

**בדיקה ודגש** · ערוץ עם קונה יחיד צריך להישאר עם אפס.

**דרך נוספת**

חיבור ממוצעים וחלון שקולים בהינתן ערוץ מוגדר לכל קונה.

```sql
SELECT
  t.channel,
  COUNTIF(t.total_spend > a.avg_spend) AS above_avg_buyers
FROM (
  SELECT
    o.customer_id,
    c.channel,
    SUM(o.amount) AS total_spend
  FROM `interview_shop_clean.orders` AS o
  JOIN `interview_shop_clean.customers` AS c
    USING (customer_id)
  WHERE
    o.order_date >= DATE '2025-01-01'
    AND o.order_date < DATE '2026-01-01'
  GROUP BY
    o.customer_id,
    c.channel
) AS t
JOIN (
  SELECT
    channel,
    AVG(total_spend) AS avg_spend
  FROM (
    SELECT
      o.customer_id,
      c.channel,
      SUM(o.amount) AS total_spend
    FROM `interview_shop_clean.orders` AS o
    JOIN `interview_shop_clean.customers` AS c
      USING (customer_id)
    WHERE
      o.order_date >= DATE '2025-01-01'
      AND o.order_date < DATE '2026-01-01'
    GROUP BY
      o.customer_id,
      c.channel
  ) AS customer_totals
  GROUP BY
    channel
) AS a
  ON t.channel IS NOT DISTINCT FROM a.channel
GROUP BY
  t.channel;
```

<a id="q13"></a>

**שילוב מאוחר אחרי 6.9**

### שאלה 2.13 — שיא אישי חדש

אילו הזמנות ב־2025 גבוהות מכל הזמנה קודמת של אותו לקוח בכל התקופה? דרושה הזמנה קודמת. הצג מזהה הזמנה ולקוח.

**מה מייצגת שורה בכל שלב** · היסטוריה משתנה → הזמנה

לכל הזמנה מחפשים את המקסימום שקדם לה לפי יום ואז מזהה.

```sql
SELECT
  a.order_id,
  a.customer_id
FROM `interview_shop_clean.orders` AS a
JOIN `interview_shop_clean.orders` AS z
  ON z.customer_id = a.customer_id
  AND (
    z.order_date < a.order_date
    OR (
      z.order_date = a.order_date AND z.order_id < a.order_id
    )
  )
WHERE
  a.order_date >= DATE '2025-01-01'
  AND a.order_date < DATE '2026-01-01'
GROUP BY
  a.order_id,
  a.customer_id,
  a.amount
HAVING
  a.amount > MAX(z.amount);
```

**בדיקה ודגש** · החיבור הפנימי משאיר רק הזמנות עם היסטוריה. לכל הזמנה בודקים רק הזמנות מוקדמות יותר. השיטה עלולה לייצר זוגות רבים.

**חלופת העשרה רק לאחר לימוד מסגרות ב־8.5**

חלופת העמקה לאחר לימוד חלונות. המסגרת מסתיימת בשורה הקודמת.

```sql
WITH history AS (
  SELECT
    *,
    MAX(amount) OVER (
      PARTITION BY customer_id
      ORDER BY order_date, order_id
      ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
    ) AS prior_max
  FROM `interview_shop_clean.orders`
  WHERE
    customer_id IS NOT NULL
)
SELECT
  order_id,
  customer_id
FROM history
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > prior_max;
```
