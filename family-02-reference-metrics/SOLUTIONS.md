# משפחה 2 — השוואה והצמדה של מדדים ברמות פירוט שונות | פתרונות לעיון

28 פתרונות ראשיים ו־8 חלופות. נתוני התרגול הם דוגמאות לימודיות. השאילתות נכתבו ל־GoogleSQL בסביבת `interview_shop_clean`. הזמנים ב־UTC, לרבות מועד התחלת ביקור. הכוונה לביקורים אנושיים בלבד. אין דרישת מיון אלא אם צוינה. הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. בחישובי אחוזים המכנה אפס מחזיר NULL. אין לעגל תוצאות ביניים.

**שאלת ההכרעה** · מה משווים, מאילו שורות מחושב ערך הייחוס, והאם יש ערך אחד לכולם או ערך נפרד לכל קבוצה?

**דוגמת בקרה** · לקוח א הזמין ב־100 וב־300, ולקוח ב הזמין ב־800. ממוצע הזמנה כללי הוא 400. ממוצע שתי ההוצאות השנתיות הוא 600. בהשוואה לממוצע האישי רק ההזמנה ב־300 עוברת. בהשוואה לממוצע ההזמנות הכללי רק 800 עוברת.

[סכמה](../SCHEMA.md) · [שאלות](QUESTIONS.md) · [ביקורת](PEDAGOGICAL-REVIEW.md)

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 2.1 — השוואה למדד כללי](#section-2-1) · שאלות 1–3
- [תת־פרק 2.2 — הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה](#section-2-2) · שאלות 4–5
- [תת־פרק 2.3 — השוואה למדד המבוסס על אגרגציה קודמת](#section-2-3) · שאלות 6–8
- [תת־פרק 2.4 — השוואה למדד קבוצתי](#section-2-4) · שאלות 9–11
- [תת־פרק 2.5 — מדד ייחוס התלוי ברשומה הנוכחית](#section-2-5) · שאלות 12–13
- [תת־פרק 2.6 — פונקציות חלון בסיסיות](#section-2-6) · שאלות 14–18
- [תת־פרק 2.7 — שילוב מספר מדדי ייחוס וחישוב תרומה לשלם](#section-2-7) · שאלות 19–21
- [תת־פרק 2.8 — תרגול עצמאי משולב](#section-2-8) · שאלות 22–28

<a id="section-2-1"></a>

## תת־פרק 2.1 — השוואה למדד כללי

**מטרת הלימוד** · להחליט אם להציג ערך ייחוס או להשתמש בו לסינון הזמנה או קבוצה.

[לתוכן העניינים](#sections) · [2.1](#q1) · [2.2](#q2) · [2.3](#q3)

<a id="q1"></a>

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

<a id="q2"></a>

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

<a id="q3"></a>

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


<a id="section-2-2"></a>

## תת־פרק 2.2 — הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה

**מטרת הלימוד** · לקבוע בנפרד את טווח הזמן של המדד ואת טווח הזמן של הפלט.

[לתוכן העניינים](#sections) · [2.4](#q4) · [2.5](#q5)

<a id="q4"></a>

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


<a id="section-2-3"></a>

## תת־פרק 2.3 — השוואה למדד המבוסס על אגרגציה קודמת

**מטרת הלימוד** · לחשב תחילה ערך לכל קונה ולהחליט אילו קונים משפיעים על הממוצע.

[לתוכן העניינים](#sections) · [2.6](#q6) · [2.7](#q7) · [2.8](#q8)

<a id="q6"></a>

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

<a id="q7"></a>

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

<a id="q8"></a>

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


<a id="section-2-4"></a>

## תת־פרק 2.4 — השוואה למדד קבוצתי

**מטרת הלימוד** · להצמיד לכל הזמנה או קונה את ערך הייחוס המתאים לפי מפתח הקבוצה.

[לתוכן העניינים](#sections) · [2.9](#q9) · [2.10](#q10) · [2.11](#q11)

<a id="q9"></a>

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


<a id="section-2-5"></a>

## תת־פרק 2.5 — מדד ייחוס התלוי ברשומה הנוכחית

**מטרת הלימוד** · לזהות אילו ערכים ברשומה הנוכחית קובעים את קבוצת ההשוואה. במסלול הלימוד חוזרים לשאלה 2.13 אחרי 5.9.

[לתוכן העניינים](#sections) · [2.12](#q12) · [2.13](#q13)

<a id="q12"></a>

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

<a id="q13"></a>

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

**דרך נוספת**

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


<a id="section-2-6"></a>

## תת־פרק 2.6 — פונקציות חלון בסיסיות

**מטרת הלימוד** · לשמור על פירוט הרשומות בעת הצמדת מדד ולהבחין בין סינון לפני החלון לסינון אחריו.

[לתוכן העניינים](#sections) · [2.14](#q14) · [2.15](#q15) · [2.16](#q16) · [2.17](#q17) · [2.18](#q18)

<a id="q14"></a>

### שאלה 2.14 — שווי הזמנה לצד הממוצע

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

**בדיקה ודגש** · לעומת שאלה 2 אין צורך לחבר טבלת סיכום. מספר ההזמנות נשמר.

<a id="q15"></a>

### שאלה 2.15 — פרופיל הזמנה אישי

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

<a id="q16"></a>

### שאלה 2.16 — חריגות אישיות לבדיקה

הצג הזמנות 2025 של לקוחות מזוהים שמעל הממוצע האישי השנתי. החזר מזהה הזמנה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה מסוננת

חוזרים במכוון לשאלה 9. QUALIFY מסנן אחרי חישוב החלון.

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

**דרך נוספת**

בטבלה הנגזרת יש שורה לכל לקוח. אפשר להשוות את מזהי ההזמנות לאלה שנמצאו בשאלה 9.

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

<a id="q17"></a>

### שאלה 2.17 — מכירות מוצרים מעל המקובל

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

**בדיקה ודגש** · מוצרים ללא מכירות אינם חלק מהממוצע.

<a id="q18"></a>

### שאלה 2.18 — הזמנות חריגות בדצמבר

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


<a id="section-2-7"></a>

## תת־פרק 2.7 — שילוב מספר מדדי ייחוס וחישוב תרומה לשלם

**מטרת הלימוד** · להשוות לשני ספים במקביל ולחשב חלק יחסי מתוך הקבוצה המתאימה.

[לתוכן העניינים](#sections) · [2.19](#q19) · [2.20](#q20) · [2.21](#q21)

<a id="q19"></a>

### שאלה 2.19 — מעל שני ממוצעי הוצאה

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

**בדיקה ודגש** · חשבו את שני הספים לפני הסרת קונים.

<a id="q20"></a>

### שאלה 2.20 — הזמנות בולטות בשני קני מידה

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

**בדיקה ודגש** · העברת הסף ההיסטורי ל־WHERE הייתה מצמצמת את הקבוצה בחלון.

<a id="q21"></a>

### שאלה 2.21 — תרומת מוצר לקטגוריה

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


<a id="section-2-8"></a>

## תת־פרק 2.8 — תרגול עצמאי משולב

**מטרת הלימוד** · לזהות עצמאית את אוכלוסיית ההשוואה, את משקל כל רשומה ואת יחידת הפלט.

[לתוכן העניינים](#sections) · [2.22](#q22) · [2.23](#q23) · [2.24](#q24) · [2.25](#q25) · [2.26](#q26) · [2.27](#q27) · [2.28](#q28)

<a id="q22"></a>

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

<a id="q23"></a>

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

<a id="q24"></a>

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

<a id="q25"></a>

### שאלה 2.25 — גודל סל חריג

הצג מזהה וכמות להזמנות 2025 שמספר היחידות בהן מעל הממוצע להזמנה באותה שנה. הזמנה בלי פריטים נחשבת לאפס.

**מה מייצגת שורה בכל שלב** · פריט → הזמנה → ממוצע

משמרים את כל ההזמנות לפני הממוצע.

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

<a id="q26"></a>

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

<a id="q27"></a>

### שאלה 2.27 — חריגה מהלקוח ומהערוץ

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

**בדיקה ודגש** · בשאלה 19 כל לקוח קיבל משקל שווה. כאן לקוח פעיל משפיע יותר.

<a id="q28"></a>

### שאלה 2.28 — הזמנה כפולה מהרגיל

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

**בדיקה ודגש** · מוציאים רק את ההזמנה הנוכחית גם אם יש עוד הזמנה בסכום זהה.
