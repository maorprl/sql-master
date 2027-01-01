-- SPOILERS: reference solutions and expected-output checks.
-- Run only after SETUP.sql, in the same processing location.
-- Comparison is unordered.

-- E01 | Booking.com
ASSERT (
WITH actual AS (
WITH customers AS (SELECT * FROM `sql-interview-518218.practice_booking_com.e01_customers`)
SELECT * FROM customers WHERE LOWER(user_agent) LIKE '%iphone%'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `customer_id`, "Ada" AS `user_name`, "ada@example.test" AS `user_email`, "Mozilla iPhone" AS `user_agent`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `customer_id`, "Cia" AS `user_name`, "cia@example.test" AS `user_email`, "IPHONE Safari" AS `user_agent`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E01: expected output';

-- E02 | CVS Health
ASSERT (
WITH actual AS (
WITH pharmacy_sales AS (SELECT * FROM `sql-interview-518218.practice_cvs_health.e02_pharmacy_sales`)
SELECT drug,total_sales-cogs AS total_profit FROM pharmacy_sales ORDER BY total_profit DESC LIMIT 3
), expected AS (
SELECT "Alpha" AS `drug`, CAST(600000 AS NUMERIC) AS `total_profit`
UNION ALL
SELECT "Delta" AS `drug`, CAST(590000 AS NUMERIC) AS `total_profit`
UNION ALL
SELECT "Zeta" AS `drug`, CAST(100000 AS NUMERIC) AS `total_profit`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E02: expected output';

-- E03 | Google
ASSERT (
WITH actual AS (
WITH ads AS (SELECT * FROM `sql-interview-518218.practice_google.e03_ads`)
SELECT * FROM ads WHERE status='active' AND impressions>500000 AND EXTRACT(YEAR FROM last_updated)=2024
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `ad_id`, "Search" AS `name`, "active" AS `status`, CAST(600000 AS NUMERIC) AS `impressions`, TIMESTAMP '2024-01-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(5 AS NUMERIC) AS `ad_id`, "App" AS `name`, "active" AS `status`, CAST(700000 AS NUMERIC) AS `impressions`, TIMESTAMP '2024-12-31 23:59:59' AS `last_updated`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E03: expected output';

-- E04 | LinkedIn
ASSERT (
WITH actual AS (
WITH user_profiles AS (SELECT * FROM `sql-interview-518218.practice_linkedin.e04_user_profiles`)
SELECT * FROM user_profiles WHERE REGEXP_CONTAINS(LOWER(skills), r'(^|,)\s*python\s*(,|$)')
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `user_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "SQL, Python" AS `skills`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `user_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "PYTHON" AS `skills`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E04: expected output';

-- E05 | Microsoft
ASSERT (
WITH actual AS (
WITH sales AS (SELECT * FROM `sql-interview-518218.practice_microsoft.e05_sales`)
SELECT * FROM sales WHERE product_type='Software' AND sales_year>2015 AND sales_region<>'Europe'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2016 AS NUMERIC) AS `sales_year`, "Asia" AS `sales_region`, CAST(10 AS NUMERIC) AS `units_sold`
UNION ALL
SELECT CAST(5 AS NUMERIC) AS `sales_id`, "C4" AS `customer_id`, "P3" AS `product_id`, "Software" AS `product_type`, CAST(2025 AS NUMERIC) AS `sales_year`, "North America" AS `sales_region`, CAST(12 AS NUMERIC) AS `units_sold`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E05: expected output';

-- E06 | Microsoft
ASSERT (
WITH actual AS (
WITH employees AS (SELECT * FROM `sql-interview-518218.practice_microsoft.e06_employees`)
SELECT * FROM employees WHERE REGEXP_CONTAINS(LOWER(job_description), r'\bai\b')
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `emp_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "AI Engineer" AS `job_description`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `emp_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Analyst - ai" AS `job_description`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E06: expected output';

-- E07 | monday.com
ASSERT (
WITH actual AS (
WITH customers AS (SELECT * FROM `sql-interview-518218.practice_monday_com.e07_customers`)
SELECT * FROM customers WHERE LOWER(company_name) LIKE '%tech%'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "TechWorks" AS `company_name`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Biotech" AS `company_name`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E07: expected output';

-- E08 | Payoneer
ASSERT (
WITH actual AS (
WITH customers AS (SELECT * FROM `sql-interview-518218.practice_payoneer.e08_customers`)
SELECT customer_ID,First_name,Last_name,Email FROM customers WHERE LOWER(Email) LIKE '%@gmail.com'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `customer_ID`, "Ada" AS `First_name`, "Ray" AS `Last_name`, "a@gmail.com" AS `Email`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `customer_ID`, "Cia" AS `First_name`, "Kay" AS `Last_name`, "c@GMAIL.COM" AS `Email`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E08: expected output';

-- E09 | Taboola
ASSERT (
WITH actual AS (
WITH clients AS (SELECT * FROM `sql-interview-518218.practice_taboola.e09_clients`)
SELECT * FROM clients WHERE city='New York' AND name LIKE 'A%'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `client_id`, "Ada Ray" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(4 AS NUMERIC) AS `client_id`, "Amir Li" AS `name`, "New York" AS `city`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E09: expected output';

-- E10 | Tesla
ASSERT (
WITH actual AS (
WITH parts_assembly AS (SELECT * FROM `sql-interview-518218.practice_tesla.e10_parts_assembly`)
SELECT part,assembly_step FROM parts_assembly WHERE finish_date IS NULL
), expected AS (
SELECT "wheel" AS `part`, CAST(2 AS NUMERIC) AS `assembly_step`
UNION ALL
SELECT "seat" AS `part`, CAST(1 AS NUMERIC) AS `assembly_step`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E10: expected output';

-- E11 | Uber
ASSERT (
WITH actual AS (
WITH users AS (SELECT * FROM `sql-interview-518218.practice_uber.e11_users`)
SELECT * FROM users WHERE LOWER(email) LIKE '%@gmail.com'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `user_id`, "Ada Ray" AS `full_name`, DATE '2024-01-01' AS `registration_date`, "ada@gmail.com" AS `email`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `user_id`, "Cia Kay" AS `full_name`, DATE '2024-02-02' AS `registration_date`, "cia@gmail.com" AS `email`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E11: expected output';

-- E12 | Wix
ASSERT (
WITH actual AS (
WITH customers AS (SELECT * FROM `sql-interview-518218.practice_wix.e12_customers`)
SELECT * FROM customers WHERE LOWER(email) LIKE '%@gmail.com'
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@gmail.com" AS `email`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@GMAIL.COM" AS `email`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E12: expected output';

-- E13 | Accenture
ASSERT (
WITH actual AS (
WITH projects AS (SELECT * FROM `sql-interview-518218.practice_accenture.e13_projects`)
SELECT AVG(DATE_DIFF(end_date,start_date,DAY)) AS avg_duration_days FROM projects
), expected AS (
SELECT CAST(12.5 AS NUMERIC) AS `avg_duration_days`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E13: expected output';

-- E14 | Accenture
ASSERT (
WITH actual AS (
WITH projects AS (SELECT * FROM `sql-interview-518218.practice_accenture.e14_projects`)
SELECT year,AVG(cost) AS avg_cost FROM projects GROUP BY year
), expected AS (
SELECT CAST(2021 AS NUMERIC) AS `year`, CAST(200 AS NUMERIC) AS `avg_cost`
UNION ALL
SELECT CAST(2022 AS NUMERIC) AS `year`, CAST(300 AS NUMERIC) AS `avg_cost`
UNION ALL
SELECT CAST(2023 AS NUMERIC) AS `year`, CAST(70 AS NUMERIC) AS `avg_cost`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E14: expected output';

-- E15 | Amazon
ASSERT (
WITH actual AS (
WITH reviews AS (SELECT * FROM `sql-interview-518218.practice_amazon.e15_reviews`)
SELECT EXTRACT(MONTH FROM submit_date) AS mth,product_id AS product,ROUND(AVG(stars),2) AS avg_stars FROM reviews GROUP BY mth,product ORDER BY mth,product
), expected AS (
SELECT CAST(6 AS NUMERIC) AS `mth`, CAST(100 AS NUMERIC) AS `product`, CAST(4 AS NUMERIC) AS `avg_stars`
UNION ALL
SELECT CAST(6 AS NUMERIC) AS `mth`, CAST(200 AS NUMERIC) AS `product`, CAST(2 AS NUMERIC) AS `avg_stars`
UNION ALL
SELECT CAST(7 AS NUMERIC) AS `mth`, CAST(100 AS NUMERIC) AS `product`, CAST(2.5 AS NUMERIC) AS `avg_stars`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E15: expected output';

-- E16 | Amazon
ASSERT (
WITH actual AS (
WITH transactions AS (SELECT * FROM `sql-interview-518218.practice_amazon.e16_transactions`)
SELECT customer_id,MAX(purchase_amount) AS purchase_amount FROM transactions GROUP BY customer_id ORDER BY purchase_amount DESC
), expected AS (
SELECT CAST(20 AS NUMERIC) AS `customer_id`, CAST(120 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(10 AS NUMERIC) AS `customer_id`, CAST(100 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(30 AS NUMERIC) AS `customer_id`, CAST(80 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(40 AS NUMERIC) AS `customer_id`, CAST(30 AS NUMERIC) AS `purchase_amount`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E16: expected output';

-- E17 | Apple
ASSERT (
WITH actual AS (
WITH trade_in_transactions AS (SELECT * FROM `sql-interview-518218.practice_apple.e17_trade_in_transactions`),
trade_in_models AS (SELECT * FROM `sql-interview-518218.practice_apple.e17_trade_in_models`)
SELECT t.store_id,SUM(m.payout_amount) AS payout_total FROM trade_in_transactions t JOIN trade_in_models m USING(model_id) GROUP BY t.store_id ORDER BY payout_total DESC
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `store_id`, CAST(700 AS NUMERIC) AS `payout_total`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `store_id`, CAST(400 AS NUMERIC) AS `payout_total`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E17: expected output';

-- E18 | Booking.com
ASSERT (
WITH actual AS (
WITH hotel_reviews AS (SELECT * FROM `sql-interview-518218.practice_booking_com.e18_hotel_reviews`)
SELECT DATE_TRUNC(submit_date,MONTH) AS month,hotel_id,AVG(stars) AS avg_rating FROM hotel_reviews GROUP BY month,hotel_id ORDER BY month,hotel_id
), expected AS (
SELECT DATE '2022-01-01' AS `month`, CAST(1 AS NUMERIC) AS `hotel_id`, CAST(4 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT DATE '2022-01-01' AS `month`, CAST(2 AS NUMERIC) AS `hotel_id`, CAST(2 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT DATE '2022-02-01' AS `month`, CAST(1 AS NUMERIC) AS `hotel_id`, CAST(1 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT DATE '2023-01-01' AS `month`, CAST(1 AS NUMERIC) AS `hotel_id`, CAST(4 AS NUMERIC) AS `avg_rating`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E18: expected output';

-- E19 | CVS Health
ASSERT (
WITH actual AS (
WITH pharmacy_sales AS (SELECT * FROM `sql-interview-518218.practice_cvs_health.e19_pharmacy_sales`)
SELECT manufacturer,COUNT(drug) AS drug_count,SUM(cogs-total_sales) AS total_loss FROM pharmacy_sales WHERE total_sales<cogs GROUP BY manufacturer ORDER BY total_loss DESC
), expected AS (
SELECT "Aster" AS `manufacturer`, CAST(1 AS NUMERIC) AS `drug_count`, CAST(350000 AS NUMERIC) AS `total_loss`
UNION ALL
SELECT "Beryl" AS `manufacturer`, CAST(2 AS NUMERIC) AS `drug_count`, CAST(220000 AS NUMERIC) AS `total_loss`
UNION ALL
SELECT "Elm" AS `manufacturer`, CAST(1 AS NUMERIC) AS `drug_count`, CAST(50000 AS NUMERIC) AS `total_loss`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E19: expected output';

-- E20 | CVS Health
ASSERT (
WITH actual AS (
WITH pharmacy_sales AS (SELECT * FROM `sql-interview-518218.practice_cvs_health.e20_pharmacy_sales`)
SELECT manufacturer,CONCAT('$',CAST(CAST(ROUND(SUM(total_sales)/1000000) AS INT64) AS STRING),' million') AS sales_mil FROM pharmacy_sales GROUP BY manufacturer ORDER BY SUM(total_sales) DESC,manufacturer
), expected AS (
SELECT "Cedar" AS `manufacturer`, "$4 million" AS `sales_mil`
UNION ALL
SELECT "Aster" AS `manufacturer`, "$4 million" AS `sales_mil`
UNION ALL
SELECT "Dahlia" AS `manufacturer`, "$4 million" AS `sales_mil`
UNION ALL
SELECT "Elm" AS `manufacturer`, "$4 million" AS `sales_mil`
UNION ALL
SELECT "Beryl" AS `manufacturer`, "$2 million" AS `sales_mil`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E20: expected output';

-- E21 | eBay
ASSERT (
WITH actual AS (
WITH transactions AS (SELECT * FROM `sql-interview-518218.practice_ebay.e21_transactions`)
SELECT user_id,COUNT(*) AS product_num FROM transactions GROUP BY user_id ORDER BY product_num DESC,SUM(spend) DESC LIMIT 3
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `user_id`, CAST(3 AS NUMERIC) AS `product_num`
UNION ALL
SELECT CAST(20 AS NUMERIC) AS `user_id`, CAST(2 AS NUMERIC) AS `product_num`
UNION ALL
SELECT CAST(30 AS NUMERIC) AS `user_id`, CAST(2 AS NUMERIC) AS `product_num`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E21: expected output';

-- E22 | FAANG
ASSERT (
WITH actual AS (
WITH employee AS (SELECT * FROM `sql-interview-518218.practice_faang.e22_employee`)
SELECT e.employee_id,e.name AS employee_name FROM employee e JOIN employee m ON e.manager_id=m.employee_id WHERE e.salary>m.salary
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `employee_id`, "Ben" AS `employee_name`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `employee_id`, "Cia" AS `employee_name`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E22: expected output';

-- E23 | Facebook
ASSERT (
WITH actual AS (
WITH pages AS (SELECT * FROM `sql-interview-518218.practice_facebook.e23_pages`),
page_likes AS (SELECT * FROM `sql-interview-518218.practice_facebook.e23_page_likes`)
SELECT p.page_id FROM pages p WHERE NOT EXISTS(SELECT 1 FROM page_likes l WHERE l.page_id=p.page_id) ORDER BY p.page_id
), expected AS (
SELECT CAST(20 AS NUMERIC) AS `page_id`
UNION ALL
SELECT CAST(40 AS NUMERIC) AS `page_id`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E23: expected output';

-- E24 | Facebook
ASSERT (
WITH actual AS (
WITH posts AS (SELECT * FROM `sql-interview-518218.practice_facebook.e24_posts`)
SELECT user_id,DATE_DIFF(DATE(MAX(post_date)),DATE(MIN(post_date)),DAY) AS days_between FROM posts WHERE EXTRACT(YEAR FROM post_date)=2021 GROUP BY user_id HAVING COUNT(*)>=2
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `user_id`, CAST(2 AS NUMERIC) AS `days_between`
UNION ALL
SELECT CAST(30 AS NUMERIC) AS `user_id`, CAST(0 AS NUMERIC) AS `days_between`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E24: expected output';

-- E25 | Intuit
ASSERT (
WITH actual AS (
WITH tax_filings AS (SELECT * FROM `sql-interview-518218.practice_intuit.e25_tax_filings`)
SELECT SUM(CASE WHEN product LIKE 'TurboTax%' THEN 1 ELSE 0 END) AS turbotax_total,SUM(CASE WHEN product LIKE 'QuickBooks%' THEN 1 ELSE 0 END) AS quickbooks_total FROM tax_filings
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `turbotax_total`, CAST(2 AS NUMERIC) AS `quickbooks_total`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E25: expected output';

-- E26 | JPMorgan
ASSERT (
WITH actual AS (
WITH monthly_cards_issued AS (SELECT * FROM `sql-interview-518218.practice_jpmorgan.e26_monthly_cards_issued`)
SELECT card_name,MAX(issued_amount)-MIN(issued_amount) AS difference FROM monthly_cards_issued GROUP BY card_name ORDER BY difference DESC
), expected AS (
SELECT "A" AS `card_name`, CAST(200 AS NUMERIC) AS `difference`
UNION ALL
SELECT "B" AS `card_name`, CAST(20 AS NUMERIC) AS `difference`
UNION ALL
SELECT "C" AS `card_name`, CAST(0 AS NUMERIC) AS `difference`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E26: expected output';

-- E27 | LinkedIn
ASSERT (
WITH actual AS (
WITH candidates AS (SELECT * FROM `sql-interview-518218.practice_linkedin.e27_candidates`)
SELECT candidate_id FROM candidates WHERE skill IN ('Python','Tableau','PostgreSQL') GROUP BY candidate_id HAVING COUNT(DISTINCT skill)=3 ORDER BY candidate_id
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `candidate_id`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `candidate_id`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E27: expected output';

-- E28 | LinkedIn
ASSERT (
WITH actual AS (
WITH personal_profiles AS (SELECT * FROM `sql-interview-518218.practice_linkedin.e28_personal_profiles`),
company_pages AS (SELECT * FROM `sql-interview-518218.practice_linkedin.e28_company_pages`)
SELECT p.profile_id FROM personal_profiles p JOIN company_pages c ON p.employer_id=c.company_id WHERE p.followers>c.followers ORDER BY p.profile_id
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `profile_id`
UNION ALL
SELECT CAST(4 AS NUMERIC) AS `profile_id`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E28: expected output';

-- E29 | Microsoft
ASSERT (
WITH actual AS (
WITH messages AS (SELECT * FROM `sql-interview-518218.practice_microsoft.e29_messages`)
SELECT sender_id,COUNT(*) AS message_count FROM messages WHERE EXTRACT(YEAR FROM sent_date)=2022 AND EXTRACT(MONTH FROM sent_date)=8 GROUP BY sender_id ORDER BY message_count DESC LIMIT 2
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `sender_id`, CAST(3 AS NUMERIC) AS `message_count`
UNION ALL
SELECT CAST(20 AS NUMERIC) AS `sender_id`, CAST(2 AS NUMERIC) AS `message_count`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E29: expected output';

-- E30 | NVIDIA
ASSERT (
WITH actual AS (
WITH products AS (SELECT * FROM `sql-interview-518218.practice_nvidia.e30_products`),
transactions AS (SELECT * FROM `sql-interview-518218.practice_nvidia.e30_transactions`)
SELECT p.product_line,SUM(t.amount) AS total_revenue FROM transactions t JOIN products p USING(product_id) GROUP BY p.product_line ORDER BY total_revenue DESC
), expected AS (
SELECT "GPU" AS `product_line`, CAST(600 AS NUMERIC) AS `total_revenue`
UNION ALL
SELECT "DPU" AS `product_line`, CAST(150 AS NUMERIC) AS `total_revenue`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E30: expected output';

-- E31 | NY Times
ASSERT (
WITH actual AS (
WITH viewership AS (SELECT * FROM `sql-interview-518218.practice_ny_times.e31_viewership`)
SELECT SUM(CASE WHEN device_type='laptop' THEN 1 ELSE 0 END) AS laptop_views,SUM(CASE WHEN device_type IN ('tablet','phone') THEN 1 ELSE 0 END) AS mobile_views FROM viewership
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `laptop_views`, CAST(3 AS NUMERIC) AS `mobile_views`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E31: expected output';

-- E32 | PayPal
ASSERT (
WITH actual AS (
WITH transactions AS (SELECT * FROM `sql-interview-518218.practice_paypal.e32_transactions`)
SELECT account_id,SUM(CASE WHEN LOWER(transaction_type)='deposit' THEN amount ELSE -amount END) AS final_balance FROM transactions GROUP BY account_id
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `account_id`, CAST(45 AS NUMERIC) AS `final_balance`
UNION ALL
SELECT CAST(20 AS NUMERIC) AS `account_id`, CAST(-20 AS NUMERIC) AS `final_balance`
UNION ALL
SELECT CAST(30 AS NUMERIC) AS `account_id`, CAST(17 AS NUMERIC) AS `final_balance`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E32: expected output';

-- E33 | Playtika
ASSERT (
WITH actual AS (
WITH game_reviews AS (SELECT * FROM `sql-interview-518218.practice_playtika.e33_game_reviews`)
SELECT EXTRACT(MONTH FROM review_date) AS month,game_id AS game,ROUND(AVG(rating),2) AS avg_rating FROM game_reviews GROUP BY month,game
), expected AS (
SELECT CAST(6 AS NUMERIC) AS `month`, CAST(10 AS NUMERIC) AS `game`, CAST(3.5 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT CAST(6 AS NUMERIC) AS `month`, CAST(20 AS NUMERIC) AS `game`, CAST(3 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT CAST(7 AS NUMERIC) AS `month`, CAST(10 AS NUMERIC) AS `game`, CAST(4 AS NUMERIC) AS `avg_rating`
UNION ALL
SELECT CAST(7 AS NUMERIC) AS `month`, CAST(20 AS NUMERIC) AS `game`, CAST(5 AS NUMERIC) AS `avg_rating`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E33: expected output';

-- E34 | Postmates
ASSERT (
WITH actual AS (
WITH postmates_orders AS (SELECT * FROM `sql-interview-518218.practice_postmates.e34_postmates_orders`)
SELECT COUNT(DISTINCT customer_id) AS customer_count,AVG(amount) AS average_order_amount FROM postmates_orders
), expected AS (
SELECT CAST(3 AS NUMERIC) AS `customer_count`, CAST(40 AS NUMERIC) AS `average_order_amount`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E34: expected output';

-- E35 | Robinhood
ASSERT (
WITH actual AS (
WITH users AS (SELECT * FROM `sql-interview-518218.practice_robinhood.e35_users`),
trades AS (SELECT * FROM `sql-interview-518218.practice_robinhood.e35_trades`)
SELECT u.city,COUNT(*) AS total_orders FROM trades t JOIN users u USING(user_id) WHERE t.status='Completed' GROUP BY u.city ORDER BY total_orders DESC LIMIT 3
), expected AS (
SELECT "A" AS `city`, CAST(3 AS NUMERIC) AS `total_orders`
UNION ALL
SELECT "B" AS `city`, CAST(2 AS NUMERIC) AS `total_orders`
UNION ALL
SELECT "C" AS `city`, CAST(1 AS NUMERIC) AS `total_orders`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E35: expected output';

-- E36 | Shopify
ASSERT (
WITH actual AS (
WITH customers AS (SELECT * FROM `sql-interview-518218.practice_shopify.e36_customers`),
purchases AS (SELECT * FROM `sql-interview-518218.practice_shopify.e36_purchases`)
SELECT c.customer_id,c.customer_name,c.signup_date FROM customers c WHERE EXTRACT(YEAR FROM c.signup_date)=2024 AND NOT EXISTS(SELECT 1 FROM purchases p WHERE p.customer_id=c.customer_id) ORDER BY c.signup_date,c.customer_id
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `customer_id`, "Ada" AS `customer_name`, DATE '2024-01-01' AS `signup_date`
UNION ALL
SELECT CAST(4 AS NUMERIC) AS `customer_id`, "Dan" AS `customer_name`, DATE '2024-12-31' AS `signup_date`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E36: expected output';

-- E37 | Taboola
ASSERT (
WITH actual AS (
WITH content_clicks AS (SELECT * FROM `sql-interview-518218.practice_taboola.e37_content_clicks`)
SELECT content_id,AVG(clicks) AS avg_clicks FROM content_clicks WHERE EXTRACT(YEAR FROM click_date)=2022 AND EXTRACT(MONTH FROM click_date)=8 GROUP BY content_id
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `content_id`, CAST(20 AS NUMERIC) AS `avg_clicks`
UNION ALL
SELECT CAST(20 AS NUMERIC) AS `content_id`, CAST(15 AS NUMERIC) AS `avg_clicks`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E37: expected output';

-- E38 | TikTok
ASSERT (
WITH actual AS (
WITH users AS (SELECT * FROM `sql-interview-518218.practice_tiktok.e38_users`),
videos AS (SELECT * FROM `sql-interview-518218.practice_tiktok.e38_videos`)
SELECT u.user_id,AVG(v.video_length_seconds) AS avg_video_length FROM users u JOIN videos v USING(user_id) GROUP BY u.user_id
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `user_id`, CAST(45 AS NUMERIC) AS `avg_video_length`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `user_id`, CAST(120 AS NUMERIC) AS `avg_video_length`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `user_id`, CAST(40 AS NUMERIC) AS `avg_video_length`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E38: expected output';

-- E39 | Visa
ASSERT (
WITH actual AS (
WITH transactions AS (SELECT * FROM `sql-interview-518218.practice_visa.e39_transactions`)
SELECT merchant_id,SUM(CASE WHEN LOWER(payment_method)='apple pay' THEN transaction_amount ELSE 0 END) AS total_transaction FROM transactions GROUP BY merchant_id ORDER BY total_transaction DESC
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `merchant_id`, CAST(300 AS NUMERIC) AS `total_transaction`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `merchant_id`, CAST(150 AS NUMERIC) AS `total_transaction`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `merchant_id`, CAST(0 AS NUMERIC) AS `total_transaction`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E39: expected output';

-- E40 | Wix
ASSERT (
WITH actual AS (
WITH reviews AS (SELECT * FROM `sql-interview-518218.practice_wix.e40_reviews`)
SELECT DATE_TRUNC(review_date,MONTH) AS month,product_id,AVG(rating) AS average_rating FROM reviews GROUP BY month,product_id ORDER BY month,average_rating DESC
), expected AS (
SELECT DATE '2022-01-01' AS `month`, CAST(200 AS NUMERIC) AS `product_id`, CAST(5 AS NUMERIC) AS `average_rating`
UNION ALL
SELECT DATE '2022-01-01' AS `month`, CAST(100 AS NUMERIC) AS `product_id`, CAST(4 AS NUMERIC) AS `average_rating`
UNION ALL
SELECT DATE '2022-02-01' AS `month`, CAST(200 AS NUMERIC) AS `product_id`, CAST(2 AS NUMERIC) AS `average_rating`
UNION ALL
SELECT DATE '2022-02-01' AS `month`, CAST(100 AS NUMERIC) AS `product_id`, CAST(1 AS NUMERIC) AS `average_rating`
UNION ALL
SELECT DATE '2023-01-01' AS `month`, CAST(100 AS NUMERIC) AS `product_id`, CAST(4 AS NUMERIC) AS `average_rating`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E40: expected output';

-- E41 | Alibaba
ASSERT (
WITH actual AS (
WITH items_per_order AS (SELECT * FROM `sql-interview-518218.practice_alibaba.e41_items_per_order`)
SELECT ROUND(SUM(item_count*order_occurrences)*1.0/SUM(order_occurrences),1) AS mean FROM items_per_order
), expected AS (
SELECT CAST(2.4 AS NUMERIC) AS `mean`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E41: expected output';

-- E42 | FAANG
ASSERT (
WITH actual AS (
WITH employee AS (SELECT * FROM `sql-interview-518218.practice_faang.e42_employee`)
SELECT DISTINCT salary AS second_highest_salary FROM employee ORDER BY salary DESC LIMIT 1 OFFSET 1
), expected AS (
SELECT CAST(5500 AS NUMERIC) AS `second_highest_salary`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E42: expected output';

-- E43 | Facebook
ASSERT (
WITH actual AS (
WITH events AS (SELECT * FROM `sql-interview-518218.practice_facebook.e43_events`)
SELECT app_id,ROUND(100.0*SUM(CASE WHEN event_type='click' THEN 1 ELSE 0 END)/SUM(CASE WHEN event_type='impression' THEN 1 ELSE 0 END),2) AS ctr FROM events WHERE EXTRACT(YEAR FROM timestamp)=2022 GROUP BY app_id HAVING SUM(CASE WHEN event_type='impression' THEN 1 ELSE 0 END)>0
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `app_id`, CAST(50 AS NUMERIC) AS `ctr`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `app_id`, CAST(0 AS NUMERIC) AS `ctr`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `app_id`, CAST(100 AS NUMERIC) AS `ctr`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E43: expected output';

-- E44 | Google
ASSERT (
WITH actual AS (
WITH ad_campaigns AS (SELECT * FROM `sql-interview-518218.practice_google.e44_ad_campaigns`)
SELECT advertiser_id,ROUND(SAFE_DIVIDE(SUM(ad_revenue),SUM(ad_spend)),2) AS roas FROM ad_campaigns GROUP BY advertiser_id
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `advertiser_id`, CAST(2.75 AS NUMERIC) AS `roas`
UNION ALL
SELECT CAST(20 AS NUMERIC) AS `advertiser_id`, CAST(0.7 AS NUMERIC) AS `roas`
UNION ALL
SELECT CAST(30 AS NUMERIC) AS `advertiser_id`, CAST(NULL AS NUMERIC) AS `roas`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E44: expected output';

-- E45 | LinkedIn
ASSERT (
WITH actual AS (
WITH job_listings AS (SELECT * FROM `sql-interview-518218.practice_linkedin.e45_job_listings`),
dup AS (SELECT company_id,title,description FROM job_listings GROUP BY company_id,title,description HAVING COUNT(*)>1) SELECT COUNT(DISTINCT company_id) AS companies_with_duplicates FROM dup
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `companies_with_duplicates`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E45: expected output';

-- E46 | Oracle
ASSERT (
WITH actual AS (
WITH deals AS (SELECT * FROM `sql-interview-518218.practice_oracle.e46_deals`),
sales_quotas AS (SELECT * FROM `sql-interview-518218.practice_oracle.e46_sales_quotas`)
SELECT q.employee_id,CASE WHEN COALESCE(SUM(d.deal_size),0)>=q.quota THEN 'yes' ELSE 'no' END AS made_quota FROM sales_quotas q LEFT JOIN deals d USING(employee_id) GROUP BY q.employee_id,q.quota ORDER BY q.employee_id
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `employee_id`, "yes" AS `made_quota`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `employee_id`, "no" AS `made_quota`
UNION ALL
SELECT CAST(3 AS NUMERIC) AS `employee_id`, "yes" AS `made_quota`
UNION ALL
SELECT CAST(4 AS NUMERIC) AS `employee_id`, "no" AS `made_quota`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E46: expected output';

-- E47 | Snowflake
ASSERT (
WITH actual AS (
WITH marketing_touches AS (SELECT * FROM `sql-interview-518218.practice_snowflake.e47_marketing_touches`)
SELECT ROUND(100.0*SUM(CASE WHEN event_type='webinar' THEN 1 ELSE 0 END)/COUNT(*)) AS webinar_pct FROM marketing_touches WHERE EXTRACT(YEAR FROM event_date)=2022 AND EXTRACT(MONTH FROM event_date)=4
), expected AS (
SELECT CAST(33 AS NUMERIC) AS `webinar_pct`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E47: expected output';

-- E48 | TikTok
ASSERT (
WITH actual AS (
WITH emails AS (SELECT * FROM `sql-interview-518218.practice_tiktok.e48_emails`),
texts AS (SELECT * FROM `sql-interview-518218.practice_tiktok.e48_texts`)
SELECT DISTINCT e.user_id FROM emails e JOIN texts t ON e.email_id=t.email_id WHERE t.signup_action='Confirmed' AND DATE_DIFF(DATE(t.action_date),DATE(e.signup_date),DAY)=1 AND NOT EXISTS(SELECT 1 FROM texts t0 WHERE t0.email_id=e.email_id AND t0.signup_action='Confirmed' AND DATE(t0.action_date)=DATE(e.signup_date))
), expected AS (
SELECT CAST(10 AS NUMERIC) AS `user_id`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E48: expected output';

-- E49 | Twitter
ASSERT (
WITH actual AS (
WITH tweets AS (SELECT * FROM `sql-interview-518218.practice_twitter.e49_tweets`),
counts AS (SELECT user_id,COUNT(*) AS tweet_bucket FROM tweets WHERE EXTRACT(YEAR FROM tweet_date)=2022 GROUP BY user_id) SELECT tweet_bucket,COUNT(*) AS users_num FROM counts GROUP BY tweet_bucket
), expected AS (
SELECT CAST(1 AS NUMERIC) AS `tweet_bucket`, CAST(2 AS NUMERIC) AS `users_num`
UNION ALL
SELECT CAST(2 AS NUMERIC) AS `tweet_bucket`, CAST(2 AS NUMERIC) AS `users_num`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E49: expected output';

-- E50 | UnitedHealth
ASSERT (
WITH actual AS (
WITH callers AS (SELECT * FROM `sql-interview-518218.practice_unitedhealth.e50_callers`),
eligible AS (SELECT policy_holder_id FROM callers GROUP BY policy_holder_id HAVING COUNT(case_id)>=3) SELECT COUNT(*) AS policy_holder_count FROM eligible
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `policy_holder_count`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E50: expected output';

-- E51 | Yelp
ASSERT (
WITH actual AS (
WITH reviews AS (SELECT * FROM `sql-interview-518218.practice_yelp.e51_reviews`)
SELECT SUM(CASE WHEN review_stars IN (4,5) THEN 1 ELSE 0 END) AS business_count,ROUND(100.0*SUM(CASE WHEN review_stars IN (4,5) THEN 1 ELSE 0 END)/COUNT(*)) AS top_rated_pct FROM reviews
), expected AS (
SELECT CAST(2 AS NUMERIC) AS `business_count`, CAST(40 AS NUMERIC) AS `top_rated_pct`
), missing AS (
  SELECT * FROM expected EXCEPT DISTINCT SELECT * FROM actual
), unexpected AS (
  SELECT * FROM actual EXCEPT DISTINCT SELECT * FROM expected
)
SELECT (SELECT COUNT(*) FROM actual) = (SELECT COUNT(*) FROM expected)
  AND NOT EXISTS (SELECT 1 FROM missing)
  AND NOT EXISTS (SELECT 1 FROM unexpected)
) AS 'E51: expected output';
