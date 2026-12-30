# משפחה 5 — שיעורים ויחסים | פתרונות לעיון

[מסלול הלימוד](../LEARNING-PATH.md) · [סכמה וכללים](../SCHEMA.md) · [מפת מעבר](../MIGRATION.md)

23 שאלות. סדר הלימוד נקבע במסלול. כל הזמנים לפי UTC. אין צורך במיון אלא אם צוין אחרת.

הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. מכנה אפס מחזיר NULL.

הגדירו את יחידת הספירה ואת אוכלוסיית המכנה לפני בחירת המונה. השוו בין 5.14 ל־5.15 ובין 5.9 ל־4.10.

<a id="sections"></a>

## תוכן עניינים

- [5.1 — הגדרת המונה והמכנה](#section-5-1) · 1, 2, 3, 21
- [5.2 — שיעורים לפי קבוצות ויחידות ספירה](#section-5-2) · 13, 14, 15
- [5.3 — זכאות המבוססת על מדד מחושב](#section-5-3) · 4, 5
- [5.4 — שימור אוכלוסיית המכנה](#section-5-4) · 6, 7, 8, 16, 17
- [5.5 — יחסים בין מקורות ורמות פירוט](#section-5-5) · 9, 10
- [5.6 — יחס כולל, ממוצע יחסים וממוצע משוקלל](#section-5-6) · 11, 12
- [5.7 — תרגול עצמאי משולב](#section-5-7) · 18, 19, 20, 22, 23

<a id="section-5-1"></a>

## תת־פרק 5.1 — הגדרת המונה והמכנה

[לתוכן העניינים](#sections) · [5.1](#q1) · [5.2](#q2) · [5.3](#q3) · [5.21](#q21)

להגדיר מי זכאי להיכלל במכנה ומה נחשב הצלחה.

<a id="q1"></a>

**חיזוק לבחירה**

### שאלה 5.1 — ביקורים עם הוספה לסל

מה אחוז הביקורים האנושיים ב־2025 שבהם נרשמה הוספה לסל? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ביקור → אחוז אחד

מונים ביקורים עם מועד סל ידוע מתוך כלל הביקורים האנושיים.

```sql
SELECT
  COUNT(cart_at) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(cart_at), COUNT(*)) AS pct
FROM `interview_shop_clean.visits`
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00';
```

**בדיקה ודגש** · אותו אדם יכול לתרום כמה ביקורים.

<a id="q2"></a>

**ליבה**

### שאלה 5.2 — מעבר מסל לקופה

מבין ביקורי 2025 עם הוספה לסל, באיזה אחוז נרשמה גם הגעה לקופה באותו ביקור? אין דרישה לסדר הפעולות. הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ביקור עם סל → אחוז אחד

הסל קובע את הזכאות למכנה. הקופה קובעת את המונה.

```sql
SELECT
  COUNT(checkout_at) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(checkout_at), COUNT(*)) AS pct
FROM `interview_shop_clean.visits`
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND cart_at IS NOT NULL;
```

**בדיקה ודגש** · ביקור עם קופה ללא סל אינו במכנה.

<a id="q3"></a>

**ליבה**

### שאלה 5.3 — מבקרים שקנו

איזה אחוז מהלקוחות המזוהים שביקרו בביקור אנושי ב־2025 ביצעו לפחות ביקור ממיר אחד באותה שנה? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ביקורים → מבקרים ייחודיים

סופרים מזהי לקוח ייחודיים בשני הצדדים.

```sql
SELECT
  COUNT(DISTINCT IF(order_id IS NOT NULL, customer_id, NULL)) AS numerator,
  COUNT(DISTINCT customer_id) AS denominator,
  100 * SAFE_DIVIDE(
    COUNT(DISTINCT IF(order_id IS NOT NULL, customer_id, NULL)),
    COUNT(DISTINCT customer_id)
  ) AS pct
FROM `interview_shop_clean.visits`
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND customer_id IS NOT NULL;
```

**בדיקה ודגש** · שלושה ביקורים של לקוח אחד תורמים אחד למכנה.

**דרך נוספת**

סיכום לכל מבקר מאפשר לבדוק מי בדיוק נכנס למונה.

```sql
WITH customers_seen AS (
  SELECT
    customer_id,
    COUNT(order_id) > 0 AS converted
  FROM `interview_shop_clean.visits`
  WHERE
    NOT is_bot
    AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
    AND customer_id IS NOT NULL
  GROUP BY
    customer_id
)
SELECT
  COUNT(IF(converted, 1, NULL)) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(IF(converted, 1, NULL)), COUNT(*)) AS pct
FROM customers_seen;
```

<a id="q21"></a>

**חיזוק לבחירה**

### שאלה 5.21 — חלק הניסיונות שלא נקשרו להזמנה

מתוך ניסיונות התשלום הכושלים ב־2025, איזה אחוז נרשם ללא הזמנה משויכת? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ניסיון כושל → אחוז

הכישלון מגדיר זכאות, וחסרון מזהה ההזמנה מגדיר את המונה.

```sql
SELECT
  COUNTIF(order_id IS NULL) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(order_id IS NULL), COUNT(*)) AS pct
FROM `interview_shop_clean.payments`
WHERE
  attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND status = 'failed';
```

**בדיקה ודגש** · ספירת מזהי הזמנה במכנה תוציא בדיוק את הקבוצה המבוקשת.


<a id="section-5-2"></a>

## תת־פרק 5.2 — שיעורים לפי קבוצות ויחידות ספירה

[לתוכן העניינים](#sections) · [5.13](#q13) · [5.14](#q14) · [5.15](#q15)

להבחין בין ספירת אירועים לספירת אנשים באותו ערוץ.

<a id="q13"></a>

**שילוב**

### שאלה 5.13 — המרות לפי ערוץ

לכל ערוץ גיוס שבו היו ביקורים אנושיים בשנת 2025, הצג את מספר הביקורים, מספר הביקורים שהובילו להזמנה ואת שיעור ההמרה באחוזים. חשב את המדדים רק לביקורים שניתן לשייך ללקוח בעל ערוץ, כולל unknown.

**מה מייצגת שורה בכל שלב** · ביקור → ערוץ

משייכים לפי מזהה לקוח וסופרים כל ביקור אנושי פעם אחת. המרה נקבעת לפי מזהה הזמנה בביקור.

```sql
SELECT
  c.channel,
  COUNT(*) AS visits,
  COUNTIF(v.order_id IS NOT NULL) AS conversions,
  100 * SAFE_DIVIDE(COUNTIF(v.order_id IS NOT NULL), COUNT(*)) AS conversion_pct
FROM `interview_shop_clean.visits` AS v
JOIN `interview_shop_clean.customers` AS c
  USING (customer_id)
WHERE
  v.started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND v.started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND v.is_bot = FALSE
GROUP BY
  c.channel;
```

**בדיקה ודגש** · ביקור אנונימי אינו ניתן לשיוך לערוץ לקוח. unknown הוא ערך ערוץ לגיטימי.

<a id="q14"></a>

**ליבה**

### שאלה 5.14 — כישלונות תשלום בערוצי גיוס

לכל ערוץ שבו היו ניסיונות תשלום ב־2025, מה אחוז הניסיונות הכושלים מתוך כלל הניסיונות של לקוחות הערוץ? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ניסיון → ערוץ

מקשרים את הניסיון לפי הלקוח כדי לכלול כישלונות ללא הזמנה.

```sql
SELECT
  channel,
  COUNTIF(status = 'failed') AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(status = 'failed'), COUNT(*)) AS pct
FROM `interview_shop_clean.payments`
JOIN `interview_shop_clean.customers`
  USING (customer_id)
WHERE
  attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY
  channel;
```

**בדיקה ודגש** · כל ניסיון מקבל משקל שווה, גם בניסיונות חוזרים.

<a id="q15"></a>

**ליבה**

### שאלה 5.15 — לקוחות עם כישלון תשלום

לכל ערוץ שבו היו ניסיונות תשלום ב־2025, מה אחוז הלקוחות שחוו כישלון מבין הלקוחות שניסו לשלם? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ניסיון → לקוחות בערוץ

אותו מקור כמו בשאלה 14, אך כאן יחידת הספירה היא לקוח.

```sql
SELECT
  channel,
  COUNT(DISTINCT IF(status = 'failed', customer_id, NULL)) AS numerator,
  COUNT(DISTINCT customer_id) AS denominator,
  100 * SAFE_DIVIDE(
    COUNT(DISTINCT IF(status = 'failed', customer_id, NULL)),
    COUNT(DISTINCT customer_id)
  ) AS pct
FROM `interview_shop_clean.payments`
JOIN `interview_shop_clean.customers`
  USING (customer_id)
WHERE
  attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY
  channel;
```

**בדיקה ודגש** · לקוח שנכשל ואחר כך הצליח עדיין נכלל במונה.

**דרך נוספת**

מאחדים תחילה את כל הניסיונות של אותו לקוח לדגל אחד.

```sql
WITH clients AS (
  SELECT
    channel,
    customer_id,
    COUNTIF(status = 'failed') > 0 AS failed
  FROM `interview_shop_clean.payments`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
  GROUP BY
    channel,
    customer_id
)
SELECT
  channel,
  COUNTIF(failed) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(failed), COUNT(*)) AS pct
FROM clients
GROUP BY
  channel;
```


<a id="section-5-3"></a>

## תת־פרק 5.3 — זכאות המבוססת על מדד מחושב

[לתוכן העניינים](#sections) · [5.4](#q4) · [5.5](#q5)

לחשב פעילות לקונה לפני קביעת הזכאות.

<a id="q4"></a>

**חיזוק לבחירה**

### שאלה 5.4 — קונים בתדירות גבוהה

איזה אחוז מקוני 2025 הזמינו לפחות ארבע פעמים באותה שנה? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה → אחוז

נדרשת שורה אחת לקונה לפני בדיקת הסף.

```sql
WITH buyers AS (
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
)
SELECT
  COUNTIF(n >= 4) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(n >= 4), COUNT(*)) AS pct
FROM buyers;
```

**בדיקה ודגש** · המכנה כולל גם קונים חד פעמיים.

<a id="q5"></a>

**ליבה**

### שאלה 5.5 — הוצאה גבוהה בקרב קונים חוזרים

מבין קוני 2025 שביצעו לפחות שתי הזמנות, איזה אחוז הוציאו לפחות 5,000 בסך הכול? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · קונה חוזר → אחוז

הסף הראשון קובע את המכנה ורק השני את המונה.

```sql
WITH buyers AS (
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
    COUNT(*) >= 2
)
SELECT
  COUNTIF(spend >= 5000) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(spend >= 5000), COUNT(*)) AS pct
FROM buyers;
```

**בדיקה ודגש** · קונה יחיד שהוציא 8,000 בהזמנה אחת לא ייספר.


<a id="section-5-4"></a>

## תת־פרק 5.4 — שימור אוכלוסיית המכנה

[לתוכן העניינים](#sections) · [5.6](#q6) · [5.7](#q7) · [5.8](#q8) · [5.16](#q16) · [5.17](#q17)

לשמור את הבסיס גם ללא פעילות ולהבחין בין אפס הצלחות למכנה אפס.

<a id="q6"></a>

**ליבה**

### שאלה 5.6 — רכישה בקרב נרשמי ינואר

איזה אחוז מהלקוחות שנרשמו בינואר 2025 קנו לפחות פעם אחת עד סוף הנתונים, כולל מרץ 2026? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · נרשם → אחוז

שומרים את כל הנרשמים ומצרפים רשימת קונים ייחודית.

```sql
SELECT
  COUNT(b.customer_id) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(b.customer_id), COUNT(*)) AS pct
FROM `interview_shop_clean.customers` AS c
LEFT JOIN (
  SELECT DISTINCT
    customer_id
  FROM `interview_shop_clean.orders`
) AS b
  ON b.customer_id = c.customer_id
WHERE
  signup_date >= DATE '2025-01-01'
  AND signup_date < DATE '2025-02-01';
```

**בדיקה ודגש** · רכישה בפברואר עדיין מזכה. טווח ההרשמה חל על הלקוח בלבד.

<a id="q7"></a>

**חיזוק לבחירה**

### שאלה 5.7 — חזרת קונים משנה לשנה

איזה אחוז מקוני 2024 קנו גם ב־2025? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · קונה בשנה הראשונה → אחוז

החיתוך הוא המונה. המכנה קבוע לפי השנה הראשונה.

```sql
WITH base AS (
  SELECT DISTINCT
    customer_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2024-01-01'
    AND order_date < DATE '2025-01-01'
), later AS (
  SELECT DISTINCT
    customer_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  COUNT(z.customer_id) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(z.customer_id), COUNT(*)) AS pct
FROM base AS a
LEFT JOIN later AS z
  ON a.customer_id = z.customer_id;
```

**בדיקה ודגש** · החלפת כיוון החיבור מודדת שאלה אחרת.

**דרך נוספת**

הדגלים מאפשרים להשוות את שתי התקופות עבור כל לקוח בלי לחבר רשימות.

```sql
WITH flags AS (
  SELECT
    customer_id,
    COUNTIF(
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
    ) > 0 AS prior,
    COUNTIF(
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
    ) > 0 AS recent
  FROM `interview_shop_clean.orders`
  GROUP BY
    customer_id
)
SELECT
  COUNT(IF(prior AND recent, 1, NULL)) AS numerator,
  COUNT(IF(prior, 1, NULL)) AS denominator,
  100 * SAFE_DIVIDE(COUNT(IF(prior AND recent, 1, NULL)), COUNT(IF(prior, 1, NULL))) AS pct
FROM flags;
```

<a id="q8"></a>

**חיזוק לבחירה**

### שאלה 5.8 — הכנסה לנרשם

כמה הכנסה ב־2025 התקבלה בממוצע לכל לקוח שנרשם לפני 2025, כולל מי שלא הזמין? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · נרשם ותיק → סכום ללקוח

שומרים גם לקוח ללא פעילות, שתורם אפס לסכום ואחד למכנה.

```sql
SELECT
  COALESCE(SUM(spend), 0) AS numerator,
  COUNT(*) AS denominator,
  SAFE_DIVIDE(COALESCE(SUM(spend), 0), COUNT(*)) AS ratio
FROM `interview_shop_clean.customers`
LEFT JOIN (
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
)
  USING (customer_id)
WHERE
  signup_date < DATE '2025-01-01';
```

**בדיקה ודגש** · הכנסה לקונה בלבד תיתן מכנה קטן יותר אם יש לא פעילים.

<a id="q16"></a>

**חיזוק לבחירה**

### שאלה 5.16 — שיעור רכישה בערוצים

לכל ערוץ גיוס שקיים בקרב הנרשמים לפני 2025, מה אחוז הנרשמים האלה שביצעו הזמנה ב־2025? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · נרשם ותיק → ערוץ

טבלת הלקוחות מגדירה את כל הזכאים בכל ערוץ.

```sql
SELECT
  channel,
  COUNT(x.customer_id) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(x.customer_id), COUNT(*)) AS pct
FROM `interview_shop_clean.customers` AS c
LEFT JOIN (
  SELECT DISTINCT
    customer_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
) AS x
  ON x.customer_id = c.customer_id
WHERE
  signup_date < DATE '2025-01-01'
GROUP BY
  channel;
```

**בדיקה ודגש** · ערוץ בלי רכישה נשמר עם אפס אחוזים.

<a id="q17"></a>

**ליבה**

### שאלה 5.17 — המרת סלים בערוצים פעילים

לכל ערוץ עם ביקורים אנושיים מזוהים ב־2025, איזה אחוז מהביקורים עם סל הובילו להזמנה באותו ביקור? השאר ערוצים בלי סלים. הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · ביקור → ערוץ

מגדירים את שני המדדים בתוך הסיכום כדי לשמר גם ערוץ ללא סל.

```sql
SELECT
  channel,
  COUNTIF(cart_at IS NOT NULL AND order_id IS NOT NULL) AS numerator,
  COUNT(cart_at) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(cart_at IS NOT NULL AND order_id IS NOT NULL), COUNT(cart_at)) AS pct
FROM `interview_shop_clean.visits`
JOIN `interview_shop_clean.customers`
  USING (customer_id)
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
GROUP BY
  channel;
```

**בדיקה ודגש** · אפס סלים מחזיר NULL. סלים ללא הזמנה מחזירים 0%.


<a id="section-5-5"></a>

## תת־פרק 5.5 — יחסים בין מקורות ורמות פירוט

[לתוכן העניינים](#sections) · [5.9](#q9) · [5.10](#q10)

לסכם כל מקור ביחידה המתאימה לפני החלוקה.

<a id="q9"></a>

**חיזוק לבחירה**

### שאלה 5.9 — יחידות להזמנה

כמה יחידות בממוצע היו בהזמנת 2025, כולל הזמנות ללא פריטים? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · פריט → יחידות להזמנה

היחידות נמדדות בפריטים וההזמנות נספרות פעם אחת.

```sql
SELECT
  COALESCE(SUM(quantity), 0) AS numerator,
  COUNT(DISTINCT order_id) AS denominator,
  SAFE_DIVIDE(COALESCE(SUM(quantity), 0), COUNT(DISTINCT order_id)) AS ratio
FROM `interview_shop_clean.orders`
LEFT JOIN `interview_shop_clean.order_items`
  USING (order_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · ממוצע הכמות לשורת פריט נותן משקל יתר לסלים מרובי שורות.

**דרך נוספת**

כאשר כל שורה מייצגת הזמנה אחת, ממוצע פשוט שקול ליחס המבוקש.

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
  COALESCE(SUM(units), 0) AS numerator,
  COUNT(*) AS denominator,
  AVG(units) AS ratio
FROM baskets;
```

<a id="q10"></a>

**ליבה**

### שאלה 5.10 — עומס תשלומים ביחס למכירות

מה היחס בין מספר כל ניסיונות התשלום ב־2025 למספר ההזמנות שהושלמו ב־2025, גם אם אין קשר ישיר ביניהם? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · שני סיכומים → יחס אחד

שתי האוכלוסיות עצמאיות. לכל מקור מסנן זמן משלו.

```sql
WITH attempts AS (
  SELECT
    COUNT(*) AS tries
  FROM `interview_shop_clean.payments`
  WHERE
    attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
), purchases AS (
  SELECT
    COUNT(*) AS orders_n
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  tries AS numerator,
  orders_n AS denominator,
  SAFE_DIVIDE(tries, orders_n) AS ratio
FROM attempts
CROSS JOIN purchases;
```

**בדיקה ודגש** · היחס עשוי להיות גדול מאחד. אין כאן הסתברות.


<a id="section-5-6"></a>

## תת־פרק 5.6 — יחס כולל, ממוצע יחסים וממוצע משוקלל

[לתוכן העניינים](#sections) · [5.11](#q11) · [5.12](#q12)

לקבוע אם המשקל שייך לחודש, לביקור או ליחידה שנמכרה.

<a id="q11"></a>

**ליבה**

### שאלה 5.11 — חודש טיפוסי לעומת הביקור הטיפוסי

הצג את אחוז ההמרה מכלל הביקורים האנושיים ב־2025 ואת הממוצע הפשוט של אחוזי ההמרה בחודשים פעילים.

**מה מייצגת שורה בכל שלב** · ביקור → חודש → שנה

ביחס הכולל כל ביקור שווה משקל. בממוצע החודשי כל חודש שווה משקל.

```sql
WITH months AS (
  SELECT
    DATE_TRUNC(DATE(started_at), MONTH) AS m,
    COUNT(order_id) AS wins,
    COUNT(*) AS n
  FROM `interview_shop_clean.visits`
  WHERE
    NOT is_bot
    AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  GROUP BY
    m
)
SELECT
  100 * SAFE_DIVIDE(SUM(wins), SUM(n)) AS overall_pct,
  100 * AVG(SAFE_DIVIDE(wins, n)) AS mean_month_pct
FROM months;
```

**בדיקה ודגש** · בחודשים עם 1 מתוך 1 ו־0 מתוך 9, התשובות הן 10% ו־50%.

<a id="q12"></a>

**ליבה**

### שאלה 5.12 — מחיר ליחידה שנמכרה

מה מחיר המכירה הממוצע ליחידה לפני הנחות בשנת 2025, כאשר כל יחידה מקבלת משקל שווה? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · פריט → מחיר משוקלל

מכפילים כל מחיר בכמות לפני הסכימה.

```sql
SELECT
  SUM(unit_price * quantity) AS numerator,
  SUM(quantity) AS denominator,
  SAFE_DIVIDE(SUM(unit_price * quantity), SUM(quantity)) AS ratio
FROM `interview_shop_clean.orders`
JOIN `interview_shop_clean.order_items`
  USING (order_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · יחידה ב־100 ושלוש ב־20 נותנות 40 ליחידה.


<a id="section-5-7"></a>

## תת־פרק 5.7 — תרגול עצמאי משולב

[לתוכן העניינים](#sections) · [5.18](#q18) · [5.19](#q19) · [5.20](#q20) · [5.22](#q22) · [5.23](#q23)

לבחור מכנה ולהגן עליו מכפילויות ומתקופות ללא פעילות.

<a id="q18"></a>

**חיזוק לבחירה**

### שאלה 5.18 — הזמנות עם מוצרי ספרים

איזה אחוז מכלל הזמנות 2025 כלל לפחות פריט Books אחד, כולל הזמנות בלי פריטים במכנה? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · הזמנה → אחוז

מסמנים כל הזמנה פעם אחת גם אם יש בה מספר ספרים.

```sql
SELECT
  COUNT(x.order_id) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNT(x.order_id), COUNT(*)) AS pct
FROM `interview_shop_clean.orders` AS a
LEFT JOIN (
  SELECT DISTINCT
    order_id
  FROM `interview_shop_clean.order_items`
  JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    category = 'Books'
) AS x
  ON x.order_id = a.order_id
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה ודגש** · שתי שורות Books באותו סל תורמות אחת.

<a id="q19"></a>

**חיזוק לבחירה**

### שאלה 5.19 — רכישות נוספות לאחר שנת הבסיס

מבין קוני 2024 שהזמינו בה לפחות פעמיים, איזה אחוז ביצעו לפחות שתי הזמנות גם ב־2025? הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · לקוח פעיל בשנת הבסיס → אחוז

מחשבים מספר הזמנות בכל שנה ורק אז מגבילים את קהל הבסיס.

```sql
WITH activity AS (
  SELECT
    customer_id,
    COUNTIF(
      order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
    ) AS n4,
    COUNTIF(
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
    ) AS n5
  FROM `interview_shop_clean.orders`
  GROUP BY
    customer_id
)
SELECT
  COUNTIF(n5 >= 2) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(n5 >= 2), COUNT(*)) AS pct
FROM activity
WHERE
  n4 >= 2;
```

**בדיקה ודגש** · לקוח עם רכישה אחת ב־2025 נשאר במכנה בלבד.

<a id="q20"></a>

**ליבה**

### שאלה 5.20 — שינוי בהכנסה השנתית

לכל ערוץ עם מכירה באחת השנים 2024–2025, חשב אחוז שינוי בהכנסה מ־2024 ל־2025 יחסית להכנסה בשנת 2024. שנה ללא מכירות שווה אפס. הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · הזמנה → שתי הכנסות לערוץ → שינוי

מחלקים את ההפרש בהכנסת שנת הבסיס.

```sql
WITH yearly AS (
  SELECT
    channel,
    SUM(
      IF(
        order_date >= DATE '2024-01-01'
        AND order_date < DATE '2025-01-01',
        amount,
        0
      )
    ) AS prior,
    SUM(
      IF(
        order_date >= DATE '2025-01-01'
        AND order_date < DATE '2026-01-01',
        amount,
        0
      )
    ) AS recent
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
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
    channel
)
SELECT
  channel,
  recent - prior AS numerator,
  prior AS denominator,
  100 * SAFE_DIVIDE(recent - prior, prior) AS pct
FROM yearly;
```

**בדיקה ודגש** · ערוץ חדש מקבל NULL. ערוץ שאיבד את כל ההכנסה מקבל מינוס 100%.

<a id="q22"></a>

**שילוב**

### שאלה 5.22 — קונים מקטגוריות שונות

לכל ערוץ עם קוני 2025, מה אחוז הקונים שרכשו בשנה זו משתי קטגוריות שונות לפחות? כלול במכנה גם קונים ללא פריטים. הצג גם מונה ומכנה.

**מה מייצגת שורה בכל שלב** · פריטים → קונה → ערוץ

סופרים קטגוריות שונות לאורך כל הזמנות הקונה. אחר כך בודקים את הסף.

```sql
WITH profiles AS (
  SELECT
    channel,
    customer_id,
    COUNT(DISTINCT category) AS n
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  LEFT JOIN `interview_shop_clean.order_items`
    USING (order_id)
  LEFT JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    channel,
    customer_id
)
SELECT
  channel,
  COUNTIF(n >= 2) AS numerator,
  COUNT(*) AS denominator,
  100 * SAFE_DIVIDE(COUNTIF(n >= 2), COUNT(*)) AS pct
FROM profiles
GROUP BY
  channel;
```

**בדיקה ודגש** · שתי קטגוריות בהזמנות שונות מספיקות. ספירה לפי הזמנה תשנה את התשובה.

<a id="q23"></a>

**ליבה**

### שאלה 5.23 — תרומת מוצר לקטגוריה

לכל מוצר שנמכר ב־2025 הצג מזהה, קטגוריה, הכנסה לפני הנחות ואחוז מהכנסות הקטגוריה.

**מה מייצגת שורה בכל שלב** · מוצר → סך קטגוריה לצד מוצר

שומרים את המוצר בשורה ומצמידים את מכנה הקטגוריה.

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
  product_id,
  category,
  sales,
  100 * SAFE_DIVIDE(sales, SUM(sales) OVER (PARTITION BY category)) AS pct
FROM totals;
```

**בדיקה ודגש** · בקטגוריה עם הכנסות חיוביות האחוזים מסתכמים ל־100.
