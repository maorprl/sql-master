# שלב 2 — פתרונות ודגשים

[חזרה למסלול](../LEARNING-PATH.md) · [סכמה וכללים](../SCHEMA.md) · [סדר התרגול](README.md)

<a id="n1"></a>

### N1 — מעגל הלקוחות

[לשאלה](QUESTIONS.md#n1)

יוצרים שני כיוונים ומסירים כפילויות לפני החזרת כל הלקוחות.

```sql
WITH edges AS (
  SELECT customer_id AS a, referrer_id AS b
  FROM `interview_shop_clean.customers`
  UNION DISTINCT
  SELECT referrer_id, customer_id
  FROM `interview_shop_clean.customers`
)
SELECT c.customer_id, COUNT(peer.customer_id) AS contacts
FROM `interview_shop_clean.customers` c
LEFT JOIN edges e ON e.a = c.customer_id AND e.a != e.b
LEFT JOIN `interview_shop_clean.customers` peer ON peer.customer_id = e.b
GROUP BY c.customer_id;
```

**בדיקה עצמית** — אם 1 ו־2 הפנו זה את זה ו־3 הפנה את עצמו, התוצאות הן 1, 1, 0.

<a id="n2"></a>

### N2 — אחריות לנכסים

[לשאלה](QUESTIONS.md#n2)

המפתח הוא עובד, סוג ומספר. לשימוש בין דוחות אפשר לשמור את links כתצוגה. זהו תרגול רכיב ה־SQL של משימת המידול.

```sql
WITH staff AS (
  SELECT 1 id, 'Lead' role_name UNION ALL SELECT 2,'DA' UNION ALL SELECT 3,'DA'
), assignments AS (
  SELECT 1 id, 'table' kind, 7 asset UNION ALL SELECT 1,'table',7
  UNION ALL SELECT 1,'report',7 UNION ALL SELECT 2,'table',7
), links AS (
  SELECT DISTINCT id, kind, asset FROM assignments
  WHERE kind IS NOT NULL AND asset IS NOT NULL
)
SELECT id, role_name, COUNT(asset) AS assets
FROM staff LEFT JOIN links USING(id)
GROUP BY id, role_name;
```

**בדיקה עצמית** — עובדים 1, 2, 3 מקבלים 2, 1, 0. ספירה לפי מספר בלבד מפספסת את הדוח.

<a id="n3"></a>

### N3 — חלון הראווה

[לשאלה](QUESTIONS.md#n3)

סך הקטגוריה כולל גם את המוצרים שלא יוצגו. אפשר לדרג במקביל כל עוד לא מצמצמים את בסיס הסכום.

```sql
WITH sales AS (
  SELECT category, product_id, SUM(quantity * unit_price) AS revenue
  FROM `interview_shop_clean.order_items`
  JOIN `interview_shop_clean.orders` USING(order_id)
  JOIN `interview_shop_clean.products` USING(product_id)
  WHERE EXTRACT(YEAR FROM order_date) = 2025
  GROUP BY category, product_id
), selected AS (
  SELECT category FROM sales GROUP BY category
  ORDER BY SUM(revenue) DESC, category LIMIT 3
)
SELECT category, product_id, revenue
FROM sales JOIN selected USING(category)
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY category ORDER BY revenue DESC, product_id
) <= 2;
```

**בדיקה עצמית** — אם שתי קטגוריות מובילות בפער, קטגוריה עם 4+4+4 גוברת על קטגוריה עם 11, אף שיוצגו ממנה רק 8.

<a id="n4"></a>

### N4 — חשיפות בקמפיין

[לשאלה](QUESTIONS.md#n4)

מצמצמים התאמות לאחת לחשיפה תוך שמירת מי שלא נמצא לו ציון.

```sql
WITH impressions AS (
  SELECT 1 event_id, 1 u, 2 d, 1 clicked UNION ALL SELECT 2,1,4,0
  UNION ALL SELECT 3,1,6,1 UNION ALL SELECT 4,2,4,0
), scores AS (
  SELECT 1 u, 1 b, 5 e, 200 score UNION ALL SELECT 1,4,6,210
), matched AS (
  SELECT i.*, s.score
  FROM impressions i LEFT JOIN scores s
    ON i.u=s.u AND i.d>=s.b AND i.d<s.e
  QUALIFY ROW_NUMBER() OVER(PARTITION BY event_id ORDER BY b DESC)=1
)
SELECT CASE WHEN score IS NULL THEN 'unknown'
            WHEN score<=200 THEN 'low' ELSE 'high' END AS band,
       COUNT(*) AS views, COUNT(DISTINCT u) AS users,
       100*AVG(clicked) AS ctr
FROM matched GROUP BY band;
```

**בדיקה עצמית** — נמוך 1,1,100%. גבוה 1,1,0%. חסר 2,2,50%. סך החשיפות 4.

<a id="n5"></a>

### N5 — לקוחות והכנסה בתחילת תקופה

[לשאלה](QUESTIONS.md#n5)

מקבעים לקוחות בפתיחה ומגבילים את ההכנסה הנשמרת לכל לקוח לפני הסכימה. נמדדת נטישה בין נקודות זמן.

```sql
WITH subs AS (
  SELECT 1 u, 0 b, 20 e, 100 fee UNION ALL SELECT 1,20,100,150
  UNION ALL SELECT 2,0,30,100 UNION ALL SELECT 3,0,100,100
  UNION ALL SELECT 4,25,100,90 UNION ALL SELECT 5,50,100,80
), initial AS (
  SELECT u, fee FROM subs WHERE b<=10 AND e>10
), final_state AS (
  SELECT u, fee FROM subs WHERE b<=30 AND e>30
)
SELECT COUNT(*) AS base_size, COUNTIF(z.u IS NULL) AS lost,
       100*SAFE_DIVIDE(SUM(LEAST(a.fee,COALESCE(z.fee,0))),
                       SUM(a.fee)) AS grr
FROM initial a LEFT JOIN final_state z USING(u);
```

**בדיקה עצמית** — 3 לקוחות בפתיחה, אחד אבד, 200 מתוך 300 נשמרו. מצטרף ביום 25 אינו בבסיס.

<a id="n6"></a>

### N6 — חזרה לאחר הצטרפות

[לשאלה](QUESTIONS.md#n6)

ההצטרפות נקבעת פעם אחת. בודקים פעילות לפי יום אישי לכל אופק ומחשבים מכנה נפרד.

```sql
WITH subs AS (
  SELECT 1 u, 0 b, 20 e, 100 fee UNION ALL SELECT 1,20,100,150
  UNION ALL SELECT 2,0,30,100 UNION ALL SELECT 3,0,100,100
  UNION ALL SELECT 4,25,100,90 UNION ALL SELECT 5,50,100,80
), firsts AS (
  SELECT u, MIN(b) AS joined FROM subs GROUP BY u
), targets AS (
  SELECT u, DIV(joined,30) AS cohort, h, joined+h AS target_day
  FROM firsts CROSS JOIN UNNEST([10,30]) AS h
)
SELECT cohort,h,COUNTIF(target_day<=55) AS eligible,
       COUNT(s.u) AS active,
       100*SAFE_DIVIDE(COUNT(s.u),COUNTIF(target_day<=55)) AS pct
FROM targets t LEFT JOIN subs s
  ON t.u=s.u AND target_day<=55 AND target_day>=s.b AND target_day<s.e
GROUP BY cohort,h;
```

**בדיקה עצמית** — קבוצה 0 ביום 10 מקבלת 4 מתוך 4 וביום 30 מקבלת 3 מתוך 4. בקבוצה 1 שני המכנים אפס והשיעורים חסרים.

<a id="n7"></a>

### N7 — דקות נהיגה יומיות

[לשאלה](QUESTIONS.md#n7)

מייצרים רק ימים שנחתכו בנסיעה ומחשבים את החלק שבתוך כל יום. הפחתת דקה מונעת יום מדומה בחצות.

```sql
WITH trips AS (
  SELECT 1 driver, 1430 b, 1460 e UNION ALL SELECT 2,1439,4320
  UNION ALL SELECT 1,1500,1510
)
SELECT driver,d,
       SUM(LEAST(e,1440*(d+1))-GREATEST(b,1440*d)) AS minutes
FROM trips CROSS JOIN UNNEST(GENERATE_ARRAY(DIV(b,1440),DIV(e-1,1440))) AS d
GROUP BY driver,d;
```

**בדיקה עצמית** — נהג 1 מקבל 10 ו־30 דקות בימים 0 ו־1. נהג 2 מקבל 1, 1440, 1440 בימים 0 עד 2. בסך הכול 2,921 דקות.
