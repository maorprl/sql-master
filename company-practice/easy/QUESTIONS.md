# שאלות תרגול — Easy 1–3

[הקמה](README.md) · [תור התרגול](../EASY-QUEUE.md)

51 תרגילים עצמאיים ב־GoogleSQL. נוסח עבודה באנגלית המבוסס על המקור הציבורי, לא העתק של שאלת האתר. כל הנתונים סינתטיים; הפלט מתייחס אליהם בלבד. כאשר אין דרישה למיון, סדר השורות בדוגמה אינו מחייב. אין לפתוח את קובצי הבדיקות לפני ניסיון עצמאי.

החוברת מסודרת לפי [רצף התרגול הפדגוגי](../EASY-QUEUE.md). מזהי E נשארים קבועים כדי להתאים לטבלאות BigQuery. התרגיל הראשון הוא E10. לפני כל ניסיון יש לקרוא רק את התרגיל הנוכחי.

## Easy 1

<a id="e10"></a>

### E10 — Tesla · Unfinished Parts

Return the part and assembly step for unfinished assembly steps. A step without a completion timestamp is unfinished.

**Table:** `sql-interview-518218.practice_tesla.e10_parts_assembly`

| Column | Type |
| --- | --- |
| part | STRING |
| finish_date | TIMESTAMP |
| assembly_step | INT64 |

Example input:

| part | finish_date | assembly_step |
| --- | --- | --- |
| wheel | 2024-01-01 12:00:00 | 1 |
| wheel | `NULL` | 2 |
| seat | `NULL` | 1 |
| door | 2024-01-02 09:00:00 | 1 |

**Expected output:**

| part | assembly_step |
| --- | --- |
| wheel | 2 |
| seat | 1 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/tesla-unfinished-parts)

---

<a id="e07"></a>

### E07 — monday.com · איתור פרטי לקוח

Return all customer records whose company name contains tech, ignoring case.

**Table:** `sql-interview-518218.practice_monday_com.e07_customers`

| Column | Type |
| --- | --- |
| customer_id | INT64 |
| first_name | STRING |
| last_name | STRING |
| email | STRING |
| company_name | STRING |

Example input:

| customer_id | first_name | last_name | email | company_name |
| --- | --- | --- | --- | --- |
| 1 | Ada | Ray | a@example.test | TechWorks |
| 2 | Ben | Fox | b@example.test | Retail Ltd |
| 3 | Cia | Kay | c@example.test | Biotech |
| 4 | Dan | Li | d@example.test | `NULL` |

**Expected output:**

| customer_id | first_name | last_name | email | company_name |
| --- | --- | --- | --- | --- |
| 1 | Ada | Ray | a@example.test | TechWorks |
| 3 | Cia | Kay | c@example.test | Biotech |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/monday-com-sql-interview-questions)

---

<a id="e05"></a>

### E05 — Microsoft · לקוחות לניתוח מכירות

Return all sales records for software sold after 2015 outside Europe. Product type and region use the displayed spelling.

**Table:** `sql-interview-518218.practice_microsoft.e05_sales`

| Column | Type |
| --- | --- |
| sales_id | INT64 |
| customer_id | STRING |
| product_id | STRING |
| product_type | STRING |
| sales_year | INT64 |
| sales_region | STRING |
| units_sold | INT64 |

Example input:

| sales_id | customer_id | product_id | product_type | sales_year | sales_region | units_sold |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | C1 | P1 | Software | 2016 | Asia | 10 |
| 2 | C2 | P2 | Hardware | 2024 | Asia | 50 |
| 3 | C1 | P1 | Software | 2015 | Asia | 30 |
| 4 | C3 | P2 | Software | 2024 | Europe | 40 |
| 5 | C4 | P3 | Software | 2025 | North America | 12 |

**Expected output:**

| sales_id | customer_id | product_id | product_type | sales_year | sales_region | units_sold |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | C1 | P1 | Software | 2016 | Asia | 10 |
| 5 | C4 | P3 | Software | 2025 | North America | 12 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/microsoft-sql-interview-questions)

---

<a id="e01"></a>

### E01 — Booking.com · חיפוש ברשומות לקוחות

Return all customer records whose user-agent indicates an iPhone. Match the text iphone without regard to case.

**Table:** `sql-interview-518218.practice_booking_com.e01_customers`

| Column | Type |
| --- | --- |
| customer_id | INT64 |
| user_name | STRING |
| user_email | STRING |
| user_agent | STRING |

Example input:

| customer_id | user_name | user_email | user_agent |
| --- | --- | --- | --- |
| 1 | Ada | ada@example.test | Mozilla iPhone |
| 2 | Ben | ben@example.test | Android |
| 3 | Cia | cia@example.test | IPHONE Safari |
| 4 | Dan | dan@example.test | `NULL` |
| 5 | Eli | eli@example.test | iPad |

**Expected output:**

| customer_id | user_name | user_email | user_agent |
| --- | --- | --- | --- |
| 1 | Ada | ada@example.test | Mozilla iPhone |
| 3 | Cia | cia@example.test | IPHONE Safari |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/booking-sql-interview-questions)

---

<a id="e08"></a>

### E08 — Payoneer · לקוחות לפי דומיין

List customers using the Gmail domain for correspondence. Return customer_ID, First_name, Last_name and Email. Match the domain case-insensitively.

**Table:** `sql-interview-518218.practice_payoneer.e08_customers`

| Column | Type |
| --- | --- |
| customer_ID | INT64 |
| First_name | STRING |
| Last_name | STRING |
| Email | STRING |
| Country | STRING |

Example input:

| customer_ID | First_name | Last_name | Email | Country |
| --- | --- | --- | --- | --- |
| 1 | Ada | Ray | a@gmail.com | Israel |
| 2 | Ben | Fox | b@outlook.com | USA |
| 3 | Cia | Kay | c@GMAIL.COM | UK |
| 4 | Dan | Li | d@gmail.com.example | USA |
| 5 | Eli | Wu | `NULL` | Israel |

**Expected output:**

| customer_ID | First_name | Last_name | Email |
| --- | --- | --- | --- |
| 1 | Ada | Ray | a@gmail.com |
| 3 | Cia | Kay | c@GMAIL.COM |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/payoneer-sql-interview-questions)

---

<a id="e03"></a>

### E03 — Google · איתור מודעות

Return every ad record with active status, more than 500,000 impressions and a last update in calendar year 2024.

**Table:** `sql-interview-518218.practice_google.e03_ads`

| Column | Type |
| --- | --- |
| ad_id | INT64 |
| name | STRING |
| status | STRING |
| impressions | INT64 |
| last_updated | TIMESTAMP |

Example input:

| ad_id | name | status | impressions | last_updated |
| --- | --- | --- | --- | --- |
| 1 | Search | active | 600000 | 2024-01-01 00:00:00 |
| 2 | Display | active | 500000 | 2024-08-01 00:00:00 |
| 3 | Video | inactive | 700000 | 2024-06-01 00:00:00 |
| 4 | Brand | active | 800000 | 2023-12-31 23:59:59 |
| 5 | App | active | 700000 | 2024-12-31 23:59:59 |
| 6 | Shop | active | 900000 | 2025-01-01 00:00:00 |

**Expected output:**

| ad_id | name | status | impressions | last_updated |
| --- | --- | --- | --- | --- |
| 1 | Search | active | 600000 | 2024-01-01 00:00:00 |
| 5 | App | active | 700000 | 2024-12-31 23:59:59 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/google-sql-interview-questions)

---

<a id="e09"></a>

### E09 — Taboola · לקוחות לפי תבנית חיפוש

Return all records of clients located in New York whose names begin with A.

**Table:** `sql-interview-518218.practice_taboola.e09_clients`

| Column | Type |
| --- | --- |
| client_id | INT64 |
| name | STRING |
| city | STRING |

Example input:

| client_id | name | city |
| --- | --- | --- |
| 1 | Ada Ray | New York |
| 2 | Ben Fox | New York |
| 3 | Avi Kay | Boston |
| 4 | Amir Li | New York |
| 5 | Cia Wu | Boston |

**Expected output:**

| client_id | name | city |
| --- | --- | --- |
| 1 | Ada Ray | New York |
| 4 | Amir Li | New York |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/taboola-sql-interview-questions)

---

<a id="e11"></a>

### E11 — Uber · משתמשי Gmail

Return all user records with Gmail email addresses. Match the actual domain, ignoring case.

**Table:** `sql-interview-518218.practice_uber.e11_users`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| full_name | STRING |
| registration_date | DATE |
| email | STRING |

Example input:

| user_id | full_name | registration_date | email |
| --- | --- | --- | --- |
| 1 | Ada Ray | 2024-01-01 | ada@gmail.com |
| 2 | Ben Fox | 2024-02-01 | ben@outlook.com |
| 3 | Cia Kay | 2024-02-02 | cia@gmail.com |
| 4 | Dan Li | 2024-03-01 | dan@gmail.com.example |

**Expected output:**

| user_id | full_name | registration_date | email |
| --- | --- | --- | --- |
| 1 | Ada Ray | 2024-01-01 | ada@gmail.com |
| 3 | Cia Kay | 2024-02-02 | cia@gmail.com |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/uber-sql-interview-questions)

---

<a id="e02"></a>

### E02 — CVS Health · Pharmacy Analytics (Part 1)

Return the three drugs with the greatest profit (sales less cost of goods sold), showing drug and total_profit in descending profit order. Assume one row per drug and no equal profits.

**Table:** `sql-interview-518218.practice_cvs_health.e02_pharmacy_sales`

| Column | Type |
| --- | --- |
| product_id | INT64 |
| units_sold | INT64 |
| total_sales | NUMERIC |
| cogs | NUMERIC |
| manufacturer | STRING |
| drug | STRING |

Example input:

| product_id | units_sold | total_sales | cogs | manufacturer | drug |
| --- | --- | --- | --- | --- | --- |
| 1 | 100 | 3600000 | 3000000 | Aster | Alpha |
| 2 | 80 | 550000 | 900000 | Aster | Beta |
| 3 | 30 | 200000 | 300000 | Beryl | Gamma |
| 4 | 40 | 4100000 | 3510000 | Cedar | Delta |
| 5 | 60 | 1800000 | 1920000 | Beryl | Epsilon |
| 6 | 50 | 3950000 | 3850000 | Dahlia | Zeta |
| 7 | 20 | 200000 | 150000 | Cedar | Eta |
| 8 | 30 | 3950000 | 4000000 | Elm | Theta |

**Expected output:**

| drug | total_profit |
| --- | --- |
| Alpha | 600000 |
| Delta | 590000 |
| Zeta | 100000 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/top-profitable-drugs)

---

<a id="e06"></a>

### E06 — Microsoft · סינון עובדים לפי תיאור תפקיד

Return all employee records where the job description contains the word AI (case-insensitive). Match AI as a separate word.

**Table:** `sql-interview-518218.practice_microsoft.e06_employees`

| Column | Type |
| --- | --- |
| emp_id | INT64 |
| first_name | STRING |
| last_name | STRING |
| email | STRING |
| job_description | STRING |

Example input:

| emp_id | first_name | last_name | email | job_description |
| --- | --- | --- | --- | --- |
| 1 | Ada | Ray | a@example.test | AI Engineer |
| 2 | Ben | Fox | b@example.test | Retail Manager |
| 3 | Cia | Kay | c@example.test | Analyst - ai |
| 4 | Dan | Li | d@example.test | Data Engineer |

**Expected output:**

| emp_id | first_name | last_name | email | job_description |
| --- | --- | --- | --- | --- |
| 1 | Ada | Ray | a@example.test | AI Engineer |
| 3 | Cia | Kay | c@example.test | Analyst - ai |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/microsoft-sql-interview-questions)

---

<a id="e12"></a>

### E12 — Wix · משתמשים לפי דומיין

Return all customers with Gmail email addresses for a marketing campaign. Match the actual domain, ignoring case.

**Table:** `sql-interview-518218.practice_wix.e12_customers`

| Column | Type |
| --- | --- |
| customer_id | INT64 |
| first_name | STRING |
| last_name | STRING |
| email | STRING |

Example input:

| customer_id | first_name | last_name | email |
| --- | --- | --- | --- |
| 1 | Ada | Ray | a@gmail.com |
| 2 | Ben | Fox | b@outlook.com |
| 3 | Cia | Kay | c@GMAIL.COM |
| 4 | Dan | Li | d@gmail.com.example |
| 5 | Eli | Wu | `NULL` |

**Expected output:**

| customer_id | first_name | last_name | email |
| --- | --- | --- | --- |
| 1 | Ada | Ray | a@gmail.com |
| 3 | Cia | Kay | c@GMAIL.COM |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/wix-sql-interview-questions)

---

<a id="e04"></a>

### E04 — LinkedIn · פרופילים לפי כישורים

Return user profiles listing Python as a complete skill. The skills column is a comma-separated list, with optional spaces. Match case-insensitively.

**Table:** `sql-interview-518218.practice_linkedin.e04_user_profiles`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| first_name | STRING |
| last_name | STRING |
| skills | STRING |

Example input:

| user_id | first_name | last_name | skills |
| --- | --- | --- | --- |
| 1 | Ada | Ray | SQL, Python |
| 2 | Ben | Fox | Pythonista, SQL |
| 3 | Cia | Kay | PYTHON |
| 4 | Dan | Li | Excel, R |
| 5 | Eli | Wu | `NULL` |

**Expected output:**

| user_id | first_name | last_name | skills |
| --- | --- | --- | --- |
| 1 | Ada | Ray | SQL, Python |
| 3 | Cia | Kay | PYTHON |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/linkedin-sql-interview-questions)

---

## Easy 2

<a id="e16"></a>

### E16 — Amazon · Most Expensive Purchase

For every customer return their largest individual purchase amount. Sort by that amount descending. Public alternative wording; the original Premium data and exact output aliases are unavailable.

**Table:** `sql-interview-518218.practice_amazon.e16_transactions`

| Column | Type |
| --- | --- |
| transaction_id | INT64 |
| customer_id | INT64 |
| purchase_amount | NUMERIC |

Example input:

| transaction_id | customer_id | purchase_amount |
| --- | --- | --- |
| 1 | 10 | 100 |
| 2 | 10 | 90 |
| 3 | 20 | 120 |
| 4 | 20 | 5 |
| 5 | 30 | 80 |
| 6 | 40 | 30 |

**Expected output:**

| customer_id | purchase_amount |
| --- | --- |
| 20 | 120 |
| 10 | 100 |
| 30 | 80 |
| 40 | 30 |

[מקור ציבורי (עשוי לכלול פתרון)](https://www.linkedin.com/posts/rahul-kumar-9ab213157_amazon-sql-interview-question-datalemur-activity-7127343778092204032-Trx9)

---

<a id="e14"></a>

### E14 — Accenture · עלות ממוצעת של פרויקט לפי שנה

Find the average project cost in each year. Return year and avg_cost.

**Table:** `sql-interview-518218.practice_accenture.e14_projects`

| Column | Type |
| --- | --- |
| project_id | INT64 |
| year | INT64 |
| project_name | STRING |
| cost | NUMERIC |

Example input:

| project_id | year | project_name | cost |
| --- | --- | --- | --- |
| 1 | 2021 | Alpha | 100 |
| 2 | 2021 | Beta | 300 |
| 3 | 2022 | Alpha | 500 |
| 4 | 2022 | Delta | 100 |
| 5 | 2023 | Epsilon | 70 |

**Expected output:**

| year | avg_cost |
| --- | --- |
| 2021 | 200 |
| 2022 | 300 |
| 2023 | 70 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/accenture-sql-interview-questions)

---

<a id="e34"></a>

### E34 — Postmates · Customer Average Orders

Report the number of distinct customers who placed orders and the average order amount over all orders. Return customer_count and average_order_amount.

**Table:** `sql-interview-518218.practice_postmates.e34_postmates_orders`

| Column | Type |
| --- | --- |
| id | INT64 |
| customer_id | INT64 |
| courier_id | INT64 |
| seller_id | INT64 |
| order_timestamp_utc | TIMESTAMP |
| amount | NUMERIC |
| city_id | INT64 |

Example input:

| id | customer_id | courier_id | seller_id | order_timestamp_utc | amount | city_id |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | 10 | 100 | 2022-01-01 00:00:00 | 20 | 1 |
| 2 | 1 | 11 | 100 | 2022-01-02 00:00:00 | 60 | 1 |
| 3 | 2 | 10 | 101 | 2022-01-03 00:00:00 | 10 | 2 |
| 4 | 3 | 12 | 101 | 2022-01-04 00:00:00 | 70 | 2 |

**Expected output:**

| customer_count | average_order_amount |
| --- | --- |
| 3 | 40 |

[מקור ציבורי (עשוי לכלול פתרון)](https://www.stratascratch.com/blog/advanced-sql-interview-questions-you-must-know-how-to-answer)

---

<a id="e26"></a>

### E26 — JPMorgan · Cards Issued Difference

For each type of credit card, calculate the difference between largest and smallest monthly issuance amounts. Return card_name and difference, descending by difference.

**Table:** `sql-interview-518218.practice_jpmorgan.e26_monthly_cards_issued`

| Column | Type |
| --- | --- |
| card_name | STRING |
| issued_amount | INT64 |
| issue_month | INT64 |
| issue_year | INT64 |

Example input:

| card_name | issued_amount | issue_month | issue_year |
| --- | --- | --- | --- |
| A | 100 | 1 | 2021 |
| A | 300 | 2 | 2021 |
| A | 200 | 1 | 2022 |
| B | 80 | 1 | 2021 |
| B | 100 | 2 | 2021 |
| C | 40 | 1 | 2021 |

**Expected output:**

| card_name | difference |
| --- | --- |
| A | 200 |
| B | 20 |
| C | 0 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/cards-issued-difference)

---

<a id="e13"></a>

### E13 — Accenture · משך פרויקט ממוצע

Calculate the average duration in days of completed projects. Every supplied project has a start and end date. Use elapsed calendar days (end minus start), returning avg_duration_days.

**Table:** `sql-interview-518218.practice_accenture.e13_projects`

| Column | Type |
| --- | --- |
| project_id | INT64 |
| start_date | DATE |
| end_date | DATE |

Example input:

| project_id | start_date | end_date |
| --- | --- | --- |
| 1 | 2022-01-01 | 2022-01-11 |
| 2 | 2022-02-01 | 2022-02-21 |
| 3 | 2022-03-15 | 2022-03-15 |
| 4 | 2022-12-20 | 2023-01-09 |

**Expected output:**

| avg_duration_days |
| --- |
| 12.5 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/accenture-sql-interview-questions)

---

<a id="e15"></a>

### E15 — Amazon · Average Review Ratings

For each product and numeric month, find average star rating, rounded to two decimal places. Return mth, product and avg_stars, sorted by month then product.

**Table:** `sql-interview-518218.practice_amazon.e15_reviews`

| Column | Type |
| --- | --- |
| review_id | INT64 |
| user_id | INT64 |
| submit_date | TIMESTAMP |
| product_id | INT64 |
| stars | INT64 |

Example input:

| review_id | user_id | submit_date | product_id | stars |
| --- | --- | --- | --- | --- |
| 1 | 10 | 2022-06-01 00:00:00 | 100 | 5 |
| 2 | 11 | 2022-06-20 00:00:00 | 100 | 3 |
| 3 | 10 | 2022-06-20 00:00:00 | 200 | 2 |
| 4 | 12 | 2022-07-01 00:00:00 | 100 | 1 |
| 5 | 11 | 2022-07-30 00:00:00 | 100 | 4 |

**Expected output:**

| mth | product | avg_stars |
| --- | --- | --- |
| 6 | 100 | 4 |
| 6 | 200 | 2 |
| 7 | 100 | 2.5 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-avg-review-ratings)

---

<a id="e19"></a>

### E19 — CVS Health · Pharmacy Analytics (Part 2)

For each manufacturer with loss-making drugs, return manufacturer, the number of loss-making drugs and their total loss as a positive amount. Sort by total_loss descending.

**Table:** `sql-interview-518218.practice_cvs_health.e19_pharmacy_sales`

| Column | Type |
| --- | --- |
| product_id | INT64 |
| units_sold | INT64 |
| total_sales | NUMERIC |
| cogs | NUMERIC |
| manufacturer | STRING |
| drug | STRING |

Example input:

| product_id | units_sold | total_sales | cogs | manufacturer | drug |
| --- | --- | --- | --- | --- | --- |
| 1 | 100 | 3600000 | 3000000 | Aster | Alpha |
| 2 | 80 | 550000 | 900000 | Aster | Beta |
| 3 | 30 | 200000 | 300000 | Beryl | Gamma |
| 4 | 40 | 4100000 | 3510000 | Cedar | Delta |
| 5 | 60 | 1800000 | 1920000 | Beryl | Epsilon |
| 6 | 50 | 3950000 | 3850000 | Dahlia | Zeta |
| 7 | 20 | 200000 | 150000 | Cedar | Eta |
| 8 | 30 | 3950000 | 4000000 | Elm | Theta |

**Expected output:**

| manufacturer | drug_count | total_loss |
| --- | --- | --- |
| Aster | 1 | 350000 |
| Beryl | 2 | 220000 |
| Elm | 1 | 50000 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/non-profitable-drugs)

---

<a id="e37"></a>

### E37 — Taboola · ממוצע קליקים לפריט תוכן

Calculate average clicks per content item during August 2022. Return content_id and avg_clicks.

**Table:** `sql-interview-518218.practice_taboola.e37_content_clicks`

| Column | Type |
| --- | --- |
| id | INT64 |
| content_id | INT64 |
| click_date | TIMESTAMP |
| clicks | INT64 |

Example input:

| id | content_id | click_date | clicks |
| --- | --- | --- | --- |
| 1 | 10 | 2022-08-01 00:00:00 | 10 |
| 2 | 10 | 2022-08-15 00:00:00 | 30 |
| 3 | 20 | 2022-08-31 23:59:59 | 15 |
| 4 | 10 | 2022-07-31 23:59:59 | 80 |
| 5 | 20 | 2021-08-01 00:00:00 | 100 |
| 6 | 30 | 2022-09-01 00:00:00 | 100 |

**Expected output:**

| content_id | avg_clicks |
| --- | --- |
| 10 | 20 |
| 20 | 15 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/taboola-sql-interview-questions)

---

<a id="e31"></a>

### E31 — NY Times · Laptop vs. Mobile Viewership

Count total laptop views and total mobile views. Mobile includes tablets and phones. Return one row with laptop_views and mobile_views.

**Table:** `sql-interview-518218.practice_ny_times.e31_viewership`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| device_type | STRING |
| view_time | TIMESTAMP |

Example input:

| user_id | device_type | view_time |
| --- | --- | --- |
| 1 | laptop | 2022-01-01 00:00:00 |
| 1 | tablet | 2022-01-02 00:00:00 |
| 2 | phone | 2022-01-01 00:00:00 |
| 2 | phone | 2022-01-02 00:00:00 |
| 3 | laptop | 2022-01-01 00:00:00 |

**Expected output:**

| laptop_views | mobile_views |
| --- | --- |
| 2 | 3 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/laptop-mobile-viewership)

---

<a id="e25"></a>

### E25 — Intuit · QuickBooks vs TurboTax

Count the filings made using the TurboTax and QuickBooks product families across all years. Return one row with turbotax_total and quickbooks_total. Each user files at most once per year.

**Table:** `sql-interview-518218.practice_intuit.e25_tax_filings`

| Column | Type |
| --- | --- |
| filing_id | INT64 |
| user_id | STRING |
| filing_date | TIMESTAMP |
| product | STRING |

Example input:

| filing_id | user_id | filing_date | product |
| --- | --- | --- | --- |
| 1 | U1 | 2020-04-01 00:00:00 | TurboTax Online |
| 2 | U1 | 2021-04-01 00:00:00 | QuickBooks Desktop |
| 3 | U2 | 2020-04-01 00:00:00 | TurboTax Deluxe |
| 4 | U3 | 2021-04-01 00:00:00 | QuickBooks Online |
| 5 | U4 | 2021-04-01 00:00:00 | Other |

**Expected output:**

| turbotax_total | quickbooks_total |
| --- | --- |
| 2 | 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/intuit-sql-interview-questions)

---

<a id="e32"></a>

### E32 — PayPal · Final Account Balance

For each account, calculate its final balance from all deposits and withdrawals. The transaction history is complete and amounts are positive. Return account_id and final_balance.

**Table:** `sql-interview-518218.practice_paypal.e32_transactions`

| Column | Type |
| --- | --- |
| transaction_id | INT64 |
| account_id | INT64 |
| amount | NUMERIC |
| transaction_type | STRING |

Example input:

| transaction_id | account_id | amount | transaction_type |
| --- | --- | --- | --- |
| 1 | 10 | 100 | Deposit |
| 2 | 10 | 40 | Withdrawal |
| 3 | 10 | 15 | Withdrawal |
| 4 | 20 | 30 | Deposit |
| 5 | 20 | 50 | Withdrawal |
| 6 | 30 | 17 | Deposit |

**Expected output:**

| account_id | final_balance |
| --- | --- |
| 10 | 45 |
| 20 | -20 |
| 30 | 17 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/final-account-balance)

---

<a id="e39"></a>

### E39 — Visa · ApplePay Volume

Compute aggregate Apple Pay transaction volume per merchant, including merchants with no Apple Pay transactions (zero). Payment method case varies. Return merchant_id and total_transaction, highest volume first.

**Table:** `sql-interview-518218.practice_visa.e39_transactions`

| Column | Type |
| --- | --- |
| merchant_id | INT64 |
| transaction_amount | INT64 |
| payment_method | STRING |

Example input:

| merchant_id | transaction_amount | payment_method |
| --- | --- | --- |
| 1 | 100 | Apple Pay |
| 1 | 200 | apple pay |
| 1 | 900 | Chip |
| 2 | 400 | Samsung Pay |
| 3 | 150 | APPLE PAY |
| 3 | 30 | Chip |

**Expected output:**

| merchant_id | total_transaction |
| --- | --- |
| 1 | 300 |
| 3 | 150 |
| 2 | 0 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/visa-sql-interview-questions)

---

<a id="e33"></a>

### E33 — Playtika · ממוצע דירוג משחק לפי חודש

For every game and numeric month, calculate average rating. All reviews in the fixture are from the same year. Return month, game and avg_rating, rounded to two decimal places.

**Table:** `sql-interview-518218.practice_playtika.e33_game_reviews`

| Column | Type |
| --- | --- |
| review_id | INT64 |
| user_id | INT64 |
| game_id | INT64 |
| review_date | DATE |
| rating | INT64 |

Example input:

| review_id | user_id | game_id | review_date | rating |
| --- | --- | --- | --- | --- |
| 1 | 1 | 10 | 2022-06-01 | 5 |
| 2 | 2 | 10 | 2022-06-15 | 2 |
| 3 | 1 | 20 | 2022-06-01 | 3 |
| 4 | 3 | 10 | 2022-07-01 | 4 |
| 5 | 2 | 20 | 2022-07-01 | 5 |

**Expected output:**

| month | game | avg_rating |
| --- | --- | --- |
| 6 | 10 | 3.5 |
| 6 | 20 | 3 |
| 7 | 10 | 4 |
| 7 | 20 | 5 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/playtika-sql-interview-questions)

---

<a id="e27"></a>

### E27 — LinkedIn · Data Science Skills

Return IDs of candidates who have all three skills Python, Tableau and PostgreSQL. Candidates may have additional skills. Assume each candidate-skill pair is unique. Sort IDs ascending.

**Table:** `sql-interview-518218.practice_linkedin.e27_candidates`

| Column | Type |
| --- | --- |
| candidate_id | INT64 |
| skill | STRING |

Example input:

| candidate_id | skill |
| --- | --- |
| 1 | Python |
| 1 | Tableau |
| 1 | PostgreSQL |
| 1 | R |
| 2 | Python |
| 2 | Tableau |
| 2 | R |
| 3 | Python |
| 3 | Tableau |
| 3 | PostgreSQL |

**Expected output:**

| candidate_id |
| --- |
| 1 |
| 3 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/matching-skills)

---

<a id="e24"></a>

### E24 — Facebook · Average Post Hiatus (Part 1)

For users with at least two Facebook posts in 2021, report the elapsed calendar days between the earliest and latest 2021 posts. Return user_id and days_between.

**Table:** `sql-interview-518218.practice_facebook.e24_posts`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| post_id | INT64 |
| post_content | STRING |
| post_date | TIMESTAMP |

Example input:

| user_id | post_id | post_content | post_date |
| --- | --- | --- | --- |
| 10 | 1 | a | 2020-12-31 23:00:00 |
| 10 | 2 | b | 2021-01-01 23:00:00 |
| 10 | 3 | c | 2021-01-03 01:00:00 |
| 20 | 4 | d | 2021-12-31 00:00:00 |
| 20 | 5 | e | 2022-01-01 00:00:00 |
| 30 | 6 | f | 2021-02-01 01:00:00 |
| 30 | 7 | g | 2021-02-01 02:00:00 |

**Expected output:**

| user_id | days_between |
| --- | --- |
| 10 | 2 |
| 30 | 0 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-average-post-hiatus-1)

---

<a id="e20"></a>

### E20 — CVS Health · Pharmacy Analytics (Part 3)

Calculate aggregate sales for each manufacturer. Format the amount rounded to the nearest million as $N million. Order by original sales descending then manufacturer ascending for equal original sales.

**Table:** `sql-interview-518218.practice_cvs_health.e20_pharmacy_sales`

| Column | Type |
| --- | --- |
| product_id | INT64 |
| units_sold | INT64 |
| total_sales | NUMERIC |
| cogs | NUMERIC |
| manufacturer | STRING |
| drug | STRING |

Example input:

| product_id | units_sold | total_sales | cogs | manufacturer | drug |
| --- | --- | --- | --- | --- | --- |
| 1 | 100 | 3600000 | 3000000 | Aster | Alpha |
| 2 | 80 | 550000 | 900000 | Aster | Beta |
| 3 | 30 | 200000 | 300000 | Beryl | Gamma |
| 4 | 40 | 4100000 | 3510000 | Cedar | Delta |
| 5 | 60 | 1800000 | 1920000 | Beryl | Epsilon |
| 6 | 50 | 3950000 | 3850000 | Dahlia | Zeta |
| 7 | 20 | 200000 | 150000 | Cedar | Eta |
| 8 | 30 | 3950000 | 4000000 | Elm | Theta |

**Expected output:**

| manufacturer | sales_mil |
| --- | --- |
| Cedar | $4 million |
| Aster | $4 million |
| Dahlia | $4 million |
| Elm | $4 million |
| Beryl | $2 million |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/total-drugs-sales)

---

<a id="e29"></a>

### E29 — Microsoft · Teams Power Users

Find the two users who sent the most messages during August 2022. Return sender_id and message_count, highest first. No ties in that month.

**Table:** `sql-interview-518218.practice_microsoft.e29_messages`

| Column | Type |
| --- | --- |
| message_id | INT64 |
| sender_id | INT64 |
| receiver_id | INT64 |
| content | STRING |
| sent_date | TIMESTAMP |

Example input:

| message_id | sender_id | receiver_id | content | sent_date |
| --- | --- | --- | --- | --- |
| 1 | 10 | 20 | a | 2022-08-01 00:00:00 |
| 2 | 10 | 20 | b | 2022-08-15 00:00:00 |
| 3 | 10 | 30 | c | 2022-08-31 23:59:59 |
| 4 | 20 | 10 | d | 2022-08-01 00:00:00 |
| 5 | 20 | 10 | e | 2022-08-02 00:00:00 |
| 6 | 30 | 10 | f | 2022-08-01 00:00:00 |
| 7 | 30 | 10 | g | 2021-08-01 00:00:00 |
| 8 | 30 | 10 | h | 2022-09-01 00:00:00 |

**Expected output:**

| sender_id | message_count |
| --- | --- |
| 10 | 3 |
| 20 | 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/teams-power-users)

---

<a id="e21"></a>

### E21 — eBay · Highest Number of Products

Return the top three customers by number of products purchased (one transaction row per purchased item). Return user_id and product_num, descending by count and then by total spend to break ties.

**Table:** `sql-interview-518218.practice_ebay.e21_transactions`

| Column | Type |
| --- | --- |
| transaction_id | INT64 |
| product_id | INT64 |
| user_id | INT64 |
| spend | NUMERIC |

Example input:

| transaction_id | product_id | user_id | spend |
| --- | --- | --- | --- |
| 1 | 1 | 10 | 10 |
| 2 | 1 | 10 | 20 |
| 3 | 2 | 10 | 30 |
| 4 | 1 | 20 | 70 |
| 5 | 2 | 20 | 40 |
| 6 | 3 | 30 | 20 |
| 7 | 4 | 30 | 30 |
| 8 | 1 | 40 | 999 |

**Expected output:**

| user_id | product_num |
| --- | --- |
| 10 | 3 |
| 20 | 2 |
| 30 | 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/ebay-sql-interview-questions)

---

<a id="e18"></a>

### E18 — Booking.com · ממוצע דירוג מלון לפי חודש

Calculate the average review score per hotel for each calendar month. Report month (first day), hotel_id and avg_rating. The fixture spans more than one year.

**Table:** `sql-interview-518218.practice_booking_com.e18_hotel_reviews`

| Column | Type |
| --- | --- |
| hotel_id | INT64 |
| user_id | INT64 |
| submit_date | DATE |
| stars | INT64 |

Example input:

| hotel_id | user_id | submit_date | stars |
| --- | --- | --- | --- |
| 1 | 10 | 2022-01-05 | 5 |
| 1 | 11 | 2022-01-20 | 3 |
| 2 | 10 | 2022-01-05 | 2 |
| 1 | 12 | 2022-02-01 | 1 |
| 1 | 13 | 2023-01-01 | 4 |

**Expected output:**

| month | hotel_id | avg_rating |
| --- | --- | --- |
| 2022-01-01 | 1 | 4 |
| 2022-01-01 | 2 | 2 |
| 2022-02-01 | 1 | 1 |
| 2023-01-01 | 1 | 4 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/booking-sql-interview-questions)

---

<a id="e28"></a>

### E28 — LinkedIn · LinkedIn Power Creators (Part 1)

A power creator has more followers than their employer. Return profile IDs of power creators ascending. Each profile has one employer.

**Table:** `sql-interview-518218.practice_linkedin.e28_personal_profiles`

| Column | Type |
| --- | --- |
| profile_id | INT64 |
| name | STRING |
| followers | INT64 |
| employer_id | INT64 |

Example input:

| profile_id | name | followers | employer_id |
| --- | --- | --- | --- |
| 1 | Ada | 100 | 10 |
| 2 | Ben | 50 | 10 |
| 3 | Cia | 60 | 20 |
| 4 | Dan | 120 | 20 |
| 5 | Eli | 500 | 99 |

**Table:** `sql-interview-518218.practice_linkedin.e28_company_pages`

| Column | Type |
| --- | --- |
| company_id | INT64 |
| name | STRING |
| followers | INT64 |

Example input:

| company_id | name | followers |
| --- | --- | --- |
| 10 | A | 50 |
| 20 | B | 60 |
| 30 | C | 80 |

**Expected output:**

| profile_id |
| --- |
| 1 |
| 4 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/linkedin-sql-interview-questions)

---

<a id="e22"></a>

### E22 — FAANG · Well Paid Employees

Identify employees earning strictly more than their direct managers. Return employee_id and employee_name.

**Table:** `sql-interview-518218.practice_faang.e22_employee`

| Column | Type |
| --- | --- |
| employee_id | INT64 |
| name | STRING |
| salary | INT64 |
| department_id | INT64 |
| manager_id | INT64 |

Example input:

| employee_id | name | salary | department_id | manager_id |
| --- | --- | --- | --- | --- |
| 1 | Ada | 5000 | 1 | `NULL` |
| 2 | Ben | 6000 | 1 | 1 |
| 3 | Cia | 6000 | 1 | 1 |
| 4 | Dan | 5000 | 1 | 1 |
| 5 | Eli | 3000 | 2 | 2 |
| 6 | Fox | 4000 | 2 | 99 |

**Expected output:**

| employee_id | employee_name |
| --- | --- |
| 2 | Ben |
| 3 | Cia |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-well-paid-employees)

---

<a id="e38"></a>

### E38 — TikTok · משך סרטון ממוצע

Calculate mean video duration in seconds for each user with at least one video. Return user_id and avg_video_length.

**Table:** `sql-interview-518218.practice_tiktok.e38_users`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| user_name | STRING |

Example input:

| user_id | user_name |
| --- | --- |
| 1 | Ada |
| 2 | Ben |
| 3 | Cia |
| 4 | Dan |

**Table:** `sql-interview-518218.practice_tiktok.e38_videos`

| Column | Type |
| --- | --- |
| video_id | INT64 |
| user_id | INT64 |
| upload_date | DATE |
| video_length_seconds | INT64 |

Example input:

| video_id | user_id | upload_date | video_length_seconds |
| --- | --- | --- | --- |
| 1 | 1 | 2022-01-01 | 60 |
| 2 | 1 | 2022-01-02 | 30 |
| 3 | 2 | 2022-01-01 | 120 |
| 4 | 3 | 2022-01-01 | 30 |
| 5 | 3 | 2022-01-02 | 50 |

**Expected output:**

| user_id | avg_video_length |
| --- | --- |
| 1 | 45 |
| 2 | 120 |
| 3 | 40 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/tiktok-sql-interview-questions)

---

<a id="e17"></a>

### E17 — Apple · Trade In Payouts

Calculate the total trade-in payout per store using the listed payout value of each traded model. Return store_id and payout_total, ordered highest first.

**Table:** `sql-interview-518218.practice_apple.e17_trade_in_transactions`

| Column | Type |
| --- | --- |
| transaction_id | INT64 |
| model_id | INT64 |
| store_id | INT64 |
| transaction_date | DATE |

Example input:

| transaction_id | model_id | store_id | transaction_date |
| --- | --- | --- | --- |
| 1 | 10 | 1 | 2022-01-01 |
| 2 | 10 | 1 | 2022-01-02 |
| 3 | 20 | 1 | 2022-01-02 |
| 4 | 20 | 2 | 2022-01-03 |
| 5 | 30 | 2 | 2022-01-03 |

**Table:** `sql-interview-518218.practice_apple.e17_trade_in_models`

| Column | Type |
| --- | --- |
| model_id | INT64 |
| model_name | STRING |
| payout_amount | INT64 |

Example input:

| model_id | model_name | payout_amount |
| --- | --- | --- |
| 10 | Model A | 200 |
| 20 | Model B | 300 |
| 30 | Model C | 100 |
| 40 | Model D | 400 |

**Expected output:**

| store_id | payout_total |
| --- | --- |
| 1 | 700 |
| 2 | 400 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/apple-sql-interview-questions)

---

<a id="e30"></a>

### E30 — NVIDIA · Product Line Revenue

Summarize sales revenue by product line from 2021 transactions. The tables contain only 2021 transactions. Return product_line and total_revenue in descending revenue order.

**Table:** `sql-interview-518218.practice_nvidia.e30_products`

| Column | Type |
| --- | --- |
| product_id | INT64 |
| product_name | STRING |
| product_line | STRING |

Example input:

| product_id | product_name | product_line |
| --- | --- | --- |
| 1 | A | GPU |
| 2 | B | GPU |
| 3 | C | DPU |
| 4 | D | CPU |

**Table:** `sql-interview-518218.practice_nvidia.e30_transactions`

| Column | Type |
| --- | --- |
| transaction_id | INT64 |
| product_id | INT64 |
| amount | INT64 |

Example input:

| transaction_id | product_id | amount |
| --- | --- | --- |
| 1 | 1 | 100 |
| 2 | 1 | 300 |
| 3 | 2 | 200 |
| 4 | 3 | 150 |

**Expected output:**

| product_line | total_revenue |
| --- | --- |
| GPU | 600 |
| DPU | 150 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/nvidia-sql-interview-questions)

---

<a id="e40"></a>

### E40 — Wix · ממוצע דירוג מוצר לפי חודש

Calculate average rating per product per calendar month. Return month (first day), product_id and average_rating. Sort first by month ascending and then by average rating descending. There are no equal averages within each month.

**Table:** `sql-interview-518218.practice_wix.e40_reviews`

| Column | Type |
| --- | --- |
| review_id | INT64 |
| user_id | INT64 |
| review_date | DATE |
| product_id | INT64 |
| rating | INT64 |

Example input:

| review_id | user_id | review_date | product_id | rating |
| --- | --- | --- | --- | --- |
| 1 | 1 | 2022-01-05 | 100 | 5 |
| 2 | 2 | 2022-01-06 | 100 | 3 |
| 3 | 1 | 2022-01-07 | 200 | 5 |
| 4 | 1 | 2022-02-01 | 100 | 1 |
| 5 | 2 | 2022-02-02 | 200 | 2 |
| 6 | 1 | 2023-01-01 | 100 | 4 |

**Expected output:**

| month | product_id | average_rating |
| --- | --- | --- |
| 2022-01-01 | 200 | 5 |
| 2022-01-01 | 100 | 4 |
| 2022-02-01 | 200 | 2 |
| 2022-02-01 | 100 | 1 |
| 2023-01-01 | 100 | 4 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/wix-sql-interview-questions)

---

<a id="e35"></a>

### E35 — Robinhood · Cities With Completed Trades

Find the top three cities by number of completed trade orders. Return city and total_orders ordered highest first. Assume no ties in counts.

**Table:** `sql-interview-518218.practice_robinhood.e35_users`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| city | STRING |
| email | STRING |
| signup_date | TIMESTAMP |

Example input:

| user_id | city | email | signup_date |
| --- | --- | --- | --- |
| 1 | A | a@example.test | 2022-01-01 00:00:00 |
| 2 | A | b@example.test | 2022-01-01 00:00:00 |
| 3 | B | c@example.test | 2022-01-01 00:00:00 |
| 4 | C | d@example.test | 2022-01-01 00:00:00 |
| 5 | D | e@example.test | 2022-01-01 00:00:00 |

**Table:** `sql-interview-518218.practice_robinhood.e35_trades`

| Column | Type |
| --- | --- |
| order_id | INT64 |
| user_id | INT64 |
| quantity | INT64 |
| status | STRING |
| date | TIMESTAMP |
| price | NUMERIC |

Example input:

| order_id | user_id | quantity | status | date | price |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 2 | Completed | 2022-02-01 00:00:00 | 10 |
| 2 | 1 | 1 | Completed | 2022-02-02 00:00:00 | 10 |
| 3 | 2 | 3 | Completed | 2022-02-01 00:00:00 | 20 |
| 4 | 3 | 9 | Completed | 2022-02-01 00:00:00 | 20 |
| 5 | 3 | 2 | Completed | 2022-02-02 00:00:00 | 20 |
| 6 | 4 | 2 | Completed | 2022-02-02 00:00:00 | 20 |
| 7 | 5 | 2 | Cancelled | 2022-02-02 00:00:00 | 20 |

**Expected output:**

| city | total_orders |
| --- | --- |
| A | 3 |
| B | 2 |
| C | 1 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/completed-trades)

---

<a id="e23"></a>

### E23 — Facebook · Page With No Likes

Find all page IDs having no likes. Return page_id in ascending order.

**Table:** `sql-interview-518218.practice_facebook.e23_pages`

| Column | Type |
| --- | --- |
| page_id | INT64 |
| page_name | STRING |

Example input:

| page_id | page_name |
| --- | --- |
| 10 | A |
| 20 | B |
| 30 | C |
| 40 | D |

**Table:** `sql-interview-518218.practice_facebook.e23_page_likes`

| Column | Type |
| --- | --- |
| user_id | INT64 |
| page_id | INT64 |
| liked_date | DATE |

Example input:

| user_id | page_id | liked_date |
| --- | --- | --- |
| 1 | 10 | 2022-01-01 |
| 2 | 10 | 2022-01-02 |
| 2 | 30 | 2022-01-03 |
| 3 | 99 | 2022-01-04 |

**Expected output:**

| page_id |
| --- |
| 20 |
| 40 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-page-with-no-likes)

---

<a id="e36"></a>

### E36 — Shopify · Inactive 2024 Signups

List customers who signed up during 2024 and have never made any purchase, regardless of purchase date. Return customer_id, customer_name and signup_date, ordered by signup_date then customer_id. Independent fixture for the SQLQuokka exercise; the catalog labels it Shopify and the exercise text labels it Amazon.

**Table:** `sql-interview-518218.practice_shopify.e36_customers`

| Column | Type |
| --- | --- |
| customer_id | INT64 |
| customer_name | STRING |
| signup_date | DATE |
| country | STRING |

Example input:

| customer_id | customer_name | signup_date | country |
| --- | --- | --- | --- |
| 1 | Ada | 2024-01-01 | IL |
| 2 | Ben | 2024-02-01 | US |
| 3 | Cia | 2023-12-31 | IL |
| 4 | Dan | 2024-12-31 | GB |
| 5 | Eli | 2025-01-01 | US |
| 6 | Fox | 2024-03-01 | IL |

**Table:** `sql-interview-518218.practice_shopify.e36_purchases`

| Column | Type |
| --- | --- |
| purchase_id | INT64 |
| customer_id | INT64 |
| purchase_date | DATE |
| amount | NUMERIC |

Example input:

| purchase_id | customer_id | purchase_date | amount |
| --- | --- | --- | --- |
| 1 | 2 | 2025-01-01 | 10 |
| 2 | 2 | 2024-02-01 | 30 |
| 3 | 6 | 2024-04-01 | 20 |
| 4 | 3 | 2024-01-01 | 50 |

**Expected output:**

| customer_id | customer_name | signup_date |
| --- | --- | --- |
| 1 | Ada | 2024-01-01 |
| 4 | Dan | 2024-12-31 |

[מקור ציבורי (עשוי לכלול פתרון)](https://sqlquokka.in/playground/inactive-2024-signups)

---

## Easy 3

<a id="e42"></a>

### E42 — FAANG · Second Highest Salary

Return the second highest distinct employee salary once, even if several employees share it. The fixture has at least two distinct salaries.

**Table:** `sql-interview-518218.practice_faang.e42_employee`

| Column | Type |
| --- | --- |
| employee_id | INT64 |
| name | STRING |
| salary | INT64 |
| department_id | INT64 |
| manager_id | INT64 |

Example input:

| employee_id | name | salary | department_id | manager_id |
| --- | --- | --- | --- | --- |
| 1 | Ada | 7000 | 1 | `NULL` |
| 2 | Ben | 7000 | 1 | 1 |
| 3 | Cia | 5500 | 1 | 1 |
| 4 | Dan | 5500 | 2 | 1 |
| 5 | Eli | 4000 | 2 | 1 |

**Expected output:**

| second_highest_salary |
| --- |
| 5500 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-second-highest-salary)

---

<a id="e47"></a>

### E47 — Snowflake · Webinar Popularity

What proportion of marketing touch events in April 2022 were webinars? Express it as a percentage rounded to the nearest integer. Return webinar_pct.

**Table:** `sql-interview-518218.practice_snowflake.e47_marketing_touches`

| Column | Type |
| --- | --- |
| event_id | INT64 |
| contact_id | INT64 |
| event_type | STRING |
| event_date | DATE |

Example input:

| event_id | contact_id | event_type | event_date |
| --- | --- | --- | --- |
| 1 | 1 | webinar | 2022-04-01 |
| 2 | 1 | email | 2022-04-02 |
| 3 | 2 | trial_request | 2022-04-30 |
| 4 | 1 | webinar | 2022-03-31 |
| 5 | 3 | webinar | 2022-05-01 |
| 6 | 2 | webinar | 2021-04-01 |

**Expected output:**

| webinar_pct |
| --- |
| 33 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/snowflake-sql-interview-questions)

---

<a id="e51"></a>

### E51 — Yelp · Top Rated Businesses

Determine the number and percentage of businesses with a rating of four or five stars. Each business has exactly one row representing its average rating. Return business_count and top_rated_pct to the nearest integer percentage.

**Table:** `sql-interview-518218.practice_yelp.e51_reviews`

| Column | Type |
| --- | --- |
| business_id | INT64 |
| review_id | INT64 |
| review_stars | INT64 |
| review_date | TIMESTAMP |

Example input:

| business_id | review_id | review_stars | review_date |
| --- | --- | --- | --- |
| 1 | 10 | 5 | 2022-01-01 00:00:00 |
| 2 | 11 | 4 | 2022-01-01 00:00:00 |
| 3 | 12 | 3 | 2022-01-01 00:00:00 |
| 4 | 13 | 2 | 2022-01-01 00:00:00 |
| 5 | 14 | 1 | 2022-01-01 00:00:00 |

**Expected output:**

| business_count | top_rated_pct |
| --- | --- |
| 2 | 40 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/yelp-sql-interview-questions)

---

<a id="e44"></a>

### E44 — Google · Ad Campaign ROAS

Calculate return on ad spend for each advertiser, defined as total ad revenue divided by total ad spend. Return advertiser_id and roas rounded to two decimals. For a zero total spend return NULL. This is a public alternative adaptation; the exact Premium output format and zero-spend policy are unavailable.

**Table:** `sql-interview-518218.practice_google.e44_ad_campaigns`

| Column | Type |
| --- | --- |
| campaign_id | INT64 |
| advertiser_id | INT64 |
| ad_spend | NUMERIC |
| ad_revenue | NUMERIC |

Example input:

| campaign_id | advertiser_id | ad_spend | ad_revenue |
| --- | --- | --- | --- |
| 1 | 10 | 100 | 200 |
| 2 | 10 | 300 | 900 |
| 3 | 20 | 50 | 0 |
| 4 | 20 | 50 | 70 |
| 5 | 30 | 0 | 300 |

**Expected output:**

| advertiser_id | roas |
| --- | --- |
| 10 | 2.75 |
| 20 | 0.7 |
| 30 | `NULL` |

[מקור ציבורי (עשוי לכלול פתרון)](https://i-sammy.medium.com/ad-campaign-roas-sql-questions-asked-by-google-31b8ceb1c57f)

---

<a id="e43"></a>

### E43 — Facebook · App Click-through Rate (CTR)

For each app with impressions in 2022, calculate click-through rate as clicks divided by impressions, expressed as a percentage rounded to two decimals. Return app_id and ctr. All included apps have at least one impression.

**Table:** `sql-interview-518218.practice_facebook.e43_events`

| Column | Type |
| --- | --- |
| app_id | INT64 |
| event_type | STRING |
| timestamp | TIMESTAMP |

Example input:

| app_id | event_type | timestamp |
| --- | --- | --- |
| 1 | impression | 2022-01-01 00:00:00 |
| 1 | impression | 2022-01-02 00:00:00 |
| 1 | click | 2022-01-02 00:00:00 |
| 1 | other | 2022-01-03 00:00:00 |
| 1 | click | 2021-01-01 00:00:00 |
| 2 | impression | 2022-01-01 00:00:00 |
| 2 | other | 2022-01-02 00:00:00 |
| 3 | impression | 2022-12-31 23:59:59 |
| 3 | click | 2022-12-31 23:59:59 |

**Expected output:**

| app_id | ctr |
| --- | --- |
| 1 | 50 |
| 2 | 0 |
| 3 | 100 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/click-through-rate)

---

<a id="e41"></a>

### E41 — Alibaba · Compressed Mean

Calculate the mean number of items per order from an aggregated frequency table. Return mean rounded to one decimal place.

**Table:** `sql-interview-518218.practice_alibaba.e41_items_per_order`

| Column | Type |
| --- | --- |
| item_count | INT64 |
| order_occurrences | INT64 |

Example input:

| item_count | order_occurrences |
| --- | --- |
| 1 | 2 |
| 2 | 4 |
| 3 | 3 |
| 5 | 1 |
| 8 | 0 |

**Expected output:**

| mean |
| --- |
| 2.4 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/alibaba-compressed-mean)

---

<a id="e50"></a>

### E50 — UnitedHealth · Patient Support Analysis (Part 1)

Count policy holders who made at least three support calls. Each call has a unique case_id. Return policy_holder_count.

**Table:** `sql-interview-518218.practice_unitedhealth.e50_callers`

| Column | Type |
| --- | --- |
| policy_holder_id | INT64 |
| case_id | STRING |
| call_category | STRING |
| call_date | TIMESTAMP |
| call_duration_secs | INT64 |

Example input:

| policy_holder_id | case_id | call_category | call_date | call_duration_secs |
| --- | --- | --- | --- | --- |
| 1 | a | benefits | 2022-01-01 00:00:00 | 60 |
| 1 | b | benefits | 2022-01-02 00:00:00 | 20 |
| 1 | c | claims | 2022-01-03 00:00:00 | 30 |
| 2 | d | benefits | 2022-01-01 00:00:00 | 50 |
| 2 | e | claims | 2022-01-02 00:00:00 | 70 |
| 3 | f | benefits | 2022-01-01 00:00:00 | 20 |
| 3 | g | claims | 2022-01-02 00:00:00 | 30 |
| 3 | h | claims | 2022-01-03 00:00:00 | 40 |
| 3 | i | benefits | 2022-01-04 00:00:00 | 50 |

**Expected output:**

| policy_holder_count |
| --- |
| 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/frequent-callers)

---

<a id="e49"></a>

### E49 — Twitter · Histogram of Tweets

Build a histogram of number of tweets posted per user during 2022. Include users who posted at least one tweet in 2022. Output tweet_bucket and users_num.

**Table:** `sql-interview-518218.practice_twitter.e49_tweets`

| Column | Type |
| --- | --- |
| tweet_id | INT64 |
| user_id | INT64 |
| msg | STRING |
| tweet_date | TIMESTAMP |

Example input:

| tweet_id | user_id | msg | tweet_date |
| --- | --- | --- | --- |
| 1 | 10 | a | 2022-01-01 00:00:00 |
| 2 | 10 | b | 2022-01-02 00:00:00 |
| 3 | 20 | c | 2022-01-03 00:00:00 |
| 4 | 30 | d | 2022-01-01 00:00:00 |
| 5 | 30 | e | 2022-12-31 23:59:59 |
| 6 | 40 | f | 2021-01-01 00:00:00 |
| 7 | 20 | g | 2023-01-01 00:00:00 |
| 8 | 50 | h | 2022-05-01 00:00:00 |

**Expected output:**

| tweet_bucket | users_num |
| --- | --- |
| 1 | 2 |
| 2 | 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/sql-histogram-tweets)

---

<a id="e45"></a>

### E45 — LinkedIn · Duplicate Job Listings

Count companies that have listed the same job more than once. A duplicate has the same company_id, title and description. Report companies_with_duplicates; a company with multiple duplicate groups counts once.

**Table:** `sql-interview-518218.practice_linkedin.e45_job_listings`

| Column | Type |
| --- | --- |
| job_id | INT64 |
| company_id | INT64 |
| title | STRING |
| description | STRING |

Example input:

| job_id | company_id | title | description |
| --- | --- | --- | --- |
| 1 | 10 | Analyst | A |
| 2 | 10 | Analyst | A |
| 3 | 10 | Engineer | B |
| 4 | 10 | Engineer | B |
| 5 | 20 | Analyst | A |
| 6 | 20 | Analyst | C |
| 7 | 30 | Analyst | A |
| 8 | 30 | Analyst | A |
| 9 | 40 | Manager | D |

**Expected output:**

| companies_with_duplicates |
| --- |
| 2 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/duplicate-job-listings)

---

<a id="e46"></a>

### E46 — Oracle · Who Made Quota?

For each salesperson in the quota table, determine if total deal size meets or exceeds the annual quota. Include salespeople without deals, who have zero sales. Return employee_id and made_quota (yes/no), sorted by ID. The inclusion of employees without deals is an explicit exercise clarification.

**Table:** `sql-interview-518218.practice_oracle.e46_deals`

| Column | Type |
| --- | --- |
| employee_id | INT64 |
| deal_size | INT64 |

Example input:

| employee_id | deal_size |
| --- | --- |
| 1 | 100 |
| 1 | 100 |
| 2 | 40 |
| 2 | 50 |
| 3 | 300 |
| 5 | 200 |

**Table:** `sql-interview-518218.practice_oracle.e46_sales_quotas`

| Column | Type |
| --- | --- |
| employee_id | INT64 |
| quota | INT64 |

Example input:

| employee_id | quota |
| --- | --- |
| 1 | 200 |
| 2 | 100 |
| 3 | 250 |
| 4 | 100 |

**Expected output:**

| employee_id | made_quota |
| --- | --- |
| 1 | yes |
| 2 | no |
| 3 | yes |
| 4 | no |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/blog/oracle-sql-interview-questions)

---

<a id="e48"></a>

### E48 — TikTok · Second Day Confirmation

Find users who did not confirm their signup on the signup date but did confirm on the following calendar date. Return unique user_id values. Assume one signup per user and UTC timestamps.

**Table:** `sql-interview-518218.practice_tiktok.e48_emails`

| Column | Type |
| --- | --- |
| email_id | INT64 |
| user_id | INT64 |
| signup_date | TIMESTAMP |

Example input:

| email_id | user_id | signup_date |
| --- | --- | --- |
| 1 | 10 | 2022-01-01 23:55:00 |
| 2 | 20 | 2022-01-01 00:00:00 |
| 3 | 30 | 2022-01-01 00:00:00 |
| 4 | 40 | 2022-01-01 10:00:00 |
| 5 | 50 | 2022-01-01 00:00:00 |

**Table:** `sql-interview-518218.practice_tiktok.e48_texts`

| Column | Type |
| --- | --- |
| text_id | INT64 |
| email_id | INT64 |
| signup_action | STRING |
| action_date | TIMESTAMP |

Example input:

| text_id | email_id | signup_action | action_date |
| --- | --- | --- | --- |
| 1 | 1 | Not Confirmed | 2022-01-01 23:56:00 |
| 2 | 1 | Confirmed | 2022-01-02 00:05:00 |
| 3 | 1 | Confirmed | 2022-01-02 01:05:00 |
| 4 | 2 | Confirmed | 2022-01-01 12:00:00 |
| 5 | 2 | Confirmed | 2022-01-02 12:00:00 |
| 6 | 3 | Confirmed | 2022-01-03 12:00:00 |
| 7 | 4 | Not Confirmed | 2022-01-02 10:00:00 |

**Expected output:**

| user_id |
| --- |
| 10 |

[מקור ציבורי (עשוי לכלול פתרון)](https://datalemur.com/questions/second-day-confirmation)

---
