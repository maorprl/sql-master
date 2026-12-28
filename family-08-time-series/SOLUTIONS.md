# משפחה 8 — סדרות זמן | פתרונות לעיון

[סכמה וכללי עבודה](../SCHEMA.md) · [מסלול הלימוד](../LEARNING-PATH.md)

הטבלאות מתארות את שלבי החישוב הלוגיים. אפשר לבדוק כל טבלת ביניים באמצעות בחירה ממנה במקום השאילתה הסופית.

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 8.1 — השוואה לתקופה קודמת](#section-8-1) · שאלות 1–2
- [תת־פרק 8.2 — צבירה וממוצע נע](#section-8-2) · שאלות 3–4
- [תת־פרק 8.3 — מספר שורות לעומת מרחק בזמן](#section-8-3) · שאלות 5–6
- [תת־פרק 8.4 — השוואה שנתית ואחוזונים](#section-8-4) · שאלות 7–8
- [תת־פרק 8.5 — תכנון חישובים תלויים ודירוג](#section-8-5) · שאלות 9–10

<a id="section-8-1"></a>

## תת־פרק 8.1 — השוואה לתקופה קודמת

**מטרת הלימוד** · להפריד בין חודש חסר פעילות לחודש שאינו בטווח.

[לתוכן העניינים](#sections)

<a id="q1"></a>

### שאלה 8.1 — הכנסה מול החודש הקודם

לכל חודש ב־2025 הצג חודש, הכנסה, הכנסה בחודש הקודם והפרש כספי ממנו. השאר את ההשוואה בינואר חסרה.

**מה מייצגת שורה בכל שלב** · חודש מלא → זוג חודשים

משלימים חודשים לפני חיפוש הקודם, כדי שפברואר ריק יהיה הקודם של מרץ.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `totals` | `orders` | חודש עם הכנסה |
| `series` | `months`, `totals` | חודש כולל אפס פעילות |
| `paired` | `series` | תצפית עם ערך החודש הקודם |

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
), paired AS (
  SELECT
    mon,
    revenue,
    LAG(revenue) OVER (ORDER BY mon) AS previous
  FROM series
)
SELECT
  mon,
  revenue,
  previous,
  revenue - previous AS change_amount
FROM paired
ORDER BY
  mon;
```

**בדיקה** · בינואר 100, בפברואר 0 ובמרץ 70, השינוי במרץ הוא 70 ולא מינוס 30.

<a id="q2"></a>

### שאלה 8.2 — שיעור שינוי חודשי

הצג כל חודש ב־2025 ואת אחוז השינוי בהכנסה מול החודש הקלנדרי הקודם בשנה. ללא בסיס או כשהבסיס אפס החזר ערך חסר.

**מה מייצגת שורה בכל שלב** · שני חודשי הכנסה → אחוז

החודש הקודם הוא המכנה. מכירות של אפס אחרי חודש חיובי הן ירידה מלאה.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `totals` | `orders` | חודש עם הכנסה |
| `series` | `months`, `totals` | חודש כולל אפס פעילות |
| `paired` | `series` | תצפית עם ערך החודש הקודם |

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
), paired AS (
  SELECT
    mon,
    revenue,
    LAG(revenue) OVER (ORDER BY mon) AS previous
  FROM series
)
SELECT
  mon,
  100 * SAFE_DIVIDE(revenue - previous, previous) AS change_pct
FROM paired
ORDER BY
  mon;
```

**בדיקה** · 100 ואחריו 0 מניבים מינוס 100%. 0 ואחריו 100 מניבים NULL.


<a id="section-8-2"></a>

## תת־פרק 8.2 — צבירה וממוצע נע

**מטרת הלימוד** · לבחור גבול התחלה ולטפל בחלון חלקי.

[לתוכן העניינים](#sections)

<a id="q3"></a>

### שאלה 8.3 — הכנסה מצטברת לערוץ

לכל ערוץ ולכל חודש ב־2025 הצג ערוץ, חודש, הכנסה והכנסה מתחילת השנה ועד החודש כולל.

**מה מייצגת שורה בכל שלב** · ערוץ וחודש → סכום מצטבר בערוץ

מאתחלים את הסכום בנפרד לכל ערוץ. הלוח המלא מבטיח שגם חודש שקט יוצג.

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
  revenue,
  SUM(revenue) OVER (PARTITION BY channel ORDER BY mon ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS ytd
FROM panel
ORDER BY
  channel,
  mon;
```

**בדיקה** · בדצמבר התוצאה המצטברת שווה לסך ההכנסות השנתי של הערוץ.

<a id="q4"></a>

### שאלה 8.4 — ממוצע של שלושה חודשים

לכל חודש ב־2025 הצג חודש וממוצע הכנסות בחודש זה ובשני קודמיו. כלול אפסים. בינואר ובפברואר החזר ממוצע חסר.

**מה מייצגת שורה בכל שלב** · חודש → מסגרת של שלוש שורות

מספר השורות בחלון קובע אם התקופה מלאה. ממוצע לבדו משתמש גם במסגרת חלקית.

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
  IF(COUNT(*) OVER w = 3, AVG(revenue) OVER w, NULL) AS avg_3m
FROM series
WINDOW w AS (ORDER BY mon ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
ORDER BY
  mon;
```

**בדיקה** · אם רק ינואר הכניס 90, במרץ הממוצע הוא 30.


<a id="section-8-3"></a>

## תת־פרק 8.3 — מספר שורות לעומת מרחק בזמן

**מטרת הלימוד** · להשוות ROWS ו־RANGE על אותה סדרה דלילה.

[לתוכן העניינים](#sections)

<a id="q5"></a>

### שאלה 8.5 — שבעת ימי המכירה האחרונים

לכל יום עם מכירות ב־2025 הצג יום והכנסה כוללת בו ובששת ימי המכירה האחרונים שקדמו לו באותה שנה. בתחילת השנה השתמש בימים הזמינים.

**מה מייצגת שורה בכל שלב** · הזמנה → יום מכירה → שבע שורות

כאן מדלגים על ימים ללא מכירות. כל שורה היא יום עם פעילות.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `daily` | `orders` | יום עם מכירות |

```sql
WITH daily AS (
  SELECT
    order_date AS day_key,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    order_date
)
SELECT
  day_key,
  SUM(revenue) OVER (ORDER BY day_key ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS active_7
FROM daily
ORDER BY
  day_key;
```

**בדיקה** · אם הפעילות הייתה רק ב־1 וב־10 בינואר, ביום 10 שתי ההכנסות נכללות.

<a id="q6"></a>

### שאלה 8.6 — שבעת הימים הקלנדריים האחרונים

לכל יום עם מכירות ב־2025 הצג יום והכנסה כוללת בו ובששת הימים הקלנדריים שלפניו, מתוך 2025 בלבד.

**מה מייצגת שורה בכל שלב** · יום מכירה → טווח תאריכים

ממירים את התאריך למספר ימים כדי להגדיר מרחק קלנדרי. אין צורך להציג יום ללא מכירות.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `daily` | `orders` | יום עם מכירות |

```sql
WITH daily AS (
  SELECT
    order_date AS day_key,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    order_date
)
SELECT
  day_key,
  SUM(revenue) OVER (ORDER BY UNIX_DATE(day_key) RANGE BETWEEN 6 PRECEDING AND CURRENT ROW) AS calendar_7
FROM daily
ORDER BY
  day_key;
```

**בדיקה** · ביום 10 בינואר נכללים ימים 4–10 בלבד. הכנסה ב־3 בינואר מחוץ לטווח.

**דרך נוספת** · חיבור לטווח תאריכים ממחיש את שני הגבולות אך יוצר כמה התאמות ליום.

```sql
WITH daily AS (
  SELECT
    order_date AS day_key,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  GROUP BY
    order_date
)
SELECT
  a.day_key,
  SUM(b.revenue) AS calendar_7
FROM daily AS a
JOIN daily AS b
  ON b.day_key BETWEEN DATE_SUB(a.day_key, INTERVAL 6 DAY) AND a.day_key
GROUP BY
  a.day_key
ORDER BY
  a.day_key;
```


<a id="section-8-4"></a>

## תת־פרק 8.4 — השוואה שנתית ואחוזונים

**מטרת הלימוד** · להבחין בין מדד המתייחס לחודש אחר לבין התפלגות התצפיות בתוך חודש.

[לתוכן העניינים](#sections)

<a id="q7"></a>

### שאלה 8.7 — שינוי מול החודש המקביל

לכל חודש ב־2025 הצג חודש, הכנסה, הכנסה בחודש המקביל ב־2024 ושינוי כספי לעומתו. יש לכלול את כל החודשים.

**מה מייצגת שורה בכל שלב** · 24 חודשי הכנסה → זוגות בהפרש שנה → 2025

השהיה של 12 שורות מייצגת שנה רק אם קיימת שורה לכל חודש. מסננים את 2025 אחרי ההשוואה.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `totals` | `orders` | חודש עם הכנסה |
| `series` | `months`, `totals` | חודש כולל אפס פעילות |
| `pairs` | `series` | חודש עם הכנסה בשנה הקודמת |

```sql
WITH months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2024-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), totals AS (
  SELECT
    DATE_TRUNC(order_date, MONTH) AS mon,
    SUM(amount) AS revenue
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2024-01-01'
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
), pairs AS (
  SELECT
    mon,
    revenue,
    LAG(revenue, 12) OVER (ORDER BY mon) AS last_year
  FROM series
)
SELECT
  mon,
  revenue,
  last_year,
  revenue - last_year AS delta
FROM pairs
WHERE
  mon >= DATE '2025-01-01'
ORDER BY
  mon;
```

**בדיקה** · יש לקבל 12 שורות. השוואת ינואר 2025 צריכה להשתמש בינואר 2024 גם אם לא היו בו מכירות.

<a id="q8"></a>

### שאלה 8.8 — שני מדדי אמצע חודשיים

לכל חודש ב־2025 הצג חודש ושני ערכי אמצע לסכומי ההזמנות. בראשון בצע אינטרפולציה בין שני האמצעיים כשמספרם זוגי. בשני בחר את הסכום הנמוך ביותר שלפחות מחצית ההזמנות אינן עולות עליו. חודש ריק יישמר עם שני ערכים חסרים.

**מה מייצגת שורה בכל שלב** · הזמנה → אחוזון בחודש → שורה לחודש

האחוזון הרציף יכול ליפול בין תצפיות. הבדיד מחזיר ערך שנצפה. מצמצמים רק אחרי החישוב.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `months` |  | חודש קלנדרי |
| `medians` | `orders` | חודש עם ערכי אמצע |

```sql
WITH months AS (
  SELECT
    mon
  FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2025-01-01', DATE '2025-12-01', INTERVAL 1 MONTH)) AS mon
), medians AS (
  SELECT DISTINCT
    DATE_TRUNC(order_date, MONTH) AS mon,
    PERCENTILE_CONT(amount, 0.5) OVER (PARTITION BY DATE_TRUNC(order_date, MONTH)) AS continuous_mid,
    PERCENTILE_DISC(amount, 0.5) OVER (PARTITION BY DATE_TRUNC(order_date, MONTH)) AS observed_mid
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  mon,
  continuous_mid,
  observed_mid
FROM months
LEFT JOIN medians
  USING (mon)
ORDER BY
  mon;
```

**בדיקה** · בשני סכומים 10 ו־30 מתקבלים 20 ו־10 בהתאמה. צמצום סכומים כפולים לפני החישוב משנה משקלים.


<a id="section-8-5"></a>

## תת־פרק 8.5 — תכנון חישובים תלויים ודירוג

**מטרת הלימוד** · לחבר סיכומים עצמאיים ולדרג רק אחרי חישוב החלון הראשון.

[לתוכן העניינים](#sections)

<a id="q9"></a>

### שאלה 8.9 — ערוצים מובילים בממוצע נע

לכל חודש ממרץ עד דצמבר 2025 הצג חודש, ערוץ וממוצע הכנסות לשלושה חודשים המסתיימים בו, עבור כל הערוצים שחולקים את הממוצע הגבוה ביותר. חודש ללא פעילות תורם אפס.

**מה מייצגת שורה בכל שלב** · לוח ערוץ וחודש → ממוצע נע → דירוג חודשי

החלון הראשון נע לאורך החודשים בתוך ערוץ. השני משווה בין הערוצים בתוך חודש. קובעים את תקופת הפלט רק אחרי חישוב הממוצע.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `channels` | `customers` | ערוץ קיים |
| `months` |  | חודש קלנדרי |
| `sales` | `orders`, `customers` | ערוץ בחודש מכירה |
| `panel` | `channels`, `months`, `sales` | ערוץ בחודש כולל חודשים ריקים |
| `rolling` | `panel` | ערוץ בחודש עם ממוצע נע |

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
), rolling AS (
  SELECT
    channel,
    mon,
    AVG(revenue) OVER (PARTITION BY channel ORDER BY mon ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS avg_3m
  FROM panel
)
SELECT
  mon,
  channel,
  avg_3m
FROM rolling
WHERE
  mon >= DATE '2025-03-01'
QUALIFY
  RANK() OVER (PARTITION BY mon ORDER BY avg_3m DESC) = 1
ORDER BY
  mon,
  channel;
```

**בדיקה** · במרץ נכללים ינואר ופברואר. אם בשלושה חודשים אין הכנסות כלל, כל הערוצים במקום הראשון.

<a id="q10"></a>

### שאלה 8.10 — ערוצים עם הגידול הגדול ביותר בהכנסה לביקור

לכל חודש מפברואר עד דצמבר 2025 הצג את שני הערוצים עם העלייה הכספית החיובית הגדולה ביותר בהכנסה לביקור מול החודש הקודם, כולל שוויון בגבול. החזר חודש, ערוץ, שני היחסים והפרש. חלק את כל הכנסות הערוץ בחודש בכל הביקורים האנושיים המזוהים בו. דרוש לפחות ביקור אחד בכל אחד משני החודשים.

**מה מייצגת שורה בכל שלב** · מכירות וביקורים בנפרד → ערוץ וחודש → יחס → חודש קודם → הפרש → בחירה

סוכמים הזמנות וביקורים בנפרד. שומרים חודשים ריקים עד אחרי חישוב ההשהיה, אחרת משווים בטעות לחודש הפעיל האחרון.

| שלב | מקורות | מה מייצגת שורה |
|---|---|---|
| `channels` | `customers` | ערוץ קיים |
| `months` |  | חודש קלנדרי |
| `sales` | `orders`, `customers` | ערוץ בחודש מכירה |
| `panel` | `channels`, `months`, `sales` | ערוץ בחודש כולל חודשים ריקים |
| `traffic` | `visits`, `customers` | ערוץ בחודש עם ביקורים |
| `ratios` | `panel`, `traffic` | ערוץ בחודש עם הכנסה לביקור |
| `paired` | `ratios` | תצפית עם ערך החודש הקודם |
| `changes` | `paired` | ערוץ בחודש עם שני ערכים בני השוואה |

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
), traffic AS (
  SELECT
    channel,
    DATE_TRUNC(DATE(started_at), MONTH) AS mon,
    COUNT(*) AS n
  FROM `interview_shop_clean.visits`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    NOT is_bot
    AND DATE(started_at) BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
  GROUP BY
    channel,
    mon
), ratios AS (
  SELECT
    p.channel,
    p.mon,
    SAFE_DIVIDE(p.revenue, t.n) AS r
  FROM panel AS p
  LEFT JOIN traffic AS t
    ON t.channel IS NOT DISTINCT FROM p.channel AND t.mon = p.mon
), paired AS (
  SELECT
    channel,
    mon,
    r,
    LAG(r) OVER (PARTITION BY channel ORDER BY mon) AS prev
  FROM ratios
), changes AS (
  SELECT
    channel,
    mon,
    r,
    prev,
    r - prev AS delta
  FROM paired
  WHERE
    r IS NOT NULL AND prev IS NOT NULL
)
SELECT
  mon,
  channel,
  r,
  prev,
  delta
FROM changes
WHERE
  delta > 0
QUALIFY
  RANK() OVER (PARTITION BY mon ORDER BY delta DESC) <= 2
ORDER BY
  mon,
  delta DESC,
  channel;
```

**בדיקה** · אם היו ביקורים בינואר ובמרץ בלבד, אין השוואה במרץ. אם העליות הן 8, 5, 5, כל שלושת הערוצים נבחרים.
