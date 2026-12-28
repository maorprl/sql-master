# משפחה 7 — רצף אירועים | פתרונות לעיון

[סכמה וכללי עבודה](../SCHEMA.md) · [מסלול הלימוד](../LEARNING-PATH.md)

הטבלאות מתארות את שלבי החישוב הלוגיים. אפשר לבדוק כל טבלת ביניים באמצעות בחירה ממנה במקום השאילתה הסופית.

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 7.1 — אירוע קודם ואירוע הבא](#section-7-1) · שאלות 1–2
- [תת־פרק 7.2 — סינון לפני ואחרי מציאת השכן](#section-7-2) · שאלות 3–4
- [תת־פרק 7.3 — ערכי קצה והיסטים](#section-7-3) · שאלות 5–6
- [תת־פרק 7.4 — חלון על תוצאה של חלון קודם](#section-7-4) · שאלות 7–8
- [תת־פרק 7.5 — תרגול עצמאי ברצפים](#section-7-5) · שאלות 9–10

<a id="section-7-1"></a>

## תת־פרק 7.1 — אירוע קודם ואירוע הבא

**מטרת הלימוד** · להגדיר סדר מלא ולחשב מרחק בין אירועים סמוכים.

[לתוכן העניינים](#sections)

<a id="q1"></a>

### שאלה 7.1 — מחיר הקנייה הקודמת

לכל הזמנה ב־2025 הצג לקוח, מזהה הזמנה, סכום וסכום ההזמנה הקודמת של הלקוח באותה שנה.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה עם קודמת

כל לקוח מתחיל רצף חדש. באותו יום מזהה גבוה מציין סדר מאוחר יותר.

```sql
SELECT
  customer_id,
  order_id,
  amount,
  LAG(amount) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה** · הערך הקודם של ההזמנה הראשונה חסר. אל תהפכו אותו לאפס.

<a id="q2"></a>

### שאלה 7.2 — ימים עד הרכישה הבאה

לכל הזמנת 2025 הצג מזהה הזמנה, לקוח ומספר ימים עד ההזמנה הבאה באותה שנה. השאר חסר כשאין הזמנה נוספת.

**מה מייצגת שורה בכל שלב** · הזמנה → תאריך הבא → פער

מתקדמים שורה אחת בתוך הלקוח ומחסרים את התאריך הנוכחי מהבא.

```sql
SELECT
  order_id,
  customer_id,
  DATE_DIFF(
    LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id),
    order_date,
    DAY
  ) AS days_to_next
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה** · שתי הזמנות באותו יום נותנות פער אפס. ההזמנה האחרונה מקבלת NULL.


<a id="section-7-2"></a>

## תת־פרק 7.2 — סינון לפני ואחרי מציאת השכן

**מטרת הלימוד** · לזהות מתי מסנן הפלט עלול למחוק היסטוריה נחוצה.

[לתוכן העניינים](#sections)

<a id="q3"></a>

### שאלה 7.3 — קנייה קודמת מעבר לגבול השנה

עבור כל הזמנת 2025 הצג מזהה הזמנה, לקוח ומזהה ההזמנה הקודמת שלו בכל ההיסטוריה, גם אם הייתה בשנה קודמת.

**מה מייצגת שורה בכל שלב** · כל ההיסטוריה → הזמנות השנה

את המסנן התחתון דוחים עד שהערך הקודם כבר חושב.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `history` | `orders` | הזמנה עם מזהה הקודמת |

```sql
WITH history AS (
  SELECT
    customer_id,
    order_id,
    order_date,
    LAG(order_id) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date < DATE '2026-01-01'
)
SELECT
  order_id,
  customer_id,
  prev_id
FROM history
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה** · קנייה ב־31 בדצמבר יכולה להיות הקודמת של קנייה ב־1 בינואר.

**דרך נוספת** · QUALIFY מסנן אחרי חישוב החלון. הפתרון הראשון מצמצם מראש את העתיד שאינו נחוץ.

```sql
SELECT
  order_id,
  customer_id,
  LAG(order_id) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_id
FROM `interview_shop_clean.orders`
QUALIFY
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

<a id="q4"></a>

### שאלה 7.4 — ירידה בשווי ההזמנה

הצג לקוח ומזהה הזמנה לכל קנייה ב־2025 שסכומה נמוך מהקנייה הקודמת של אותו לקוח באותה שנה.

**מה מייצגת שורה בכל שלב** · הזמנה → ירידה

משווים ישירות לשורה הקודמת ומסננים לאחר החלון.

```sql
SELECT
  customer_id,
  order_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  amount < LAG(amount) OVER (PARTITION BY customer_id ORDER BY order_date, order_id);
```

**בדיקה** · הזמנה ראשונה וסכום שווה אינם ירידה.


<a id="section-7-3"></a>

## תת־פרק 7.3 — ערכי קצה והיסטים

**מטרת הלימוד** · להגדיר במפורש מסגרת או היסט ולבדוק שוויון בתאריכים.

[לתוכן העניינים](#sections)

<a id="q5"></a>

### שאלה 7.5 — הקנייה הפותחת והמסיימת

לצד כל הזמנת 2025 הצג מזהה הזמנה, לקוח, סכום ההזמנה הראשונה שלו בשנה וסכום האחרונה.

**מה מייצגת שורה בכל שלב** · הזמנה → ערכי קצה של הלקוח

עם סדר בחלון, מסגרת ברירת המחדל עלולה להסתיים בשורה הנוכחית. מציינים במפורש את סוף חלוקת הלקוח.

```sql
SELECT
  order_id,
  customer_id,
  FIRST_VALUE(amount) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS first_amount,
  LAST_VALUE(amount) OVER (
    PARTITION BY customer_id
    ORDER BY order_date, order_id
    ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
  ) AS last_amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

**בדיקה** · ברצף 100, 300, 200 כל שורה צריכה להציג 100 ו־200. בדקו במיוחד את שורת האמצע.

**דרך נוספת** · הראשון בסדר הפוך הוא האחרון בסדר המקורי. הופכים את שני המפתחות.

```sql
SELECT
  order_id,
  customer_id,
  FIRST_VALUE(amount) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS first_amount,
  FIRST_VALUE(amount) OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS last_amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

<a id="q6"></a>

### שאלה 7.6 — שלוש קניות בעלייה

הצג מזהי לקוח והזמנה בכל פעם שב־2025 סכומי שלוש ההזמנות הרצופות האחרונות, כולל הנוכחית, עלו ממש בכל מעבר.

**מה מייצגת שורה בכל שלב** · הזמנה → שתי קודמות → בדיקה

בודקים שני מעברים ולא רק שההזמנה הנוכחית גבוהה מזו שלפני שתיים.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `seq` | `orders` | אירוע עם נתוני שכנים |

```sql
WITH seq AS (
  SELECT
    customer_id,
    order_id,
    amount,
    LAG(amount) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS p1,
    LAG(amount, 2) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS p2
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  customer_id,
  order_id
FROM seq
WHERE
  p2 < p1 AND p1 < amount;
```

**בדיקה** · ברצף 1,2,3,4 מתקבלות הזמנות 3 ו־4. חלונות חופפים מותרים.


<a id="section-7-4"></a>

## תת־פרק 7.4 — חלון על תוצאה של חלון קודם

**מטרת הלימוד** · לחשב דגל התחלה ואז להפוך אותו למזהה תקופה באמצעות סכום מצטבר.

[לתוכן העניינים](#sections)

<a id="q7"></a>

### שאלה 7.7 — חזרה אחרי הפסקה

הצג לכל הזמנת 2025 לקוח, מזהה הזמנה ודגל 1 אם זו ההזמנה הראשונה שלו בשנה או שחלפו יותר מ־30 יום מהקודמת, ואחרת 0.

**מה מייצגת שורה בכל שלב** · הזמנה → פער → דגל התחלה

מחשבים תאריך קודם בשלב נפרד כדי לבדוק גם את גבול הרצף הראשון.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `events` | `orders` | הזמנה עם תאריך קודם |
| `marks` | `events` | הזמנה עם סימון התחלה |

```sql
WITH events AS (
  SELECT
    customer_id,
    order_id,
    order_date,
    amount,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_date
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
), marks AS (
  SELECT
    *,
    IF(prev_date IS NULL OR DATE_DIFF(order_date, prev_date, DAY) > 30, 1, 0) AS starts
  FROM events
)
SELECT
  customer_id,
  order_id,
  starts
FROM marks;
```

**בדיקה** · בפער 30 הדגל הוא 0 ובפער 31 הוא 1. לכל קונה יש לפחות התחלה אחת.

<a id="q8"></a>

### שאלה 7.8 — מספר תקופת הקנייה

מספרו לכל לקוח את תקופות הקנייה שלו ב־2025 מ־1. תקופה חדשה מתחילה לאחר פער גדול מ־30 יום. החזר לקוח, מזהה הזמנה ומספר תקופה.

**מה מייצגת שורה בכל שלב** · הזמנה → דגל התחלה → מספר מצטבר

בחלון השני סוכמים את הדגלים שנגזרו מהחלון הראשון. מעבירים את התוצאה דרך CTE כדי להפריד את החישובים.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `events` | `orders` | הזמנה עם תאריך קודם |
| `marks` | `events` | הזמנה עם סימון התחלה |
| `numbered` | `marks` | הזמנה עם מספר תקופה |

```sql
WITH events AS (
  SELECT
    customer_id,
    order_id,
    order_date,
    amount,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_date
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
), marks AS (
  SELECT
    *,
    IF(prev_date IS NULL OR DATE_DIFF(order_date, prev_date, DAY) > 30, 1, 0) AS starts
  FROM events
), numbered AS (
  SELECT
    *,
    SUM(starts) OVER (
      PARTITION BY customer_id
      ORDER BY order_date, order_id
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS run_no
  FROM marks
)
SELECT
  customer_id,
  order_id,
  run_no
FROM numbered;
```

**בדיקה** · דגלים 1,0,1,0 הופכים ל־1,1,2,2. כל הזמנה נשמרת בדיוק פעם אחת.


<a id="section-7-5"></a>

## תת־פרק 7.5 — תרגול עצמאי ברצפים

**מטרת הלימוד** · להחליט מתי נדרשת שורה לכל תקופה ומתי זוג אירועים סמוכים.

[לתוכן העניינים](#sections)

<a id="q9"></a>

### שאלה 7.9 — סיכום תקופות קנייה

לכל תקופת קנייה של לקוח ב־2025 לפי כלל הפער הגדול מ־30 יום, הצג לקוח, מספר תקופה, תאריך התחלה וסיום, מספר הזמנות והכנסה.

**מה מייצגת שורה בכל שלב** · הזמנה ממוספרת → לקוח ותקופה

מסכמים רק לאחר הקצאת המספר ומשתמשים בשני מפתחות כדי להפריד לקוחות.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `events` | `orders` | הזמנה עם תאריך קודם |
| `marks` | `events` | הזמנה עם סימון התחלה |
| `numbered` | `marks` | הזמנה עם מספר תקופה |

```sql
WITH events AS (
  SELECT
    customer_id,
    order_id,
    order_date,
    amount,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS prev_date
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
), marks AS (
  SELECT
    *,
    IF(prev_date IS NULL OR DATE_DIFF(order_date, prev_date, DAY) > 30, 1, 0) AS starts
  FROM events
), numbered AS (
  SELECT
    *,
    SUM(starts) OVER (
      PARTITION BY customer_id
      ORDER BY order_date, order_id
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS run_no
  FROM marks
)
SELECT
  customer_id,
  run_no,
  MIN(order_date) AS start_date,
  MAX(order_date) AS end_date,
  COUNT(*) AS n,
  SUM(amount) AS revenue
FROM numbered
GROUP BY
  customer_id,
  run_no;
```

**בדיקה** · סכום ההכנסות על כל התקופות שווה להכנסה השנתית. מספר התקופות שווה לסכום הדגלים ב־7.7.

<a id="q10"></a>

### שאלה 7.10 — התאוששות מיידית מכישלון תשלום

לכל הזמנה הצג את מזהה ההזמנה, מזהה ניסיון כושל ומזהה הניסיון הבא אם הוא הצליח בתוך עשר דקות כולל. בחן רק ניסיונות משויכים שבוצעו ב־2025. בשוויון זמנים מזהה ניסיון נמוך קודם.

**מה מייצגת שורה בכל שלב** · ניסיון מזוהה → ניסיון הבא → זוג מתאים

משאירים הצלחות ברצף עד אחרי מציאת השכן. בדיקת זמן מדויקת מונעת עיגול של שניות.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `seq` | `payments` | אירוע עם נתוני שכנים |

```sql
WITH seq AS (
  SELECT
    order_id,
    payment_id,
    status,
    attempted_at,
    LEAD(payment_id) OVER w AS next_id,
    LEAD(status) OVER w AS next_status,
    LEAD(attempted_at) OVER w AS next_at
  FROM `interview_shop_clean.payments`
  WHERE
    order_id IS NOT NULL
    AND DATE(attempted_at) BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
  WINDOW w AS (PARTITION BY order_id ORDER BY attempted_at, payment_id)
)
SELECT
  order_id,
  payment_id,
  next_id
FROM seq
WHERE
  status = 'failed'
  AND next_status = 'success'
  AND next_at <= TIMESTAMP_ADD(attempted_at, INTERVAL 10 MINUTE);
```

**בדיקה** · בכישלון, כישלון והצלחה רק הכישלון השני זכאי. 10 דקות ושנייה אחת חורגות מהחלון.
