# משפחה 7 — השלמת אוכלוסייה | פתרונות לעיון

[סכמה וכללי עבודה](../SCHEMA.md) · [מסלול הלימוד](../LEARNING-PATH.md)

הטבלאות מתארות את שלבי החישוב הלוגיים. אפשר לבדוק כל טבלת ביניים באמצעות בחירה ממנה במקום השאילתה הסופית.

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 7.1 — שימור ישויות ללא פעילות](#section-7-1) · שאלות 1–2
- [תת־פרק 7.2 — שימור קבוצות ומפתחות](#section-7-2) · שאלות 3–4
- [תת־פרק 7.3 — לוח מלא ומכפלת ממדים](#section-7-3) · שאלות 5–6
- [תת־פרק 7.4 — אוכלוסייה מוגבלת וכללים מובנים](#section-7-4) · שאלות 7–8
- [תת־פרק 7.5 — שילוב מקורות על לוח מלא](#section-7-5) · שאלות 9–10

<a id="section-7-1"></a>

## תת־פרק 7.1 — שימור ישויות ללא פעילות

**מטרת הלימוד** · להבחין בין אפס לערך חסר ולהצמיד מדד אישי או כללי באמצעות שאילתת משנה ב־SELECT.

[לתוכן העניינים](#sections)

<a id="q1"></a>

### שאלה 7.1 — פעילות שנתית לכל לקוח

לכל לקוח רשום הצג מזהה ומספר הזמנות ב־2025. הצג אפס גם למי שלא קנה.

**מה מייצגת שורה בכל שלב** · לקוח והזמנותיו → לקוח

מגדירים קודם מי חייב להישאר. מגבילים את תאריך ההזמנה בתוך החיבור וסופרים מפתח של הזמנה.

```sql
SELECT
  c.customer_id,
  COUNT(o.order_id) AS n
FROM `interview_shop_clean.customers` AS c
LEFT JOIN `interview_shop_clean.orders` AS o
  ON o.customer_id = c.customer_id
  AND order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  c.customer_id;
```

**בדיקה** · לקוח שקנה רק ב־2024 צריך לקבל אפס. COUNT(*) היה סופר את שורת הלקוח.

**דרך נוספת** · שאילתת משנה מתואמת בתוך SELECT מחזירה ספירה לכל לקוח. היא מקושרת למזהה שבשורה החיצונית.

```sql
SELECT
  c.customer_id,
  (
    SELECT
      COUNT(*)
    FROM `interview_shop_clean.orders` AS o
    WHERE
      o.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  ) AS n
FROM `interview_shop_clean.customers` AS c;
```

<a id="q2"></a>

### שאלה 7.2 — שווי הזמנה בקרב לקוחות רשומים

לכל לקוח רשום הצג מזהה, הכנסה וממוצע הזמנה ב־2025. בהיעדר הזמנות ההכנסה אפס והממוצע חסר. הוסף לכל שורה את ממוצע כלל ההזמנות באותה שנה.

**מה מייצגת שורה בכל שלב** · שורה להזמנה → מדדי לקוח וממוצע כללי

הכנסה ניתנת לסכימה גם כשאין פעילות. לממוצע ללא תצפיות אין ערך. השאילתה הפנימית אינה תלויה בלקוח.

```sql
SELECT
  c.customer_id,
  COALESCE(SUM(o.amount), 0) AS revenue,
  AVG(o.amount) AS personal_avg,
  (
    SELECT
      AVG(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  ) AS overall_avg
FROM `interview_shop_clean.customers` AS c
LEFT JOIN `interview_shop_clean.orders` AS o
  ON o.customer_id = c.customer_id
  AND order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  c.customer_id;
```

**בדיקה** · הממוצע הכללי אמור להיות זהה בכל השורות. לקוח עם הזמנה אחת בסכום אפס שונה מלקוח ללא הזמנות.


<a id="section-7-2"></a>

## תת־פרק 7.2 — שימור קבוצות ומפתחות

**מטרת הלימוד** · לקבוע מאיזה מקור תגיע רשימת הקבוצות השלמה.

[לתוכן העניינים](#sections)

<a id="q3"></a>

### שאלה 7.3 — לקוחות ללא רכישה מול לקוחות קונים

לכל ערוץ גיוס שקיים בטבלת הלקוחות, כמה לקוחות ביצעו לפחות הזמנה אחת בשנת 2025 וכמה לא ביצעו אף הזמנה באותה שנה?

**מה מייצגת שורה בכל שלב** · לקוח → ערוץ

מצמצמים את ההזמנות לרשימת קונים ייחודית. כך כל לקוח נספר פעם אחת.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `buyers` | `orders` | קונה ייחודי |

```sql
WITH buyers AS (
  SELECT DISTINCT
    customer_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  channel,
  COUNT(b.customer_id) AS buyers,
  COUNTIF(b.customer_id IS NULL) AS non_buyers
FROM `interview_shop_clean.customers` AS c
LEFT JOIN buyers AS b
  ON b.customer_id = c.customer_id
GROUP BY
  channel;
```

**בדיקה** · סכום שתי העמודות בכל ערוץ שווה למספר הלקוחות בערוץ. זהו תרגיל 38 ממאגר האגרגציות.

**דרך נוספת** · בדיקת הקיום היא עמודה ב־SELECT. שימוש בה כתנאי סינון היה מעלים את הלא־קונים.

```sql
WITH flags AS (
  SELECT
    channel,
    EXISTS(
      SELECT
        1
      FROM `interview_shop_clean.orders` AS o
      WHERE
        o.customer_id = c.customer_id
        AND order_date >= DATE '2025-01-01'
        AND order_date < DATE '2026-01-01'
    ) AS bought
  FROM `interview_shop_clean.customers` AS c
)
SELECT
  channel,
  COUNTIF(bought) AS buyers,
  COUNTIF(NOT bought) AS non_buyers
FROM flags
GROUP BY
  channel;
```

<a id="q4"></a>

### שאלה 7.4 — תמונת הקטלוג

הצג לכל מוצר בקטלוג מזהה ויחידות שנמכרו ב־2025. הצג גם מוצרים שלא נמכרו.

**מה מייצגת שורה בכל שלב** · שורות פריט → מוצר → קטלוג מלא

הזמן שייך להזמנה. מסכמים את שורות הפריט בתקופה ואז משלימים מהקטלוג.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `sold` | `orders`, `order_items` | מוצר שנמכר |

```sql
WITH sold AS (
  SELECT
    product_id,
    SUM(quantity) AS units
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.order_items`
    USING (order_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    product_id
)
SELECT
  product_id,
  COALESCE(units, 0) AS units
FROM `interview_shop_clean.products`
LEFT JOIN sold
  USING (product_id);
```

**בדיקה** · מוצר שנמכר רק בדצמבר 2024 נשאר עם אפס.


<a id="section-7-3"></a>

## תת־פרק 7.3 — לוח מלא ומכפלת ממדים

**מטרת הלימוד** · ליצור גם צירופים שאינם מופיעים בנתוני הפעילות.

[לתוכן העניינים](#sections)

<a id="q5"></a>

### שאלה 7.5 — דוח הכנסה חודשי מלא

הצג חודש והכנסה לכל אחד מ־12 חודשי 2025, כולל אפסים, בסדר כרונולוגי.

**מה מייצגת שורה בכל שלב** · לוח חודשים וסיכום מכירות → חודש

מייצרים מערך תאריכי התחלה. UNNEST יוצר שורה לכל חודש גם בלי הזמנה.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `totals` | `orders` | חודש עם הכנסה |
| `series` | `months`, `totals` | חודש כולל אפס פעילות |

```sql
WITH months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), totals AS (
  SELECT
    DATE_TRUNC(order_date, MONTH) AS mon,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    mon
), series AS (
  SELECT
    mon,
    COALESCE(revenue, 0) AS revenue
  FROM months
  LEFT JOIN totals
    USING (mon)
)
SELECT
  mon,
  revenue
FROM series
ORDER BY
  mon;
```

**בדיקה** · גם כשהטבלה ריקה מתקבלות 12 שורות. תאריך הסיום של המערך כלול.

<a id="q6"></a>

### שאלה 7.6 — כל ערוץ בכל חודש

הצג ערוץ, חודש והכנסה לכל צירוף של ערוץ מהלקוחות וחודש ב־2025. הצג אפס בהיעדר הכנסה.

**מה מייצגת שורה בכל שלב** · ערוצים × חודשים → צירוף עם הכנסה

יוצרים רשימת ערוצים ייחודית לפני המכפלה. מצרפים מכירות לפי שני המפתחות.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `channels` | `customers` | ערוץ קיים |
| `months` |  | חודש קלנדרי |
| `sales` | `orders`, `customers` | ערוץ בחודש מכירה |
| `panel` | `channels`, `months`, `sales` | ערוץ בחודש כולל חודשים ריקים |

```sql
WITH channels AS (
  SELECT DISTINCT
    channel
  FROM `interview_shop_clean.customers`
), months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), sales AS (
  SELECT
    channel,
    DATE_TRUNC(order_date, MONTH) AS mon,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    channel,
    mon
), panel AS (
  SELECT
    c.channel,
    m.mon,
    COALESCE(s.revenue, 0) AS revenue
  FROM channels AS c
  CROSS JOIN months AS m
  LEFT JOIN sales AS s
    ON s.channel IS NOT DISTINCT FROM c.channel AND s.mon = m.mon
)
SELECT
  channel,
  mon,
  revenue
FROM panel;
```

**בדיקה** · אם יש שלושה ערוצים צפויות 36 שורות. ודאו שסך ההכנסה נשמר.


<a id="section-7-4"></a>

## תת־פרק 7.4 — אוכלוסייה מוגבלת וכללים מובנים

**מטרת הלימוד** · לייצר רק את הצירופים התקפים ולפרוס רשימת יעדים מובנית.

[לתוכן העניינים](#sections)

<a id="q7"></a>

### שאלה 7.7 — חודשי פעילות אפשריים

לכל לקוח הצג מזהה, חודש ומספר הזמנות בכל חודש ב־2025 מחודש ההרשמה ואילך. לקוח ותיק זכאי מינואר. אל תציג חודשים קודמים להרשמה.

**מה מייצגת שורה בכל שלב** · לקוח וחודש זכאי → ספירה

תנאי ההרשמה מגביל את הלוח עצמו. תנאי המכירה שייך לסיכום בלבד.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `counts` | `orders` | לקוח בחודש עם הזמנות |

```sql
WITH months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), counts AS (
  SELECT
    customer_id,
    DATE_TRUNC(order_date, MONTH) AS mon,
    COUNT(*) AS n
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id,
    mon
)
SELECT
  c.customer_id,
  m.mon,
  COALESCE(a.n, 0) AS n
FROM `interview_shop_clean.customers` AS c
JOIN months AS m
  ON m.mon >= DATE_TRUNC(c.signup_date, MONTH)
LEFT JOIN counts AS a
  ON a.customer_id = c.customer_id AND a.mon = m.mon;
```

**בדיקה** · מי שנרשם ב־31 בדצמבר מקבל שורת דצמבר אחת גם ללא הזמנות.

<a id="q8"></a>

### שאלה 7.8 — יעדים רבעוניים ומכירות

לרבעונים 1, 2 ו־4 של 2025 הוגדרו יעדים של 100,000, 120,000 ו־150,000 בהתאמה. הצג רק לרבעונים עם יעד את מספר הרבעון, היעד, ההכנסה וההפרש הכנסה פחות יעד.

**מה מייצגת שורה בכל שלב** · רשימת יעדים → רבעון עם יעד

רשימת STRUCT כוללת מספר רבעון וסכום. פריסת המערך מגדירה את האוכלוסייה.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `targets` |  | רבעון עם יעד |
| `actual` | `orders` | רבעון עם הכנסה |

```sql
WITH targets AS (
  SELECT
    t.qtr,
    t.goal
  FROM UNNEST([
    STRUCT(1 AS qtr, 100000 AS goal),
    STRUCT(2 AS qtr, 120000 AS goal),
    STRUCT(4 AS qtr, 150000 AS goal)
  ]) AS t
), actual AS (
  SELECT
    EXTRACT(QUARTER FROM order_date) AS qtr,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    qtr
)
SELECT
  qtr,
  goal,
  COALESCE(revenue, 0) AS revenue,
  COALESCE(revenue, 0) - goal AS gap
FROM targets
LEFT JOIN actual
  USING (qtr);
```

**בדיקה** · רבעון 3 אינו בדוח גם אם היו מכירות. בלי הכנסה הפער שווה למינוס היעד.


<a id="section-7-5"></a>

## תת־פרק 7.5 — שילוב מקורות על לוח מלא

**מטרת הלימוד** · לבדוק שכל סיכום מחזיר לכל היותר שורה למפתח בלוח.

[לתוכן העניינים](#sections)

<a id="q9"></a>

### שאלה 7.9 — המרה בכל ערוץ וחודש

לכל ערוץ מהלקוחות ולכל חודש ב־2025 הצג ערוץ, חודש, מספר ביקורים אנושיים מזוהים, מספר ביקורים ממירים ואחוז המרה.

**מה מייצגת שורה בכל שלב** · ביקור → ערוץ וחודש → לוח מלא

סופרים ביקורים לפני ההצמדה ללוח. אין מזהה הזמנה בביקור שלא המיר.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `channels` | `customers` | ערוץ קיים |
| `months` |  | חודש קלנדרי |
| `traffic` | `visits`, `customers` | ערוץ בחודש עם ביקורים |

```sql
WITH channels AS (
  SELECT DISTINCT
    channel
  FROM `interview_shop_clean.customers`
), months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), traffic AS (
  SELECT
    channel,
    DATE_TRUNC(DATE(started_at), MONTH) AS mon,
    COUNT(*) AS n,
    COUNT(order_id) AS wins
  FROM `interview_shop_clean.visits`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    NOT is_bot
    AND DATE(started_at) BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
  GROUP BY
    channel,
    mon
)
SELECT
  c.channel,
  m.mon,
  COALESCE(t.n, 0) AS visits,
  COALESCE(t.wins, 0) AS conversions,
  100 * SAFE_DIVIDE(t.wins, t.n) AS pct
FROM channels AS c
CROSS JOIN months AS m
LEFT JOIN traffic AS t
  ON t.channel IS NOT DISTINCT FROM c.channel AND t.mon = m.mon;
```

**בדיקה** · חודש ללא ביקורים מקבל שתי ספירות אפס ואחוז חסר. ביקורים ללא המרה נותנים אפס אחוזים.

<a id="q10"></a>

### שאלה 7.10 — קניות ותקלות בחודש

לכל לקוח ולכל חודש ב־2025 החל מחודש ההרשמה שלו או מינואר 2025, המאוחר מביניהם, הצג מזהה, חודש, הכנסה ומספר ניסיונות תשלום כושלים באותו חודש, גם אם לא שויכו להזמנה.

**מה מייצגת שורה בכל שלב** · לוח זכאות ושני סיכומים → לקוח וחודש

כל מקור משתמש בתאריך שלו. מול הלוח נדרשת לכל היותר התאמה אחת מכל מקור.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `eligible` | `customers`, `months` | לקוח בחודש זכאי |
| `purchases` | `orders` | לקוח בחודש רכישה |
| `failures` | `payments` | לקוח בחודש עם כישלונות |

```sql
WITH months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), eligible AS (
  SELECT
    customer_id,
    mon
  FROM `interview_shop_clean.customers`
  JOIN months
    ON mon >= DATE_TRUNC(signup_date, MONTH)
), purchases AS (
  SELECT
    customer_id,
    DATE_TRUNC(order_date, MONTH) AS mon,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    customer_id,
    mon
), failures AS (
  SELECT
    customer_id,
    DATE_TRUNC(DATE(attempted_at), MONTH) AS mon,
    COUNT(*) AS n
  FROM `interview_shop_clean.payments`
  WHERE
    status = 'failed'
    AND DATE(attempted_at) BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
  GROUP BY
    customer_id,
    mon
)
SELECT
  customer_id,
  mon,
  COALESCE(revenue, 0) AS revenue,
  COALESCE(n, 0) AS failed
FROM eligible
LEFT JOIN purchases
  USING (customer_id, mon)
LEFT JOIN failures
  USING (customer_id, mon);
```

**בדיקה** · מספר השורות זהה ל־7.7. שתי הזמנות ושלושה כישלונות באותו חודש אינם שש הזמנות.
