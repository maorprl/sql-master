# משפחה 3 — קיום והיעדר פעילות | פתרונות לעיון

21 פתרונות ראשיים ו־9 חלופות. נתוני התרגול הם דוגמאות לימודיות. השאילתות נכתבו ל־GoogleSQL בסביבת `interview_shop_clean`. הזמנים ב־UTC, לרבות מועד התחלת ביקור. הכוונה לביקורים אנושיים בלבד. אין דרישת מיון אלא אם צוינה. הניחו שכל מזהה לקוח בהזמנות שייך ללקוח רשום ושכל מוצר שנמכר קיים בקטלוג. בחישובי אחוזים המכנה אפס מחזיר NULL. אין לעגל תוצאות ביניים.

**שאלת ההכרעה** · מי מועמד להיכלל בתוצאה, איזו פעילות יכולה להכריע את הבחירה, והאם התנאים צריכים להתקיים באותה רשומה?

**דוגמת בקרה** · לקוח א קנה ספר והתקן טכנולוגי בהזמנות שונות. לקוח ב קנה את שניהם באותה הזמנה. שאלה 11 תחזיר את שניהם ושאלה 12 תחזיר רק את ב. לקוח ללא הזמנות עובר את שאלה 4 אך נכשל ב־5.

[סכמה](../SCHEMA.md) · [שאלות](QUESTIONS.md) · [ביקורת](PEDAGOGICAL-REVIEW.md)

<a id="sections"></a>

## תוכן עניינים

- [תת־פרק 3.1 — קיום והיעדר פעילות בסיסיים](#section-3-1) · שאלות 1–2
- [תת־פרק 3.2 — קיום והיעדר פעילות העומדת בתנאי](#section-3-2) · שאלות 3–5
- [תת־פרק 3.3 — מפתחות חסרים וקשרים עקיפים](#section-3-3) · שאלות 6–8
- [תת־פרק 3.4 — שילוב מספר דרישות קיום](#section-3-4) · שאלות 9–12
- [תת־פרק 3.5 — קיום והיעדר לפי תנאי מצטבר](#section-3-5) · שאלות 13–14
- [תת־פרק 3.6 — פעולות בין אוכלוסיות](#section-3-6) · שאלות 15–17
- [תת־פרק 3.7 — תרגול עצמאי משולב](#section-3-7) · שאלות 18–21

<a id="section-3-1"></a>

## תת־פרק 3.1 — קיום והיעדר פעילות בסיסיים

**מטרת הלימוד** · להחזיר כל לקוח פעם אחת גם כשיש לו כמה התאמות.

[לתוכן העניינים](#sections) · [3.1](#q1) · [3.2](#q2)

<a id="q1"></a>

### שאלה 3.1 — לקוחות שקנו השנה

מי ביצע לפחות הזמנה אחת ב־2025? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

בודקים התאמה לכל לקוח. מספר ההתאמות אינו משנה את הפלט.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · גם שלוש רכישות מניבות מזהה אחד.

**דרך נוספת**

כאשר דרוש רק המזהה וכל מזמין רשום, אפשר להתחיל מההזמנות.

```sql
SELECT DISTINCT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL;
```

<a id="q2"></a>

### שאלה 3.2 — לקוחות ללא הזמנות

מי מהלקוחות לא ביצע שום הזמנה בשנת 2025? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

מתחילים מכל הלקוחות כדי לכלול גם את מי שאין לו רשומת הזמנה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · לקוח שהזמין רק ב־2024 עובר את התנאי.

**דרך נוספת**

בחיבור חיצוני מסננים שנה בתוך תנאי ההתאמה ובודקים מזהה הזמנה שאינו חסר במקור.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
LEFT JOIN `interview_shop_clean.orders` AS a
  ON a.customer_id = c.customer_id
  AND order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
WHERE
  a.order_id IS NULL;
```


<a id="section-3-2"></a>

## תת־פרק 3.2 — קיום והיעדר פעילות העומדת בתנאי

**מטרת הלימוד** · להבחין בין לקוח שלא ביצע רכישה גדולה ללקוח שקנה רק בסכומים קטנים.

[לתוכן העניינים](#sections) · [3.3](#q3) · [3.4](#q4) · [3.5](#q5)

<a id="q3"></a>

### שאלה 3.3 — רכישה בסכום גבוה

מי ביצע ב־2025 הזמנה אחת לפחות של 1,000 ומעלה? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

בודקים תאריך וסכום באותה שורה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND amount >= 1000
  );
```

**בדיקה ודגש** · שתי הזמנות של 600 אינן מספיקות.

<a id="q4"></a>

### שאלה 3.4 — לקוחות ללא רכישה גדולה

מי לא ביצע ב־2025 שום הזמנה בסך 1,000 ומעלה? כלול גם מי שלא קנה כלל. החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

שוללים רק את קיום ההזמנה הגדולה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND amount >= 1000
  );
```

**בדיקה ודגש** · אין דרישה לפעילות. שימו לב מה משתנה בשאלה הבאה.

<a id="q5"></a>

### שאלה 3.5 — קונים של הזמנות קטנות בלבד

מי קנה ב־2025 וכל הזמנותיו באותה שנה היו מתחת ל־1,000? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

דורשים הזמנה כלשהי ושוללים דוגמה נגדית.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND amount >= 1000
  );
```

**בדיקה ודגש** · לקוח ללא רכישה נגרע כאן.

**דרך נוספת**

בסכומים ידועים די לבדוק את ההזמנה היקרה ביותר.

```sql
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  customer_id
HAVING
  MAX(amount) < 1000;
```


<a id="section-3-3"></a>

## תת־פרק 3.3 — מפתחות חסרים וקשרים עקיפים

**מטרת הלימוד** · לבדוק התאמה כשהמפתח עשוי להיות חסר או כשהקשר עובר דרך טבלה נוספת.

[לתוכן העניינים](#sections) · [3.6](#q6) · [3.7](#q7) · [3.8](#q8)

<a id="q6"></a>

### שאלה 3.6 — הזמנות ללא תשלום מוצלח

אילו הזמנות מ־2025 אינן קשורות לאף ניסיון מוצלח בכל התקופה? החזר מזהה הזמנה.

**מה מייצגת שורה בכל שלב** · הזמנה → הזמנה

בודקים התאמה לפי הזמנה, גם כשהתשלום נרשם במועד אחר.

```sql
SELECT
  a.order_id
FROM `interview_shop_clean.orders` AS a
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.payments` AS p
    WHERE
      p.order_id = a.order_id AND p.status = 'success'
  );
```

**בדיקה ודגש** · מזהה הזמנה חסר בתשלומים לא אמור להעלים תוצאות. NOT IN מול רשימה עם NULL עלול להחזיר ערך לא ידוע.

**דרך נוספת**

החלופה מסננת ערכים חסרים במפורש ומניחה שמפתח ההזמנה החיצוני קיים.

```sql
SELECT
  order_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND NOT order_id IN (
    SELECT
      order_id
    FROM `interview_shop_clean.payments`
    WHERE
      status = 'success' AND order_id IS NOT NULL
  );
```

<a id="q7"></a>

### שאלה 3.7 — מוצרים שלא נמכרו

אילו מוצרים בקטלוג לא הופיעו באף שורת פריט של הזמנת 2025? הצג מזהה מוצר וקטגוריה.

**מה מייצגת שורה בכל שלב** · מוצר → מוצר

התאריך נמצא בהזמנות והקשר למוצר נמצא בפריטים.

```sql
SELECT
  g.product_id,
  g.category
FROM `interview_shop_clean.products` AS g
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.order_items` AS i
    JOIN `interview_shop_clean.orders` AS a
      USING (order_id)
    WHERE
      i.product_id = g.product_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · מכירה בשנה אחרת לא פוסלת את המוצר.

<a id="q8"></a>

### שאלה 3.8 — קונים של מוצר מסוים

מי רכש את מוצר 10 ב־2025? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

אפשר להגדיר רשימה של הזמנות מתאימות ולבדוק השתייכות.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND order_id IN (
        SELECT
          order_id
        FROM `interview_shop_clean.order_items`
        WHERE
          product_id = 10
      )
  );
```

**בדיקה ודגש** · הופעות חוזרות של המוצר אינן מכפילות לקוח.


<a id="section-3-4"></a>

## תת־פרק 3.4 — שילוב מספר דרישות קיום

**מטרת הלימוד** · להחליט אם שתי העדויות צריכות להשתייך לאותו לקוח או גם לאותה הזמנה.

[לתוכן העניינים](#sections) · [3.9](#q9) · [3.10](#q10) · [3.11](#q11) · [3.12](#q12)

<a id="q9"></a>

### שאלה 3.9 — לקוחות שחזרו לקנות

מי קנה גם ב־2024 וגם ב־2025? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

כל תקופה דורשת שורת הזמנה משלה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · אותה הזמנה אינה יכולה להשתייך לשתי השנים.

**דרך נוספת**

בחיתוך משווים את אותו מפתח בשני הצדדים.

```sql
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2024-01-01'
  AND order_date < DATE '2025-01-01'
INTERSECT DISTINCT
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

<a id="q10"></a>

### שאלה 3.10 — קונים שלא חזרו

מי קנה ב־2024 ולא קנה ב־2025? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

שומרים את שנת הבסיס והופכים את תנאי השנה השנייה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2024-01-01'
      AND order_date < DATE '2025-01-01'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · סכום גדלי הקבוצות בשאלות 9 ו־10 צריך להיות מספר קוני 2024.

**דרך נוספת**

סדר הקבוצות בהפרש משנה את התשובה.

```sql
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2024-01-01'
  AND order_date < DATE '2025-01-01'
EXCEPT DISTINCT
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01';
```

<a id="q11"></a>

### שאלה 3.11 — קנייה משתי קטגוריות

מי קנה ב־2025 גם מוצר Tech וגם מוצר Books, באותה הזמנה או בהזמנות שונות? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

בודקים לכל קטגוריה קיום ברמת הלקוח.

```sql
WITH cart AS (
  SELECT DISTINCT
    customer_id,
    order_id,
    category
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.order_items`
    USING (order_id)
  JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM cart AS x
    WHERE
      x.customer_id = c.customer_id AND x.category = 'Tech'
  )
  AND EXISTS(
    SELECT
      1
    FROM cart AS x
    WHERE
      x.customer_id = c.customer_id AND x.category = 'Books'
  );
```

**בדיקה ודגש** · לקוח עם שתי הזמנות נפרדות יכול להופיע.

<a id="q12"></a>

### שאלה 3.12 — שתי קטגוריות בסל אחד

מי ביצע ב־2025 הזמנה אחת לפחות שהכילה גם Tech וגם Books? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

שתי הבדיקות חייבות לשתף את אותה הזמנה.

```sql
WITH cart AS (
  SELECT DISTINCT
    customer_id,
    order_id,
    category
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.order_items`
    USING (order_id)
  JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT DISTINCT
  customer_id
FROM cart
GROUP BY
  customer_id,
  order_id
HAVING
  COUNTIF(category = 'Tech') > 0 AND COUNTIF(category = 'Books') > 0;
```

**בדיקה ודגש** · שני סלים נפרדים לא מספיקים. התוצאה מוכלת בתוצאת 11.

**דרך נוספת**

שתי בדיקות הקיום מתייחסות לאותה שורת הזמנה חיצונית. בסוף מסירים חזרות של הלקוח.

```sql
SELECT DISTINCT
  a.customer_id
FROM `interview_shop_clean.orders` AS a
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.order_items` AS i
    JOIN `interview_shop_clean.products` AS g
      USING (product_id)
    WHERE
      i.order_id = a.order_id AND g.category = 'Tech'
  )
  AND EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.order_items` AS i
    JOIN `interview_shop_clean.products` AS g
      USING (product_id)
    WHERE
      i.order_id = a.order_id AND g.category = 'Books'
  );
```


<a id="section-3-5"></a>

## תת־פרק 3.5 — קיום והיעדר לפי תנאי מצטבר

**מטרת הלימוד** · לסכם יחידות לכל הזמנה לפני בדיקת הזכאות של הלקוח.

[לתוכן העניינים](#sections) · [3.13](#q13) · [3.14](#q14)

<a id="q13"></a>

### שאלה 3.13 — לקוחות עם סל רב יחידות

מי ביצע ב־2025 לפחות הזמנה אחת של חמש יחידות ומעלה בכל שורותיה יחד? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

מזהים הזמנות עם חמש יחידות לפחות ואז בודקים לאילו לקוחות יש הזמנה מתאימה בשנה המבוקשת.

```sql
WITH baskets AS (
  SELECT
    order_id
  FROM `interview_shop_clean.order_items`
  GROUP BY
    order_id
  HAVING
    SUM(quantity) >= 5
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    JOIN baskets
      USING (order_id)
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND a.customer_id = c.customer_id
  );
```

**בדיקה ודגש** · שלוש יחידות ועוד שתיים באותה הזמנה מספיקות.

<a id="q14"></a>

### שאלה 3.14 — קונים ללא סל רב יחידות

מי קנה ב־2025 אך באף הזמנה לא הגיע לחמש יחידות? הזמנה ללא פריטים נחשבת ריקה. החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

דורשים רכישה ושוללים כל סל שהגיע לסף.

```sql
WITH baskets AS (
  SELECT
    order_id
  FROM `interview_shop_clean.order_items`
  GROUP BY
    order_id
  HAVING
    SUM(quantity) >= 5
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    JOIN baskets
      USING (order_id)
    WHERE
      order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
      AND a.customer_id = c.customer_id
  );
```

**בדיקה ודגש** · הסכום המצטבר השנתי יכול להיות גבוה מחמש.


<a id="section-3-6"></a>

## תת־פרק 3.6 — פעולות בין אוכלוסיות

**מטרת הלימוד** · להבחין בין פעילות באחד המקורות לפחות, במקור אחד בלבד או במקור מסוים בלבד.

[לתוכן העניינים](#sections) · [3.15](#q15) · [3.16](#q16) · [3.17](#q17)

<a id="q15"></a>

### שאלה 3.15 — ביקור או קנייה

מי ביקר באתר בביקור אנושי מזוהה או הזמין ב־2025, כולל מי שעשה את שניהם? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

משתמשים בשני מקורות בלי להכפיל את הלקוח.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.visits` AS v
    WHERE
      v.customer_id = c.customer_id
      AND NOT is_bot
      AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
      AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  )
  OR EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · בדקו שמי שביצע את שתי הפעילויות מופיע פעם אחת.

**דרך נוספת**

האיחוד מסיר חזרות בין המקורות ובתוכם בהנחת תקינות מפתחות.

```sql
SELECT
  customer_id
FROM `interview_shop_clean.visits`
WHERE
  NOT is_bot
  AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
  AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  AND customer_id IS NOT NULL
UNION DISTINCT
SELECT
  customer_id
FROM `interview_shop_clean.orders`
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
  AND customer_id IS NOT NULL;
```

<a id="q16"></a>

### שאלה 3.16 — פעילות מסוג אחד בלבד

מי ביקר בביקור אנושי מזוהה או הזמין ב־2025, אך לא עשה את שניהם? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

משווים שתי תשובות בוליאניות. בדיוק אחת צריכה להיות אמת.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  (
    EXISTS(
      SELECT
        1
      FROM `interview_shop_clean.visits` AS v
      WHERE
        v.customer_id = c.customer_id
        AND NOT is_bot
        AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
        AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
    )
  ) <> (
    EXISTS(
      SELECT
        1
      FROM `interview_shop_clean.orders` AS a
      WHERE
        a.customer_id = c.customer_id
        AND order_date >= DATE '2025-01-01'
        AND order_date < DATE '2026-01-01'
    )
  );
```

**בדיקה ודגש** · שני ערכי שקר אינם עוברים.

<a id="q17"></a>

### שאלה 3.17 — ביקור ללא רכישה שנתית

מי ביקר באתר בביקור אנושי מזוהה ב־2025 אך לא ביצע שום הזמנה באותה שנה? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

בוחנים את כל ההזמנות של הלקוח.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.visits` AS v
    WHERE
      v.customer_id = c.customer_id
      AND NOT is_bot
      AND started_at >= TIMESTAMP '2025-01-01 00:00:00+00'
      AND started_at < TIMESTAMP '2026-01-01 00:00:00+00'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · ביקור בודד ללא המרה אינו מוכיח שהלקוח לא רכש בביקור אחר.


<a id="section-3-7"></a>

## תת־פרק 3.7 — תרגול עצמאי משולב

**מטרת הלימוד** · לבחור עצמאית את הישות שעליה נבדקים התנאים ולהתמודד עם דרישה המכסה את כל הקטגוריות.

[לתוכן העניינים](#sections) · [3.18](#q18) · [3.19](#q19) · [3.20](#q20) · [3.21](#q21)

<a id="q18"></a>

### שאלה 3.18 — תקלת תשלום ללא רכישה

מי חווה ב־2025 לפחות כישלון תשלום אחד ולא קנה בשנה זו? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

משייכים כישלון ללקוח גם ללא הזמנה.

```sql
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.payments` AS p
    WHERE
      p.customer_id = c.customer_id
      AND attempted_at >= TIMESTAMP '2025-01-01 00:00:00+00'
      AND attempted_at < TIMESTAMP '2026-01-01 00:00:00+00'
      AND status = 'failed'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · אל תדרשו מזהה הזמנה מהניסיון הכושל.

<a id="q19"></a>

### שאלה 3.19 — קנייה מכל הקטגוריות

מי קנה ב־2025 מכל קטגוריה שמופיעה בקטלוג? הנח קטלוג לא ריק עם קטגוריות ידועות. החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

משווים את מספר הקטגוריות השונות של הקונה למספרן בקטלוג כולו.

```sql
SELECT
  customer_id
FROM `interview_shop_clean.orders`
JOIN `interview_shop_clean.order_items`
  USING (order_id)
JOIN `interview_shop_clean.products`
  USING (product_id)
WHERE
  order_date >= DATE '2025-01-01'
  AND order_date < DATE '2026-01-01'
GROUP BY
  customer_id
HAVING
  COUNT(DISTINCT category) = (
    SELECT
      COUNT(DISTINCT category)
    FROM `interview_shop_clean.products`
  );
```

**בדיקה ודגש** · המכנה כולל גם קטגוריה שלא נמכרה כלל.

**דרך נוספת**

בחלופה בונים את כל צירופי הלקוחות והקטגוריות ומאתרים צירופים חסרים. לקוח בלי שום חוסר עומד בדרישה. מכפלת האוכלוסיות יכולה להיות יקרה.

```sql
WITH all_categories AS (
  SELECT DISTINCT
    category
  FROM `interview_shop_clean.products`
), purchases AS (
  SELECT DISTINCT
    customer_id,
    category
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.order_items`
    USING (order_id)
  JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
), missing AS (
  SELECT
    c.customer_id,
    k.category
  FROM `interview_shop_clean.customers` AS c
  CROSS JOIN all_categories AS k
  LEFT JOIN purchases AS p
    ON p.customer_id = c.customer_id AND p.category = k.category
  WHERE
    p.customer_id IS NULL
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM missing AS m
    WHERE
      m.customer_id = c.customer_id
  );
```

<a id="q20"></a>

### שאלה 3.20 — קנייה בלעדית של ספרים

מי רכש לפחות פריט Books ב־2025 ולא רכש באותה שנה שום פריט מקטגוריה אחרת? הנח קטגוריות ידועות. החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

דרושה עדות חיובית וגם שלילת כל קטגוריה אחרת.

```sql
WITH cart AS (
  SELECT DISTINCT
    customer_id,
    order_id,
    category
  FROM `interview_shop_clean.orders`
  JOIN `interview_shop_clean.order_items`
    USING (order_id)
  JOIN `interview_shop_clean.products`
    USING (product_id)
  WHERE
    order_date >= DATE '2025-01-01'
    AND order_date < DATE '2026-01-01'
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM cart AS x
    WHERE
      x.customer_id = c.customer_id AND x.category = 'Books'
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM cart AS x
    WHERE
      x.customer_id = c.customer_id AND x.category <> 'Books'
  );
```

**בדיקה ודגש** · גם הזמנה מעורבת אחת פוסלת לקוח.

<a id="q21"></a>

### שאלה 3.21 — תשלום שהצליח וגם נכשל

מי ביצע ב־2025 הזמנה שאליה משויכים גם ניסיון כושל וגם ניסיון מוצלח, בכל מועד ובכל סדר? החזר מזהי לקוחות בלבד, פעם אחת לכל לקוח.

**מה מייצגת שורה בכל שלב** · לקוח → לקוח שעומד בתנאי

שני הניסיונות צריכים להיות מקושרים לאותו מזהה הזמנה.

```sql
WITH mixed AS (
  SELECT
    order_id
  FROM `interview_shop_clean.payments`
  WHERE
    order_id IS NOT NULL
  GROUP BY
    order_id
  HAVING
    COUNTIF(status = 'success') > 0 AND COUNTIF(status = 'failed') > 0
)
SELECT
  c.customer_id
FROM `interview_shop_clean.customers` AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM `interview_shop_clean.orders` AS a
    JOIN mixed
      USING (order_id)
    WHERE
      a.customer_id = c.customer_id
      AND order_date >= DATE '2025-01-01'
      AND order_date < DATE '2026-01-01'
  );
```

**בדיקה ודגש** · כישלון ללא מזהה הזמנה לא מוכיח דבר לגבי הזמנה מסוימת. סדר הזמנים אינו חלק מהדרישה.
