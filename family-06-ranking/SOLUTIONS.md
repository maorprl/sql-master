# משפחה 6 — דירוג ובחירת רשומות | פתרונות לעיון

26 פתרונות ראשיים ו־6 חלופות. נתוני התרגול הם דוגמאות לימודיות. השאילתות נכתבו ל־GoogleSQL בסביבת `interview_shop_clean`. הזמנים ב־UTC, לרבות מועד התחלת ביקור. הכוונה לביקורים אנושיים בלבד. אין דרישת מיון אלא אם צוינה. הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. בחישובי אחוזים המכנה אפס מחזיר NULL. אין לעגל תוצאות ביניים.

**שאלת ההכרעה** · מי מתחרה מול מי, מה קובע את הסדר, ומה עושים בשוויון?

**דוגמת בקרה** · בסכומים 100, 100, 90, 90, 80 בחירה של שלוש שורות מחזירה 3. הכללת השוויון עם השורה השלישית מחזירה 4. בחירה בשלושת הערכים השונים מחזירה 5.

[סכמה](../SCHEMA.md) · [שאלות](QUESTIONS.md) · [ביקורת](PEDAGOGICAL-REVIEW.md)

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 6.1 — בחירת רשומות מכלל האוכלוסייה](#section-6-1) · שאלות 1–2
- [תת־פרק 6.2 — דירוג וטיפול בשוויון](#section-6-2) · שאלות 3–5
- [תת־פרק 6.3 — דירוג ובחירה בתוך קבוצה](#section-6-3) · שאלות 6–8
- [תת־פרק 6.4 — בחירת רשומות לפי מיקום וסדר הסינון](#section-6-4) · שאלות 9–13
- [תת־פרק 6.5 — דירוג לפי מדד מחושב](#section-6-5) · שאלות 14–16
- [תת־פרק 6.6 — דירוג יחסי וחלוקה לקבוצות](#section-6-6) · שאלות 17–20
- [תת־פרק 6.7 — בחירה לפי סדר עדיפויות עסקי](#section-6-7) · שאלות 21–22
- [תת־פרק 6.8 — תרגול עצמאי משולב](#section-6-8) · שאלות 23–26

<a id="section-6-1"></a>

## תת־פרק 6.1 — בחירת רשומות מכלל האוכלוסייה

**מטרת הלימוד** · להבחין בין מכסה קבועה לבין הכללת כל בעלי הערך הקיצוני.

[לתוכן העניינים](#sections) · [6.1](#q1) · [6.2](#q2)

<a id="q1"></a>

### שאלה 6.1 — עשר ההזמנות הגדולות

הצג עד עשר הזמנות משנת 2025 לפי סכום יורד. בשוויון העדף מזהה הזמנה נמוך. החזר מזהה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → עד עשר הזמנות

נדרש מספר מרבי של שורות, ולכן מגדירים סדר מלא.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
ORDER BY
  amount DESC,
  order_id
LIMIT 10;
```

**בדיקה ודגש** · אם יש פחות מעשר הזמנות, מחזירים את כולן.

<a id="q2"></a>

### שאלה 6.2 — כל הזמנות השיא

הצג מזהה, לקוח וסכום לכל הזמנה ב־2025 ששווה לסכום הגבוה ביותר בשנה.

**מה מייצגת שורה בכל שלב** · הזמנה → כל השיאניות

מגדירים שיא כסכום. כל מי שהגיע אליו זכאי להיכלל.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount = (
    SELECT
      MAX(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · מזהה כשובר שוויון היה מעלים הזמנות תקפות.

**דרך נוספת**

חלופת דירוג מאפשרת להרחיב בהמשך לכמה מקומות.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  RANK() OVER (ORDER BY amount DESC) = 1;
```


<a id="section-6-2"></a>

## תת־פרק 6.2 — דירוג וטיפול בשוויון

**מטרת הלימוד** · להשוות מספור ייחודי, דירוג עם דילוגים ודירוג רציף על אותם סכומים.

[לתוכן העניינים](#sections) · [6.3](#q3) · [6.4](#q4) · [6.5](#q5)

<a id="q3"></a>

### שאלה 6.3 — מספר סידורי להזמנות

תן לכל הזמנה מספר סידורי ייחודי מהיקרה לזולה. בשוויון מזהה נמוך קודם. הצג לכל הזמנת 2025 מזהה, סכום ומיקום.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה מדורגת

המזהה קובע הכרעה בין סכומים שווים.

```sql
SELECT
  order_id,
  amount,
  ROW_NUMBER() OVER (ORDER BY amount DESC, order_id) AS position_no
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
ORDER BY
  position_no,
  order_id;
```

**בדיקה ודגש** · בסכומים 90,90,70 המספרים הם 1,2,3.

<a id="q4"></a>

### שאלה 6.4 — מיקום בתחרות

תן להזמנות באותו סכום מקום זהה. המקום הבא נקבע לפי מספר ההזמנות היקרות יותר ועוד אחת. הצג לכל הזמנת 2025 מזהה, סכום ומיקום.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה מדורגת

מגדירים שוויון לפי סכום בלבד. מזהה ייחודי בתוך החלון יבטל את השוויון.

```sql
SELECT
  order_id,
  amount,
  RANK() OVER (ORDER BY amount DESC) AS position_no
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
ORDER BY
  position_no,
  order_id;
```

**בדיקה ודגש** · בסכומים 90,90,70 המקומות הם 1,1,3.

<a id="q5"></a>

### שאלה 6.5 — מדרגות שווי

תן לכל סכום שונה מספר רציף, מהסכום הגבוה לנמוך, בלי לדלג על מספר אחרי שוויון. הצג לכל הזמנת 2025 מזהה, סכום ומיקום.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה מדורגת

מגדירים שוויון לפי סכום בלבד. מזהה ייחודי בתוך החלון יבטל את השוויון.

```sql
SELECT
  order_id,
  amount,
  DENSE_RANK() OVER (ORDER BY amount DESC) AS position_no
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
ORDER BY
  position_no,
  order_id;
```

**בדיקה ודגש** · בסכומים 90,90,70 המדרגות הן 1,1,2.


<a id="section-6-3"></a>

## תת־פרק 6.3 — דירוג ובחירה בתוך קבוצה

**מטרת הלימוד** · להגדיר מי מתחרה מול מי ואילו שורות ייכללו כשיש שוויון בגבול הבחירה.

[לתוכן העניינים](#sections) · [6.6](#q6) · [6.7](#q7) · [6.8](#q8)

<a id="q6"></a>

### שאלה 6.6 — שלוש הזמנות לכל לקוח

מבין הזמנות 2025 בחר את עד שלוש ההזמנות היקרות ביותר לכל לקוח. בשוויון מזהה נמוך קודם. הצג מזהה הזמנה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → בחירה לכל לקוח

כל לקוח מקבל עד שלוש שורות.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY amount DESC, order_id) <= 3;
```

**בדיקה ודגש** · בסכומים 100,100,90,90,80 יוחזרו בהתאמה 3, 4 או 5 שורות בשאלות 6–8.

**דרך נוספת**

שומרים את המיקום בטבלת ביניים ומסננים אותה. קל לבדוק מי קיבל מקום רביעי.

```sql
WITH numbered AS (
  SELECT
    order_id,
    customer_id,
    amount,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY amount DESC, order_id) AS rn
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  order_id,
  customer_id,
  amount
FROM numbered
WHERE
  rn <= 3;
```

<a id="q7"></a>

### שאלה 6.7 — שלוש הראשונות וכל השוות

מבין הזמנות 2025 בחר את שלוש ההזמנות היקרות ביותר לכל לקוח, כולל כל מי ששווה לסכום בשורה השלישית. אם יש פחות, הצג את כולן. הצג מזהה הזמנה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → בחירה לכל לקוח

מדרגים לפי מספר ההזמנות היקרות יותר. השוויון בגבול נשמר.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) <= 3;
```

**בדיקה ודגש** · בסכומים 100,100,90,90,80 יוחזרו בהתאמה 3, 4 או 5 שורות בשאלות 6–8.

<a id="q8"></a>

### שאלה 6.8 — שלוש מדרגות ההוצאה הגבוהות

מבין הזמנות 2025 בחר את כל ההזמנות בשלושת הסכומים השונים הגבוהים ביותר של כל לקוח. הצג מזהה הזמנה, לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנה → בחירה לכל לקוח

מדרגים סכומים שונים. כל מדרגה יכולה לכלול כמה הזמנות.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  DENSE_RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) <= 3;
```

**בדיקה ודגש** · בסכומים 100,100,90,90,80 יוחזרו בהתאמה 3, 4 או 5 שורות בשאלות 6–8.


<a id="section-6-4"></a>

## תת־פרק 6.4 — בחירת רשומות לפי מיקום וסדר הסינון

**מטרת הלימוד** · להגדיר סדר חד־משמעי ולהחליט אם תנאי הזכאות חל לפני בחירת הרשומה או אחריה.

[לתוכן העניינים](#sections) · [6.9](#q9) · [6.10](#q10) · [6.11](#q11) · [6.12](#q12) · [6.13](#q13)

<a id="q9"></a>

### שאלה 6.9 — ההזמנה האחרונה בשנה

הצג לכל קונה את מזהה הזמנתו האחרונה ב־2025, תאריך, סכום ומזהה לקוח.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה אחרונה לקונה

שני מפתחות הזמן יורדים יחד כדי לבחור את השורה המאוחרת ביותר.

```sql
SELECT
  customer_id,
  order_id,
  order_date,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) = 1;
```

**בדיקה ודגש** · מקסימום תאריך לבדו לא נותן בהכרח שורה יחידה.

<a id="q10"></a>

### שאלה 6.10 — הרכישה השנייה

לכל מי שהזמין לפחות פעמיים ב־2025 הצג מזהה לקוח, מזהה הזמנתו השנייה בשנה וסכומה.

**מה מייצגת שורה בכל שלב** · הזמנה → מיקום שני

סופרים הזמנות בסדר כרונולוגי מלא.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) = 2;
```

**בדיקה ודגש** · די בבחירת מקום 2. לקוחות עם שורה אחת נעלמים באופן טבעי.

<a id="q11"></a>

### שאלה 6.11 — הרכישה הגדולה הראשונה

לכל לקוח עם הזמנה של לפחות 1,000 ב־2025 הצג את מזהה ההזמנה הגדולה הראשונה בשנה, מזהה לקוח וסכום.

**מה מייצגת שורה בכל שלב** · הזמנות גדולות → הראשונה ללקוח

מגדירים את קבוצת המועמדות לפני בחירת הראשונה.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount >= 1000
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) = 1;
```

**בדיקה ודגש** · לקוח שהתחיל ב־300 ואחר כך קנה ב־1,200 יופיע.

<a id="q12"></a>

### שאלה 6.12 — קנייה גדולה כבר בהתחלה

הצג מזהה לקוח, מזהה הזמנה וסכום רק ללקוחות שהזמנתם הראשונה ב־2025 הייתה לפחות 1,000.

**מה מייצגת שורה בכל שלב** · כל ההזמנות → הראשונה → בדיקת הסכום

תנאי הסכום חל על השורה שנבחרה.

```sql
SELECT
  order_id,
  customer_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) = 1
  AND amount >= 1000;
```

**בדיקה ודגש** · הלקוח מהדוגמה בשאלה 11 לא יופיע כאן.

**דרך נוספת**

הפרדה לשני שלבים מדגישה מתי נבדק הסכום.

```sql
WITH firsts AS (
  SELECT
    order_id,
    customer_id,
    amount
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  QUALIFY
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) = 1
)
SELECT
  *
FROM firsts
WHERE
  amount >= 1000;
```

<a id="q13"></a>

### שאלה 6.13 — הסכום השני בגובהו

הצג מזהה וסכום לכל הזמנה ב־2025 ששווה לסכום השני בגובהו מבין הסכומים השונים.

**מה מייצגת שורה בכל שלב** · הזמנה → מדרגה שנייה

מדרגים לפי סכום בלי שובר שוויון.

```sql
SELECT
  order_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
QUALIFY
  DENSE_RANK() OVER (ORDER BY amount DESC) = 2;
```

**בדיקה ודגש** · כשיש סכום אחד בלבד הפלט ריק.

**דרך נוספת**

אפשר למצוא את המקסימום שמתחת לשיא.

```sql
SELECT
  order_id,
  amount
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND amount = (
    SELECT
      MAX(amount)
    FROM `interview_shop_clean.orders`
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND amount < (
        SELECT
          MAX(amount)
        FROM `interview_shop_clean.orders`
        WHERE
          order_date >= DATE '2025-01-01'
          AND order_date < DATE '2026-01-01'
      )
  );
```


<a id="section-6-5"></a>

## תת־פרק 6.5 — דירוג לפי מדד מחושב

**מטרת הלימוד** · לחשב תחילה את המדד לכל מתחרה ולדרג רק לאחר קביעת הזכאות.

[לתוכן העניינים](#sections) · [6.14](#q14) · [6.15](#q15) · [6.16](#q16)

<a id="q14"></a>

### שאלה 6.14 — הקונים המובילים

הצג עד חמישה קונים בעלי ההוצאה הכוללת הגבוהה ביותר ב־2025. בשוויון העדף מזהה לקוח נמוך. החזר מזהה וסכום בסדר הבחירה.

**מה מייצגת שורה בכל שלב** · הזמנה → לקוח → חמישה קונים

בוחרים לאחר הסיכום כדי שלקוח לא יתפוס יותר ממקום אחד.

```sql
SELECT
  customer_id,
  SUM(amount) AS spend
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  customer_id
ORDER BY
  spend DESC,
  customer_id
LIMIT 5;
```

**בדיקה ודגש** · הזמנה בודדת בסכום הגבוה ביותר אינה בהכרח של הקונה המוביל.

<a id="q15"></a>

### שאלה 6.15 — מובילי ערוצי הגיוס

בכל ערוץ הצג את כל הקונים שחלקו את המקום הראשון בהוצאה השנתית ב־2025. הצג ערוץ, מזהה והוצאה.

**מה מייצגת שורה בכל שלב** · הזמנה → קונה → שיא בערוץ

קודם מחשבים הוצאה לקונה ואז משווים בתוך הערוץ.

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
  *
FROM buyers
QUALIFY
  RANK() OVER (PARTITION BY channel ORDER BY spend DESC) = 1;
```

**בדיקה ודגש** · שני מובילים באותו ערוץ צריכים להישאר.

**דרך נוספת**

מחשבים שיא לכל ערוץ ומחזירים את כל הקונים שמשתווים אליו.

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
), leaders AS (
  SELECT
    channel,
    MAX(spend) AS peak
  FROM buyers
  GROUP BY
    channel
)
SELECT
  a.*
FROM buyers AS a
JOIN leaders AS z
  ON a.channel IS NOT DISTINCT FROM z.channel AND a.spend = z.peak;
```

<a id="q16"></a>

### שאלה 6.16 — ערוצים לפי הצלחה בקופה

דרג ערוצים עם לפחות 20 ביקורים אנושיים מזוהים ב־2025 לפי שיעור ההמרה מהגבוה לנמוך. הצג ערוץ, אחוז ומקום רציף ללא דילוגים בשוויון.

**מה מייצגת שורה בכל שלב** · ביקור → ערוץ זכאי → דירוג

מחשבים יחס לכל ערוץ זכאי ומשתמשים בערך המלא לפני עיגול.

```sql
WITH rates AS (
  SELECT
    channel,
    100 * SAFE_DIVIDE(COUNT(order_id), COUNT(*)) AS pct
  FROM `interview_shop_clean.visits`
  JOIN `interview_shop_clean.customers`
    USING (customer_id)
  WHERE
    NOT is_bot
    AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
    AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  GROUP BY
    channel
  HAVING
    COUNT(*) >= 20
)
SELECT
  channel,
  pct,
  DENSE_RANK() OVER (ORDER BY pct DESC) AS pos
FROM rates;
```

**בדיקה ודגש** · מספר המרות גבוה אינו מבטיח שיעור גבוה.


<a id="section-6-6"></a>

## תת־פרק 6.6 — דירוג יחסי וחלוקה לקבוצות

**מטרת הלימוד** · להבחין בין חלוקה לקבוצות בגודל דומה, מיקום יחסי, שיעור מצטבר ומכסה מדויקת.

[לתוכן העניינים](#sections) · [6.17](#q17) · [6.18](#q18) · [6.19](#q19) · [6.20](#q20)

<a id="q17"></a>

### שאלה 6.17 — ארבע קבוצות קונים

חלק את קוני 2025 לארבע קבוצות דומות ככל האפשר בגודלן לפי הוצאה יורדת, מזהה נמוך קודם בשוויון. הצג לקוח, הוצאה ומספר קבוצה.

**מה מייצגת שורה בכל שלב** · קונה → קבוצה

כאן מותר לפצל שוויון כדי לאזן את גודל הקבוצות.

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
  customer_id,
  spend,
  NTILE(4) OVER (ORDER BY spend DESC, customer_id) AS bucket
FROM buyers;
```

**בדיקה ודגש** · בעשרה קונים גודלי הקבוצות הם 3,3,2,2.

<a id="q18"></a>

### שאלה 6.18 — מיקום יחסי בהוצאה

לכל קונה ב־2025 הצג מזהה, הוצאה ומיקום יחסי מהנמוך לגבוה. חלק את מספר הקונים שהוציאו פחות ממנו במספר יתר הקונים. עבור קונה יחיד החזר 0.

**מה מייצגת שורה בכל שלב** · קונה → מיקום יחסי

הנוסחה היא מקום בתחרות פחות אחת, חלקי גודל האוכלוסייה פחות אחת.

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
  customer_id,
  spend,
  PERCENT_RANK() OVER (ORDER BY spend) AS relative_position
FROM buyers;
```

**בדיקה ודגש** · בשוויון בפסגה המיקום הגבוה עשוי להיות קטן מ־1.

<a id="q19"></a>

### שאלה 6.19 — שיעור הקונים עד כל סכום

לכל קונה ב־2025 הצג מזהה, הוצאה ואחוז הקונים שהוציאו סכום נמוך או שווה לשלו, כולל הוא עצמו.

**מה מייצגת שורה בכל שלב** · קונה → שיעור מצטבר

המכנה כולל את כולם והמונה כולל את כל הקונים בשוויון.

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
  customer_id,
  spend,
  100 * CUME_DIST() OVER (ORDER BY spend) AS cumulative_pct
FROM buyers;
```

**בדיקה ודגש** · הקונים בהוצאה הגבוהה ביותר מקבלים 100%.

<a id="q20"></a>

### שאלה 6.20 — העשירון המוביל

מתוך קוני 2025 בחר את 10% המובילים בהוצאה, בעיגול מספר הקונים כלפי מעלה. בשוויון העדף מזהה נמוך. הצג מזהה והוצאה.

**מה מייצגת שורה בכל שלב** · קונה → מכסה מדויקת

מחשבים את המכסה מכלל הקונים לפני בחירת המקומות.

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
  customer_id,
  spend
FROM buyers
QUALIFY
  ROW_NUMBER() OVER (ORDER BY spend DESC, customer_id) <= CEIL(COUNT(*) OVER () / 10);
```

**בדיקה ודגש** · ב־11 קונים נבחרים שניים.

**דרך נוספת**

הקבוצה הראשונה מקבלת את השארית הראשונה, וגודלה הוא המכסה המעוגלת כלפי מעלה.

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
  customer_id,
  spend
FROM buyers
QUALIFY
  NTILE(10) OVER (ORDER BY spend DESC, customer_id) = 1;
```


<a id="section-6-7"></a>

## תת־פרק 6.7 — בחירה לפי סדר עדיפויות עסקי

**מטרת הלימוד** · להחיל את העדיפות העסקית לפני שוברי השוויון ולבחור נציג לכל קבוצה.

[לתוכן העניינים](#sections) · [6.21](#q21) · [6.22](#q22)

<a id="q21"></a>

### שאלה 6.21 — ניסיון התשלום המייצג

לכל הזמנה עם ניסיונות המשויכים אליה ב־2025 בחר ניסיון מוצלח בעדיפות ראשונה, ואחרת ניסיון כושל. בתוך העדיפות בחר את המאוחר ביותר ואז מזהה ניסיון גבוה. החזר הזמנה, ניסיון וסטטוס.

**מה מייצגת שורה בכל שלב** · ניסיון → הזמנה

העדיפות העסקית קודמת למועד הניסיון.

```sql
SELECT
  order_id,
  payment_id,
  status
FROM `interview_shop_clean.payments`
WHERE
  attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND order_id IS NOT NULL
QUALIFY
  ROW_NUMBER() OVER (
    PARTITION BY order_id
    ORDER BY CASE WHEN status = 'success' THEN 0 ELSE 1 END, attempted_at DESC, payment_id DESC
  ) = 1;
```

**בדיקה ודגש** · הצלחה מוקדמת גוברת על כישלון מאוחר.

<a id="q22"></a>

### שאלה 6.22 — ביקור מייצג ליום

לכל לקוח מזוהה ולכל יום UTC עם ביקורים אנושיים ב־2025 השאר ביקור אחד, המאוחר ביותר. בשוויון העדף מזהה ביקור גבוה. הצג לקוח, יום ומזהה ביקור.

**מה מייצגת שורה בכל שלב** · ביקור → לקוח ויום

מגדירים את המפתח העסקי לפני בחירת נציג מכל קבוצה.

```sql
SELECT
  customer_id,
  DATE(started_at) AS visit_day,
  visit_id
FROM `interview_shop_clean.visits`
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND customer_id IS NOT NULL
QUALIFY
  ROW_NUMBER() OVER (
    PARTITION BY customer_id, DATE(started_at)
    ORDER BY started_at DESC, visit_id DESC
  ) = 1;
```

**בדיקה ודגש** · הביקורים עשויים להיות אירועים תקינים שונים. הבחירה היא לצורכי הדוח בלבד.


<a id="section-6-8"></a>

## תת־פרק 6.8 — תרגול עצמאי משולב

**מטרת הלימוד** · לשלב סיכום, בחירה ובדיקת זכאות ולהסביר מתי מקום שהתפנה נשאר ריק.

[לתוכן העניינים](#sections) · [6.23](#q23) · [6.24](#q24) · [6.25](#q25) · [6.26](#q26)

<a id="q23"></a>

### שאלה 6.23 — מוצרים מובילים לפי קטגוריה

לכל קטגוריה בחר עד שלושה מוצרים שנמכרו ב־2025 עם ההכנסה הגבוהה ביותר לפני הנחות. בשוויון מזהה נמוך קודם. הצג קטגוריה, מוצר והכנסה.

**מה מייצגת שורה בכל שלב** · פריט → מוצר → בחירה בקטגוריה

מחברים את המוצר וההזמנה לסכום שורות הפריטים לפני הדירוג.

```sql
WITH product_totals AS (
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
  *
FROM product_totals AS s
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY category ORDER BY s.sales DESC, product_id) <= 3;
```

**בדיקה ודגש** · מחיר קטלוג אינו ההכנסה בפועל.

<a id="q24"></a>

### שאלה 6.24 — הזמנה אחרונה שלא שולמה בהצלחה

לכל קונה ב־2025 בדוק אם להזמנתו האחרונה בשנה אין ניסיון מוצלח בכל התקופה. החזר מזהי לקוח והזמנה רק במקרים כאלה.

**מה מייצגת שורה בכל שלב** · הזמנה → האחרונה → בדיקת תשלום

בחירה לפני בדיקת הקיום מונעת חזרה להזמנה ישנה.

```sql
WITH latest AS (
  SELECT
    customer_id,
    order_id
  FROM `interview_shop_clean.orders`
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
  QUALIFY
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) = 1
)
SELECT
  customer_id,
  order_id
FROM latest AS a
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.payments` AS p
    WHERE
      p.order_id = a.order_id AND p.status = 'success'
  );
```

**בדיקה ודגש** · הזמנה ללא ניסיונות צריכה להופיע אם הייתה האחרונה.

<a id="q25"></a>

### שאלה 6.25 — הקונים המובילים מבין הפעילים

בכל ערוץ בחר עד שלושה קונים שהזמינו לפחות שלוש פעמים ב־2025, לפי סך הוצאה יורד ומזהה נמוך בשוויון. הצג ערוץ, לקוח והוצאה.

**מה מייצגת שורה בכל שלב** · לקוח זכאי → בחירה בערוץ

תנאי הזכאות מגביל את המתחרים לפני הקצאת המקומות.

```sql
WITH eligible AS (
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
  HAVING
    COUNT(*) >= 3
)
SELECT
  channel,
  customer_id,
  spend
FROM eligible
QUALIFY
  ROW_NUMBER() OVER (PARTITION BY channel ORDER BY spend DESC, customer_id) <= 3;
```

**בדיקה ודגש** · מי שאינו זכאי לא תופס מקום.

<a id="q26"></a>

### שאלה 6.26 — פעילים מתוך מובילי הערוץ

בכל ערוץ קח את שלושת הקונים המובילים בהוצאה ב־2025 או את כולם אם יש פחות, מזהה נמוך קודם בשוויון. מתוכם הצג ערוץ, לקוח והוצאה רק למי שהזמין לפחות שלוש פעמים.

**מה מייצגת שורה בכל שלב** · כל קונה → מוביל → בדיקת זכאות

קובעים מקומות לפני בדיקת הסף. לא ממלאים מקום שהתפנה.

```sql
WITH buyers AS (
  SELECT
    customer_id,
    channel,
    COUNT(*) AS n,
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
), leaders AS (
  SELECT
    *
  FROM buyers
  QUALIFY
    ROW_NUMBER() OVER (PARTITION BY channel ORDER BY spend DESC, customer_id) <= 3
)
SELECT
  channel,
  customer_id,
  spend
FROM leaders
WHERE
  n >= 3;
```

**בדיקה ודגש** · אם הראשון אינו זכאי והרביעי זכאי, הרביעי מופיע בשאלה 25 בלבד.
