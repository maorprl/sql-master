# משפחה 2 — פתרונות

פתרונות BigQuery לפי הסדר הסופי. טרם הורצו בפועל.

## שאלה 1 — סינון קבוצות — רענון

לקוחות שביצעו לפחות 5 הזמנות וסך הוצאתם גבוה מ־5,000.

```sql
SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total_amount
FROM `interview_shop_clean.orders`
GROUP BY customer_id
HAVING COUNT(*) >= 5 AND SUM(amount) > 5000;
```

**דגש:** רענון בלבד: GROUP BY ו-HAVING.

## שאלה 2 — סינון רשומות לפי מדד כללי

הזמנות שסכומן גבוה מממוצע כלל ההזמנות.

```sql
SELECT * FROM `interview_shop_clean.orders`
WHERE amount > (SELECT AVG(amount) FROM `interview_shop_clean.orders`);
```

**דגש:** מדד סקלרי כללי לסינון רשומות.

## שאלה 3 — הפרדת אוכלוסיות החישוב והסינון

הזמנות ב־2025 שסכומן גבוה מממוצע ההזמנות ב־2024.

```sql
SELECT * FROM `interview_shop_clean.orders`
WHERE EXTRACT(YEAR FROM order_date) = 2025
AND amount > (SELECT AVG(amount) FROM `interview_shop_clean.orders` WHERE EXTRACT(YEAR FROM order_date) = 2024);
```

**דגש:** אוכלוסיית השאילתה הפנימית עצמאית.

## שאלה 4 — סינון קבוצות לפי מדד כללי

לקוחות שממוצע ההזמנות שלהם גבוה מממוצע כלל ההזמנות.

```sql
SELECT customer_id, AVG(amount) AS avg_amount
FROM `interview_shop_clean.orders`
GROUP BY customer_id
HAVING AVG(amount) > (SELECT AVG(amount) FROM `interview_shop_clean.orders`);
```

**דגש:** HAVING מול מדד כללי.

## שאלה 5 — סינון לפי אגרגציה על אגרגציה

לקוחות שמספר ההזמנות שלהם גבוה מממוצע מספר ההזמנות ללקוח.

```sql
WITH customer_orders AS (
 SELECT customer_id, COUNT(*) AS order_count FROM `interview_shop_clean.orders` GROUP BY customer_id
)
SELECT * FROM customer_orders
WHERE order_count > (SELECT AVG(order_count) FROM customer_orders);
```

**דגש:** מדד ההשוואה תלוי באגרגציה קודמת.

## שאלה 6 — אגרגציות דו־שלביות באוכלוסיות שונות

לקוחות שסך הוצאתם ב־2025 גבוה מממוצע סך ההוצאה ללקוח ב־2024.

```sql
WITH spending_2024 AS (
 SELECT customer_id, SUM(amount) AS total_amount FROM `interview_shop_clean.orders`
 WHERE EXTRACT(YEAR FROM order_date) = 2024 GROUP BY customer_id
), spending_2025 AS (
 SELECT customer_id, SUM(amount) AS total_amount FROM `interview_shop_clean.orders`
 WHERE EXTRACT(YEAR FROM order_date) = 2025 GROUP BY customer_id
)
SELECT * FROM spending_2025 WHERE total_amount > (SELECT AVG(total_amount) FROM spending_2024);
```

**דגש:** שתי טבלאות ביניים עצמאיות.

## שאלה 7 — סינון אוכלוסיית החישוב

לקוחות שביצעו לפחות 3 הזמנות ב־2025 ושסך הוצאתם גבוה מממוצע סך ההוצאה של לקוחות שעמדו באותו תנאי.

```sql
WITH eligible_customers AS (
 SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total_amount FROM `interview_shop_clean.orders`
 WHERE EXTRACT(YEAR FROM order_date) = 2025 GROUP BY customer_id HAVING COUNT(*) >= 3
)
SELECT * FROM eligible_customers WHERE total_amount > (SELECT AVG(total_amount) FROM eligible_customers);
```

**דגש:** סינון קבוצות לפני חישוב ממוצע ההשוואה.

## שאלה 8 — שאילתת משנה מתואמת

הזמנות שסכומן גבוה מממוצע ההזמנות של אותו לקוח.

```sql
SELECT o.* FROM `interview_shop_clean.orders` o
WHERE o.amount > (SELECT AVG(o2.amount) FROM `interview_shop_clean.orders` o2 WHERE o2.customer_id = o.customer_id);
```

**דגש:** מדד משתנה לפי לקוח; חלופה בשאלה 11.

## שאלה 9 — חיבור מדד קבוצתי מחושב

הזמנות ב־2025 שסכומן גבוה מממוצע ההזמנות של אותו לקוח ב־2024.

```sql
WITH customer_avg_2024 AS (
 SELECT customer_id, AVG(amount) AS avg_amount FROM `interview_shop_clean.orders`
 WHERE EXTRACT(YEAR FROM order_date) = 2024 GROUP BY customer_id
)
SELECT o.*, a.avg_amount FROM `interview_shop_clean.orders` o
JOIN customer_avg_2024 a ON o.customer_id = a.customer_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2025 AND o.amount > a.avg_amount;
```

**דגש:** לקוח ללא בסיס השוואה ב־2024 אינו נכלל.

## שאלה 10 — חיבור מדד קבוצתי ממספר טבלאות

הזמנות שסכומן גבוה מממוצע ההזמנות של לקוחות באותו ערוץ גיוס.

```sql
WITH channel_avg AS (
 SELECT c.channel, AVG(o.amount) AS avg_amount FROM `interview_shop_clean.orders` o
 JOIN `interview_shop_clean.customers` c ON o.customer_id = c.customer_id GROUP BY c.channel
)
SELECT o.*, c.channel, a.avg_amount FROM `interview_shop_clean.orders` o
JOIN `interview_shop_clean.customers` c ON o.customer_id = c.customer_id
JOIN channel_avg a ON c.channel IS NOT DISTINCT FROM a.channel
WHERE o.amount > a.avg_amount;
```

**דגש:** חיבור מדד לערוץ; טיפול בערוץ NULL.

## שאלה 11 — הקניית פונקציות חלון

פתרו מחדש את שאלה 8 באמצעות פונקציית חלון (תרגיל מעבר).

```sql
SELECT *, AVG(amount) OVER (PARTITION BY customer_id) AS customer_avg
FROM `interview_shop_clean.orders`
QUALIFY amount > customer_avg;
```

**דגש:** OVER, PARTITION BY, QUALIFY ושמירת גרעין הרשומות.

## שאלה 12 — פונקציית חלון על תוצאת אגרגציה

מוצרים שהכנסותיהם גבוהות מממוצע ההכנסות למוצר בקטגוריה שלהם.

```sql
WITH product_revenue AS (
 SELECT p.product_id, p.category, SUM(i.quantity * i.unit_price) AS revenue
 FROM `interview_shop_clean.order_items` i JOIN `interview_shop_clean.products` p ON i.product_id = p.product_id
 GROUP BY p.product_id, p.category
)
SELECT *, AVG(revenue) OVER (PARTITION BY category) AS category_avg
FROM product_revenue QUALIFY revenue > category_avg;
```

**דגש:** הכנסות לפני הנחות; חלון על אגרגציה.

## שאלה 13 — פונקציות חלון באוכלוסיות שונות

לקוחות שסך הוצאתם גבוה מהממוצע ללקוח בערוץ שלהם וגם מהממוצע הכללי ללקוח.

```sql
WITH customer_spending AS (
 SELECT o.customer_id, c.channel, SUM(o.amount) AS total_amount
 FROM `interview_shop_clean.orders` o JOIN `interview_shop_clean.customers` c ON o.customer_id = c.customer_id
 GROUP BY o.customer_id, c.channel
)
SELECT *, AVG(total_amount) OVER (PARTITION BY channel) AS channel_avg,
 AVG(total_amount) OVER () AS overall_avg
FROM customer_spending QUALIFY total_amount > channel_avg AND total_amount > overall_avg;
```

**דגש:** חלון קבוצתי וחלון כללי.

## שאלה 14 — שילוב חלון ושאילתת משנה

הזמנות ב־2025 שסכומן גבוה מממוצע ההזמנות של אותו לקוח ב־2025 וגם מהממוצע הכללי ב־2024.

```sql
SELECT *, AVG(amount) OVER (PARTITION BY customer_id) AS customer_avg
FROM `interview_shop_clean.orders` WHERE EXTRACT(YEAR FROM order_date) = 2025
QUALIFY amount > customer_avg AND amount > (
 SELECT AVG(amount) FROM `interview_shop_clean.orders` WHERE EXTRACT(YEAR FROM order_date) = 2024
);
```

**דגש:** WHERE קובע אוכלוסיית החלון; שאילתת המשנה עצמאית.

## שאלה 15 — החרגת הרשומה הנוכחית

הזמנות שסכומן גבוה לפחות פי שניים מממוצע יתר ההזמנות של אותו לקוח.

```sql
WITH order_metrics AS (
 SELECT *, SUM(amount) OVER (PARTITION BY customer_id) AS total_amount,
 COUNT(amount) OVER (PARTITION BY customer_id) AS order_count FROM `interview_shop_clean.orders`
)
SELECT *, SAFE_DIVIDE(total_amount - amount, order_count - 1) AS other_orders_avg
FROM order_metrics WHERE amount >= 2 * SAFE_DIVIDE(total_amount - amount, order_count - 1);
```

**דגש:** SAFE_DIVIDE מונע חלוקה באפס; הזמנה יחידה אינה נכללת.
