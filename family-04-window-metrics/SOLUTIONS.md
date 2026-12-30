# משפחה 4 — הצמדה והשוואה למדדים באמצעות חלון | פתרונות לעיון

[מסלול הלימוד](../LEARNING-PATH.md) · [סכמה וכללים](../SCHEMA.md) · [מפת מעבר](../MIGRATION.md)

14 שאלות. סדר הלימוד נקבע במסלול. כל הזמנים לפי UTC. אין צורך במיון אלא אם צוין אחרת.

הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. מכנה אפס מחזיר NULL.

אגרגציה כללית מחזירה שורה אחת. קיבוץ מחזיר שורה לקבוצה. חלון שומר על כל שורת קלט ומצמיד לה ערך לפני סינון התוצאה. ב־4.11 הקלט לחלון כבר מסוכם למוצר.

<a id="sections"></a>

## תוכן עניינים

- [4.1 — הצמדת מדדים לרשומות](#section-4-1) · 4.1–4.6
- [4.2 — סינון רשומות לפי מדדים מחושבים](#section-4-2) · 4.7–4.14

4.3 היא שאלת חיזוק לבחירה.

<a id="section-4-1"></a>

## תת־פרק 4.1 — הצמדת מדדים לרשומות

[לתוכן העניינים](#sections) · [4.1](#q1) · [4.2](#q2) · [4.3](#q3) · [4.4](#q4) · [4.5](#q5) · [4.6](#q6)

<a id="q1"></a>

**ליבה** · Beginner

### שאלה 4.1 — הצמדת הממוצע הכללי לכל רשומה

הצג לכל הזמנת 2025 את המזהה, הסכום וממוצע ההזמנות השנתי באותה שורה.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

חלון ריק כולל את כל השורות אחרי סינון השנה.

```sql
SELECT
  order_id,
  amount,
  AVG(amount) OVER () AS year_avg
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · לעומת שאלה 2.2 אין צורך לחבר טבלת סיכום. מספר ההזמנות נשמר.

<a id="q2"></a>

**ליבה** · Beginner

### שאלה 4.2 — הצמדת ממוצע הקבוצה לכל רשומה

לכל הזמנה שביצע לקוח מזוהה בשנת 2025 הצג את מזהה ההזמנה, מזהה הלקוח, סכום ההזמנה וממוצע סכומי ההזמנות של אותו לקוח בשנת 2025, כולל ההזמנה הנוכחית.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

כל הזמנה נשארת בשורה משלה. הממוצע מחושב בנפרד לכל לקוח.

```sql
SELECT
  order_id,
  customer_id,
  amount,
  AVG(amount) OVER (PARTITION BY customer_id) AS customer_avg_amount
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL;
```

**בדיקה ודגש** · ללקוח עם שתי הזמנות בסכומים 100 ו־300 יופיע 200 בשתי השורות, גם אם ללקוחות אחרים ממוצע שונה.

<a id="q3"></a>

**חיזוק לבחירה** · Beginner

### שאלה 4.3 — הצמדת כמה מדדים מאותה קבוצה לכל רשומה

לכל הזמנת 2025 של לקוח מזוהה הצג מזהה הזמנה, לקוח, סכום, ממוצע אישי ומספר הזמנות אישי באותה שנה.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

מחלקים את השורות ללקוחות בלי לצמצם לשורה לכל לקוח.

```sql
SELECT
  order_id,
  customer_id,
  amount,
  AVG(amount) OVER (PARTITION BY customer_id) AS personal_avg,
  COUNT(*) OVER (PARTITION BY customer_id) AS n
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL;
```

**בדיקה ודגש** · ללא סינון, כל המזהים החסרים היו חולקים חלון אחד.

<a id="q4"></a>

**ליבה** · Intermediate

### שאלה 4.4 — הצמדת ספירה מותנית תוך שמירה על כל הרשומות

לכל הזמנה שביצע לקוח מזוהה בשנת 2025 הצג את מזהה ההזמנה, מזהה הלקוח, סכום ההזמנה ומספר ההזמנות של אותו לקוח בשנת 2025 שסכומן גבוה מ־1,000. הצג גם הזמנות בסכומים נמוכים יותר או שווים ל־1,000. אם ללקוח אין הזמנות מעל הסף, הצג 0.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

הסף קובע אילו הזמנות מוסיפות 1 לספירה. סינון לפי הסכום היה מסיר הזמנות שצריכות להופיע בפלט.

```sql
SELECT
  order_id,
  customer_id,
  amount,
  SUM(CASE WHEN amount > 1000 THEN 1 ELSE 0 END) OVER (PARTITION BY customer_id) AS customer_high_order_count
FROM `interview_shop_clean.orders`
WHERE order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL;
```

**בדיקה ודגש** · ללקוח עם הזמנות בסכומים 900, 1,000 ו־1,200 יופיע 1 בשלוש השורות.

ב־BigQuery אפשר להחליף את הביטוי המותנה ב־`COUNTIF(amount > 1000) OVER (PARTITION BY customer_id)`.

<a id="q5"></a>

**ליבה** · Intermediate

### שאלה 4.5 — הצמדת ממוצע לפי מאפיין מטבלה אחרת

לכל הזמנה שביצע לקוח מזוהה בשנת 2025 הצג את מזהה ההזמנה, ערוץ הגיוס, סכום ההזמנה וממוצע סכומי ההזמנות בערוץ באותה שנה.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה עם ערוץ

לכל לקוח שורה אחת בטבלת הלקוחות. החיבור מוסיף את הערוץ ושומר על שורה אחת להזמנה מזוהה.

```sql
SELECT
  order_id,
  channel,
  amount,
  AVG(amount) OVER (PARTITION BY channel) AS channel_avg
FROM `interview_shop_clean.orders`
JOIN `interview_shop_clean.customers` USING (customer_id)
WHERE order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · בערוץ שבו לקוח הזמין ב־100 וב־200 ולקוח אחר ב־600, הממוצע בכל שלוש השורות הוא 300.

<a id="q6"></a>

**ליבה** · Intermediate

### שאלה 4.6 — הצמדת ממוצע הסכומים לקבוצות שעברו סף ספירה

לכל לקוח מזוהה שביצע לפחות חמש הזמנות ב־2025 הצג מזהה לקוח, סך הוצאה שנתי וממוצע ההוצאה השנתית בקרב כל הלקוחות שעמדו באותו סף.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה → קונה פעיל

מסכמים לכל לקוח ומסננים קבוצות באמצעות HAVING. החלון מקבל שורה אחת לכל קונה שעבר את הסף.

```sql
WITH active_buyers AS (
  SELECT customer_id, SUM(amount) AS annual_spend
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
    AND customer_id IS NOT NULL
  GROUP BY customer_id
  HAVING COUNT(*) >= 5
)
SELECT
  customer_id,
  annual_spend,
  AVG(annual_spend) OVER () AS active_buyer_avg
FROM active_buyers;
```

**בדיקה ודגש** · אם שלושה לקוחות הזמינו 4, 5 ו־8 פעמים והוציאו בהתאמה 900, 500 ו־700, רק שני האחרונים יוצגו ולשניהם ממוצע 600.

<a id="section-4-2"></a>

## תת־פרק 4.2 — סינון רשומות לפי מדדים מחושבים

[לתוכן העניינים](#sections) · [4.7](#q7) · [4.8](#q8) · [4.9](#q9) · [4.10](#q10) · [4.11](#q11) · [4.12](#q12) · [4.13](#q13) · [4.14](#q14)

<a id="q7"></a>

**ליבה** · Intermediate

### שאלה 4.7 — סינון רשומות לפי ממוצע הקבוצה שאליה הן שייכות

הצג הזמנות 2025 של לקוחות מזוהים שמעל הממוצע האישי השנתי. החזר מזהה הזמנה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה מסוננת

חוזרים במכוון לשאלה 2.9. QUALIFY מסנן אחרי חישוב החלון.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL
QUALIFY
  amount > AVG(amount) OVER (PARTITION BY customer_id);
```

**בדיקה ודגש** · שתי הדרכים משוות לאותה שנה ומחריגות מזהה לקוח חסר.

**חלופה עם חלון ו־CTE**

```sql
WITH tagged AS (
  SELECT order_id, customer_id, amount,
    AVG(amount) OVER (PARTITION BY customer_id) AS personal_avg
  FROM `interview_shop_clean.orders`
  WHERE order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
    AND customer_id IS NOT NULL
)
SELECT order_id, customer_id, amount
FROM tagged
WHERE amount > personal_avg;
```

**חלופה עם חיבור**

בטבלה הנגזרת יש שורה לכל לקוח. אפשר להשוות את מזהי ההזמנות לאלה שנמצאו בשאלה 2.9.

```sql
SELECT
  a.order_id,
  a.customer_id,
  a.amount
FROM `interview_shop_clean.orders` AS a
JOIN (
  SELECT
    customer_id,
    AVG(amount) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id
) AS z
  USING (customer_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount > ref;
```

<a id="q8"></a>

**ליבה** · Intermediate

### שאלה 4.8 — סינון תקופה קצרה לפי ממוצע הקבוצה בתקופה רחבה יותר

הצג מזהי הזמנות דצמבר 2025 מעל ממוצע הלקוח לכל 2025. כלול רק לקוחות מזוהים.

**מה מייצגת שורה בכל שלב** · שנה מלאה → דצמבר

מחשבים בחלון על השנה המלאה ומצמצמים לחודש בשלב הבא.

```sql
WITH tagged AS (
  SELECT
    order_id,
    order_date,
    amount,
    AVG(amount) OVER (PARTITION BY customer_id) AS ref
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
    AND customer_id IS NOT NULL
)
SELECT
  order_id
FROM tagged
WHERE
  order_date >= DATE '2025-12-01' AND amount > ref;
```

**בדיקה ודגש** · סינון מוקדם לדצמבר ישנה גם את הממוצע.

<a id="q9"></a>

**ליבה** · Intermediate

### שאלה 4.9 — סינון לפי שני ממוצעים בחלוקות שונות

הצג מזהי הזמנות ב־2025 מעל ממוצע ההזמנות האישי וגם מעל ממוצע ההזמנות בערוץ הגיוס, באותה שנה.

**מה מייצגת שורה בכל שלב** · הזמנה → שני ממוצעי הזמנות

כל הזמנה מקבלת משקל שווה גם בממוצע הערוץ.

```sql
SELECT
  order_id
FROM `interview_shop_clean.orders`
JOIN `interview_shop_clean.customers`
  USING (customer_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  amount > AVG(amount) OVER (PARTITION BY customer_id)
  AND amount > AVG(amount) OVER (PARTITION BY channel);
```

**בדיקה ודגש** · בשאלה 4.12 כל לקוח מקבל משקל שווה. כאן לקוח פעיל משפיע יותר.

<a id="q10"></a>

**ליבה** · Intermediate

### שאלה 4.10 — סינון לפי ממוצע הסכומים לאחר השלמת ערכים חסרים באפס

הצג מזהה וכמות להזמנות 2025 שמספר היחידות בהן מעל הממוצע להזמנה באותה שנה. הזמנה בלי פריטים נחשבת לאפס.

**מה מייצגת שורה בכל שלב** · שורת חיבור → הזמנה → הזמנה מסוננת

`LEFT JOIN` שומר גם הזמנות ללא פריטים. `COALESCE` נותן להן אפס יחידות כדי שייכללו בממוצע.

```sql
WITH baskets AS (
  SELECT
    order_id,
    COALESCE(SUM(quantity), 0) AS units
  FROM `interview_shop_clean.orders`
  LEFT JOIN `interview_shop_clean.order_items`
    USING (order_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    order_id
)
SELECT
  *
FROM baskets
QUALIFY
  units > AVG(units) OVER ();
```

**בדיקה ודגש** · בדקו שסל ריק מקטין את הממוצע.

<a id="q11"></a>

**ליבה** · Advanced

### שאלה 4.11 — סינון סכומים לפי הממוצע בתוך כל קבוצה

הצג קטגוריה, מזהה והכנסה לפני הנחות למוצרים שמכרו ב־2025 מעל ממוצע ההכנסות למוצר שנמכר בקטגוריה שלהם.

**מה מייצגת שורה בכל שלב** · שורת פריט → מוצר → מוצר מסונן

החלון פועל על שורה לכל מוצר.

```sql
WITH totals AS (
  SELECT
    product_id,
    category,
    SUM(quantity * unit_price) AS sales
  FROM `interview_shop_clean.order_items`
  JOIN `interview_shop_clean.products`
    USING (product_id)
  JOIN `interview_shop_clean.orders`
    USING (order_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    product_id,
    category
)
SELECT
  category,
  product_id,
  sales
FROM totals
QUALIFY
  sales > AVG(sales) OVER (PARTITION BY category);
```

**בדיקה ודגש** · מוצרים ללא מכירות אינם חלק מהממוצע. מוצר שנמכר במאה שורות מקבל אותו משקל כמו מוצר שנמכר בשורה אחת.

<a id="q12"></a>

**ליבה** · Advanced

### שאלה 4.12 — סינון סכומים לפי ממוצע הקבוצה והממוצע הכללי

אילו קונים ב־2025 הוציאו מעל ממוצע הקונים בערוץ שלהם וגם מעל ממוצע כלל הקונים? הצג מזהה, ערוץ וסכום.

**מה מייצגת שורה בכל שלב** · קונה → שני ספי ייחוס

שני החלונות משתמשים באותה טבלת קונים ובחלוקות שונות.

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
)
SELECT
  customer_id,
  channel,
  spend
FROM buyers
QUALIFY
  spend > AVG(spend) OVER () AND spend > AVG(spend) OVER (PARTITION BY channel);
```

**בדיקה ודגש** · חשבו את שני הספים לפני הסרת קונים. כל קונה תורם סכום אחד, גם אם ביצע עשר הזמנות. ב־4.9 כל הזמנה תורמת בנפרד.

<a id="q13"></a>

**שילוב** · Advanced

### שאלה 4.13 — סינון לפי ממוצע הקבוצה וממוצע כללי מתקופה אחרת

הצג מזהי הזמנות של לקוחות מזוהים ב־2025 שמעל הממוצע האישי של 2025 וגם מעל ממוצע כלל ההזמנות ב־2024.

**מה מייצגת שורה בכל שלב** · הזמנה → בדיקת שני ספים

שומרים את התנאי ההיסטורי לאחר חישוב הממוצע האישי.

```sql
SELECT
  order_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL
QUALIFY
  amount > AVG(amount) OVER (PARTITION BY customer_id)
  AND amount > (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
  );
```

**בדיקה ודגש** · העברת הסף ההיסטורי ל־WHERE הייתה מצמצמת את הקבוצה בחלון. למשל, בהזמנות 100 ו־300 וברף היסטורי 150, הממוצע האישי הוא 200. סינון מוקדם ישאיר רק 300 ויגרום להזמנה להיכשל בהשוואה לעצמה.

<a id="q14"></a>

**ליבה** · Advanced

### שאלה 4.14 — סינון לפי ממוצע יתר הרשומות בקבוצה

אילו הזמנות ב־2025 של לקוחות מזוהים הגיעו לפחות לפי שניים מממוצע יתר הזמנות הלקוח באותה שנה? דרושה עוד הזמנה. הצג מזהה הזמנה.

**מה מייצגת שורה בכל שלב** · הזמנה → יתר הזמנות הלקוח

מפחיתים את ערך השורה מהסכום ואחד מהספירה.

```sql
WITH stats AS (
  SELECT
    order_id,
    amount,
    SUM(amount) OVER (PARTITION BY customer_id) AS total,
    COUNT(*) OVER (PARTITION BY customer_id) AS n
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
    AND customer_id IS NOT NULL
)
SELECT
  order_id
FROM stats
WHERE
  n > 1 AND amount >= 2 * SAFE_DIVIDE(total - amount, n - 1);
```

**בדיקה ודגש** · מוציאים רק את ההזמנה הנוכחית גם אם יש עוד הזמנה בסכום זהה. עבור 100, 100 ו־200, ממוצע היתר להזמנה של 200 הוא 100 ולכן היא עומדת בסף בדיוק. לקוח עם הזמנה אחת מוחרג כי אין לו בסיס להשוואה.
