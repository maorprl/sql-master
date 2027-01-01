-- GoogleSQL / BigQuery; run in US processing location.
-- Synthetic fixtures. Does not replace or delete tables.
-- If your intended region is not US, change dataset location and job location before running.

CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_booking_com` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_cvs_health` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_google` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_linkedin` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_microsoft` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_monday_com` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_payoneer` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_taboola` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_tesla` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_uber` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_wix` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_accenture` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_amazon` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_apple` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_ebay` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_faang` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_facebook` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_intuit` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_jpmorgan` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_nvidia` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_ny_times` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_paypal` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_playtika` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_postmates` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_robinhood` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_shopify` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_tiktok` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_visa` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_alibaba` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_oracle` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_snowflake` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_twitter` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_unitedhealth` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_yelp` OPTIONS(location='US');

-- E01 | Booking.com
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_booking_com.e01_customers` AS
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `user_name`, "ada@example.test" AS `user_email`, "Mozilla iPhone" AS `user_agent`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `user_name`, "ben@example.test" AS `user_email`, "Android" AS `user_agent`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `user_name`, "cia@example.test" AS `user_email`, "IPHONE Safari" AS `user_agent`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `user_name`, "dan@example.test" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `user_name`, "eli@example.test" AS `user_email`, "iPad" AS `user_agent`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_booking_com.e01_customers`) = 5 AS 'E01 customers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `user_name`, "ada@example.test" AS `user_email`, "Mozilla iPhone" AS `user_agent`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `user_name`, "ben@example.test" AS `user_email`, "Android" AS `user_agent`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `user_name`, "cia@example.test" AS `user_email`, "IPHONE Safari" AS `user_agent`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `user_name`, "dan@example.test" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `user_name`, "eli@example.test" AS `user_email`, "iPad" AS `user_agent`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_booking_com.e01_customers` AS a GROUP BY 1
) AS 'E01 customers: fixture contents';

-- E02 | CVS Health
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_cvs_health.e02_pharmacy_sales` AS
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e02_pharmacy_sales`) = 8 AS 'E02 pharmacy_sales: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e02_pharmacy_sales` AS a GROUP BY 1
) AS 'E02 pharmacy_sales: fixture contents';

-- E03 | Google
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_google.e03_ads` AS
SELECT CAST(1 AS INT64) AS `ad_id`, "Search" AS `name`, "active" AS `status`, CAST(600000 AS INT64) AS `impressions`, TIMESTAMP '2024-01-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(2 AS INT64) AS `ad_id`, "Display" AS `name`, "active" AS `status`, CAST(500000 AS INT64) AS `impressions`, TIMESTAMP '2024-08-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(3 AS INT64) AS `ad_id`, "Video" AS `name`, "inactive" AS `status`, CAST(700000 AS INT64) AS `impressions`, TIMESTAMP '2024-06-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(4 AS INT64) AS `ad_id`, "Brand" AS `name`, "active" AS `status`, CAST(800000 AS INT64) AS `impressions`, TIMESTAMP '2023-12-31 23:59:59' AS `last_updated`
UNION ALL
SELECT CAST(5 AS INT64) AS `ad_id`, "App" AS `name`, "active" AS `status`, CAST(700000 AS INT64) AS `impressions`, TIMESTAMP '2024-12-31 23:59:59' AS `last_updated`
UNION ALL
SELECT CAST(6 AS INT64) AS `ad_id`, "Shop" AS `name`, "active" AS `status`, CAST(900000 AS INT64) AS `impressions`, TIMESTAMP '2025-01-01 00:00:00' AS `last_updated`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_google.e03_ads`) = 6 AS 'E03 ads: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `ad_id`, "Search" AS `name`, "active" AS `status`, CAST(600000 AS INT64) AS `impressions`, TIMESTAMP '2024-01-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(2 AS INT64) AS `ad_id`, "Display" AS `name`, "active" AS `status`, CAST(500000 AS INT64) AS `impressions`, TIMESTAMP '2024-08-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(3 AS INT64) AS `ad_id`, "Video" AS `name`, "inactive" AS `status`, CAST(700000 AS INT64) AS `impressions`, TIMESTAMP '2024-06-01 00:00:00' AS `last_updated`
UNION ALL
SELECT CAST(4 AS INT64) AS `ad_id`, "Brand" AS `name`, "active" AS `status`, CAST(800000 AS INT64) AS `impressions`, TIMESTAMP '2023-12-31 23:59:59' AS `last_updated`
UNION ALL
SELECT CAST(5 AS INT64) AS `ad_id`, "App" AS `name`, "active" AS `status`, CAST(700000 AS INT64) AS `impressions`, TIMESTAMP '2024-12-31 23:59:59' AS `last_updated`
UNION ALL
SELECT CAST(6 AS INT64) AS `ad_id`, "Shop" AS `name`, "active" AS `status`, CAST(900000 AS INT64) AS `impressions`, TIMESTAMP '2025-01-01 00:00:00' AS `last_updated`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_google.e03_ads` AS a GROUP BY 1
) AS 'E03 ads: fixture contents';

-- E04 | LinkedIn
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_linkedin.e04_user_profiles` AS
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "SQL, Python" AS `skills`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "Pythonista, SQL" AS `skills`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "PYTHON" AS `skills`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "Excel, R" AS `skills`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `skills`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_linkedin.e04_user_profiles`) = 5 AS 'E04 user_profiles: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "SQL, Python" AS `skills`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "Pythonista, SQL" AS `skills`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "PYTHON" AS `skills`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "Excel, R" AS `skills`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `skills`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_linkedin.e04_user_profiles` AS a GROUP BY 1
) AS 'E04 user_profiles: fixture contents';

-- E05 | Microsoft
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_microsoft.e05_sales` AS
SELECT CAST(1 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2016 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(10 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(2 AS INT64) AS `sales_id`, "C2" AS `customer_id`, "P2" AS `product_id`, "Hardware" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(50 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(3 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2015 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(30 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(4 AS INT64) AS `sales_id`, "C3" AS `customer_id`, "P2" AS `product_id`, "Software" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Europe" AS `sales_region`, CAST(40 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(5 AS INT64) AS `sales_id`, "C4" AS `customer_id`, "P3" AS `product_id`, "Software" AS `product_type`, CAST(2025 AS INT64) AS `sales_year`, "North America" AS `sales_region`, CAST(12 AS INT64) AS `units_sold`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_microsoft.e05_sales`) = 5 AS 'E05 sales: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2016 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(10 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(2 AS INT64) AS `sales_id`, "C2" AS `customer_id`, "P2" AS `product_id`, "Hardware" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(50 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(3 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2015 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(30 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(4 AS INT64) AS `sales_id`, "C3" AS `customer_id`, "P2" AS `product_id`, "Software" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Europe" AS `sales_region`, CAST(40 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(5 AS INT64) AS `sales_id`, "C4" AS `customer_id`, "P3" AS `product_id`, "Software" AS `product_type`, CAST(2025 AS INT64) AS `sales_year`, "North America" AS `sales_region`, CAST(12 AS INT64) AS `units_sold`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_microsoft.e05_sales` AS a GROUP BY 1
) AS 'E05 sales: fixture contents';

-- E06 | Microsoft
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_microsoft.e06_employees` AS
SELECT CAST(1 AS INT64) AS `emp_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "AI Engineer" AS `job_description`
UNION ALL
SELECT CAST(2 AS INT64) AS `emp_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Manager" AS `job_description`
UNION ALL
SELECT CAST(3 AS INT64) AS `emp_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Analyst - ai" AS `job_description`
UNION ALL
SELECT CAST(4 AS INT64) AS `emp_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, "Data Engineer" AS `job_description`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_microsoft.e06_employees`) = 4 AS 'E06 employees: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `emp_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "AI Engineer" AS `job_description`
UNION ALL
SELECT CAST(2 AS INT64) AS `emp_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Manager" AS `job_description`
UNION ALL
SELECT CAST(3 AS INT64) AS `emp_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Analyst - ai" AS `job_description`
UNION ALL
SELECT CAST(4 AS INT64) AS `emp_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, "Data Engineer" AS `job_description`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_microsoft.e06_employees` AS a GROUP BY 1
) AS 'E06 employees: fixture contents';

-- E07 | monday.com
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_monday_com.e07_customers` AS
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "TechWorks" AS `company_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Ltd" AS `company_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Biotech" AS `company_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, CAST(NULL AS STRING) AS `company_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_monday_com.e07_customers`) = 4 AS 'E07 customers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "TechWorks" AS `company_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Ltd" AS `company_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Biotech" AS `company_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, CAST(NULL AS STRING) AS `company_name`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_monday_com.e07_customers` AS a GROUP BY 1
) AS 'E07 customers: fixture contents';

-- E08 | Payoneer
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_payoneer.e08_customers` AS
SELECT CAST(1 AS INT64) AS `customer_ID`, "Ada" AS `First_name`, "Ray" AS `Last_name`, "a@gmail.com" AS `Email`, "Israel" AS `Country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_ID`, "Ben" AS `First_name`, "Fox" AS `Last_name`, "b@outlook.com" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_ID`, "Cia" AS `First_name`, "Kay" AS `Last_name`, "c@GMAIL.COM" AS `Email`, "UK" AS `Country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_ID`, "Dan" AS `First_name`, "Li" AS `Last_name`, "d@gmail.com.example" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_ID`, "Eli" AS `First_name`, "Wu" AS `Last_name`, CAST(NULL AS STRING) AS `Email`, "Israel" AS `Country`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_payoneer.e08_customers`) = 5 AS 'E08 customers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `customer_ID`, "Ada" AS `First_name`, "Ray" AS `Last_name`, "a@gmail.com" AS `Email`, "Israel" AS `Country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_ID`, "Ben" AS `First_name`, "Fox" AS `Last_name`, "b@outlook.com" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_ID`, "Cia" AS `First_name`, "Kay" AS `Last_name`, "c@GMAIL.COM" AS `Email`, "UK" AS `Country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_ID`, "Dan" AS `First_name`, "Li" AS `Last_name`, "d@gmail.com.example" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_ID`, "Eli" AS `First_name`, "Wu" AS `Last_name`, CAST(NULL AS STRING) AS `Email`, "Israel" AS `Country`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_payoneer.e08_customers` AS a GROUP BY 1
) AS 'E08 customers: fixture contents';

-- E09 | Taboola
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_taboola.e09_clients` AS
SELECT CAST(1 AS INT64) AS `client_id`, "Ada Ray" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(2 AS INT64) AS `client_id`, "Ben Fox" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(3 AS INT64) AS `client_id`, "Avi Kay" AS `name`, "Boston" AS `city`
UNION ALL
SELECT CAST(4 AS INT64) AS `client_id`, "Amir Li" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(5 AS INT64) AS `client_id`, "Cia Wu" AS `name`, "Boston" AS `city`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_taboola.e09_clients`) = 5 AS 'E09 clients: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `client_id`, "Ada Ray" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(2 AS INT64) AS `client_id`, "Ben Fox" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(3 AS INT64) AS `client_id`, "Avi Kay" AS `name`, "Boston" AS `city`
UNION ALL
SELECT CAST(4 AS INT64) AS `client_id`, "Amir Li" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(5 AS INT64) AS `client_id`, "Cia Wu" AS `name`, "Boston" AS `city`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_taboola.e09_clients` AS a GROUP BY 1
) AS 'E09 clients: fixture contents';

-- E10 | Tesla
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_tesla.e10_parts_assembly` AS
SELECT "wheel" AS `part`, TIMESTAMP '2024-01-01 12:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "wheel" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(2 AS INT64) AS `assembly_step`
UNION ALL
SELECT "seat" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "door" AS `part`, TIMESTAMP '2024-01-02 09:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_tesla.e10_parts_assembly`) = 4 AS 'E10 parts_assembly: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "wheel" AS `part`, TIMESTAMP '2024-01-01 12:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "wheel" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(2 AS INT64) AS `assembly_step`
UNION ALL
SELECT "seat" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "door" AS `part`, TIMESTAMP '2024-01-02 09:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_tesla.e10_parts_assembly` AS a GROUP BY 1
) AS 'E10 parts_assembly: fixture contents';

-- E11 | Uber
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_uber.e11_users` AS
SELECT CAST(1 AS INT64) AS `user_id`, "Ada Ray" AS `full_name`, DATE '2024-01-01' AS `registration_date`, "ada@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben Fox" AS `full_name`, DATE '2024-02-01' AS `registration_date`, "ben@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia Kay" AS `full_name`, DATE '2024-02-02' AS `registration_date`, "cia@gmail.com" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan Li" AS `full_name`, DATE '2024-03-01' AS `registration_date`, "dan@gmail.com.example" AS `email`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_uber.e11_users`) = 4 AS 'E11 users: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada Ray" AS `full_name`, DATE '2024-01-01' AS `registration_date`, "ada@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben Fox" AS `full_name`, DATE '2024-02-01' AS `registration_date`, "ben@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia Kay" AS `full_name`, DATE '2024-02-02' AS `registration_date`, "cia@gmail.com" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan Li" AS `full_name`, DATE '2024-03-01' AS `registration_date`, "dan@gmail.com.example" AS `email`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_uber.e11_users` AS a GROUP BY 1
) AS 'E11 users: fixture contents';

-- E12 | Wix
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_wix.e12_customers` AS
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@GMAIL.COM" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@gmail.com.example" AS `email`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `email`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_wix.e12_customers`) = 5 AS 'E12 customers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@GMAIL.COM" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@gmail.com.example" AS `email`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `email`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_wix.e12_customers` AS a GROUP BY 1
) AS 'E12 customers: fixture contents';

-- E13 | Accenture
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_accenture.e13_projects` AS
SELECT CAST(1 AS INT64) AS `project_id`, DATE '2022-01-01' AS `start_date`, DATE '2022-01-11' AS `end_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, DATE '2022-02-01' AS `start_date`, DATE '2022-02-21' AS `end_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, DATE '2022-03-15' AS `start_date`, DATE '2022-03-15' AS `end_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, DATE '2022-12-20' AS `start_date`, DATE '2023-01-09' AS `end_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_accenture.e13_projects`) = 4 AS 'E13 projects: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `project_id`, DATE '2022-01-01' AS `start_date`, DATE '2022-01-11' AS `end_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, DATE '2022-02-01' AS `start_date`, DATE '2022-02-21' AS `end_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, DATE '2022-03-15' AS `start_date`, DATE '2022-03-15' AS `end_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, DATE '2022-12-20' AS `start_date`, DATE '2023-01-09' AS `end_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_accenture.e13_projects` AS a GROUP BY 1
) AS 'E13 projects: fixture contents';

-- E14 | Accenture
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_accenture.e14_projects` AS
SELECT CAST(1 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Beta" AS `project_name`, CAST(300 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(500 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Delta" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(5 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Epsilon" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_accenture.e14_projects`) = 5 AS 'E14 projects: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Beta" AS `project_name`, CAST(300 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(500 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Delta" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(5 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Epsilon" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_accenture.e14_projects` AS a GROUP BY 1
) AS 'E14 projects: fixture contents';

-- E15 | Amazon
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_amazon.e15_reviews` AS
SELECT CAST(1 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(12 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-07-30 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `stars`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_amazon.e15_reviews`) = 5 AS 'E15 reviews: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(12 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-07-30 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `stars`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_amazon.e15_reviews` AS a GROUP BY 1
) AS 'E15 reviews: fixture contents';

-- E16 | Amazon
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_amazon.e16_transactions` AS
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `customer_id`, CAST(100 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `customer_id`, CAST(90 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `customer_id`, CAST(120 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `customer_id`, CAST(5 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `customer_id`, CAST(80 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(40 AS INT64) AS `customer_id`, CAST(30 AS NUMERIC) AS `purchase_amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_amazon.e16_transactions`) = 6 AS 'E16 transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `customer_id`, CAST(100 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `customer_id`, CAST(90 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `customer_id`, CAST(120 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `customer_id`, CAST(5 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `customer_id`, CAST(80 AS NUMERIC) AS `purchase_amount`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(40 AS INT64) AS `customer_id`, CAST(30 AS NUMERIC) AS `purchase_amount`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_amazon.e16_transactions` AS a GROUP BY 1
) AS 'E16 transactions: fixture contents';

-- E17 | Apple
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_apple.e17_trade_in_transactions` AS
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-01' AS `transaction_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_apple.e17_trade_in_transactions`) = 5 AS 'E17 trade_in_transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-01' AS `transaction_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_apple.e17_trade_in_transactions` AS a GROUP BY 1
) AS 'E17 trade_in_transactions: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_apple.e17_trade_in_models` AS
SELECT CAST(10 AS INT64) AS `model_id`, "Model A" AS `model_name`, CAST(200 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(20 AS INT64) AS `model_id`, "Model B" AS `model_name`, CAST(300 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(30 AS INT64) AS `model_id`, "Model C" AS `model_name`, CAST(100 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(40 AS INT64) AS `model_id`, "Model D" AS `model_name`, CAST(400 AS INT64) AS `payout_amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_apple.e17_trade_in_models`) = 4 AS 'E17 trade_in_models: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10 AS INT64) AS `model_id`, "Model A" AS `model_name`, CAST(200 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(20 AS INT64) AS `model_id`, "Model B" AS `model_name`, CAST(300 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(30 AS INT64) AS `model_id`, "Model C" AS `model_name`, CAST(100 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(40 AS INT64) AS `model_id`, "Model D" AS `model_name`, CAST(400 AS INT64) AS `payout_amount`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_apple.e17_trade_in_models` AS a GROUP BY 1
) AS 'E17 trade_in_models: fixture contents';

-- E18 | Booking.com
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_booking_com.e18_hotel_reviews` AS
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(11 AS INT64) AS `user_id`, DATE '2022-01-20' AS `submit_date`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(12 AS INT64) AS `user_id`, DATE '2022-02-01' AS `submit_date`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(13 AS INT64) AS `user_id`, DATE '2023-01-01' AS `submit_date`, CAST(4 AS INT64) AS `stars`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_booking_com.e18_hotel_reviews`) = 5 AS 'E18 hotel_reviews: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(11 AS INT64) AS `user_id`, DATE '2022-01-20' AS `submit_date`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(12 AS INT64) AS `user_id`, DATE '2022-02-01' AS `submit_date`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(13 AS INT64) AS `user_id`, DATE '2023-01-01' AS `submit_date`, CAST(4 AS INT64) AS `stars`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_booking_com.e18_hotel_reviews` AS a GROUP BY 1
) AS 'E18 hotel_reviews: fixture contents';

-- E19 | CVS Health
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_cvs_health.e19_pharmacy_sales` AS
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e19_pharmacy_sales`) = 8 AS 'E19 pharmacy_sales: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e19_pharmacy_sales` AS a GROUP BY 1
) AS 'E19 pharmacy_sales: fixture contents';

-- E20 | CVS Health
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_cvs_health.e20_pharmacy_sales` AS
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e20_pharmacy_sales`) = 8 AS 'E20 pharmacy_sales: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `units_sold`, CAST(3600000 AS NUMERIC) AS `total_sales`, CAST(3000000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Alpha" AS `drug`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, CAST(80 AS INT64) AS `units_sold`, CAST(550000 AS NUMERIC) AS `total_sales`, CAST(900000 AS NUMERIC) AS `cogs`, "Aster" AS `manufacturer`, "Beta" AS `drug`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(300000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Gamma" AS `drug`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `units_sold`, CAST(4100000 AS NUMERIC) AS `total_sales`, CAST(3510000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Delta" AS `drug`
UNION ALL
SELECT CAST(5 AS INT64) AS `product_id`, CAST(60 AS INT64) AS `units_sold`, CAST(1800000 AS NUMERIC) AS `total_sales`, CAST(1920000 AS NUMERIC) AS `cogs`, "Beryl" AS `manufacturer`, "Epsilon" AS `drug`
UNION ALL
SELECT CAST(6 AS INT64) AS `product_id`, CAST(50 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(3850000 AS NUMERIC) AS `cogs`, "Dahlia" AS `manufacturer`, "Zeta" AS `drug`
UNION ALL
SELECT CAST(7 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `units_sold`, CAST(200000 AS NUMERIC) AS `total_sales`, CAST(150000 AS NUMERIC) AS `cogs`, "Cedar" AS `manufacturer`, "Eta" AS `drug`
UNION ALL
SELECT CAST(8 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `units_sold`, CAST(3950000 AS NUMERIC) AS `total_sales`, CAST(4000000 AS NUMERIC) AS `cogs`, "Elm" AS `manufacturer`, "Theta" AS `drug`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_cvs_health.e20_pharmacy_sales` AS a GROUP BY 1
) AS 'E20 pharmacy_sales: fixture contents';

-- E21 | eBay
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_ebay.e21_transactions` AS
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(10 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `user_id`, CAST(70 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `user_id`, CAST(40 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(7 AS INT64) AS `transaction_id`, CAST(4 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(8 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `user_id`, CAST(999 AS NUMERIC) AS `spend`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_ebay.e21_transactions`) = 8 AS 'E21 transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(10 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `user_id`, CAST(70 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `user_id`, CAST(40 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(7 AS INT64) AS `transaction_id`, CAST(4 AS INT64) AS `product_id`, CAST(30 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`
UNION ALL
SELECT CAST(8 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(40 AS INT64) AS `user_id`, CAST(999 AS NUMERIC) AS `spend`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_ebay.e21_transactions` AS a GROUP BY 1
) AS 'E21 transactions: fixture contents';

-- E22 | FAANG
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_faang.e22_employee` AS
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(6000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(6000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(3000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(2 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(6 AS INT64) AS `employee_id`, "Fox" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(99 AS INT64) AS `manager_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_faang.e22_employee`) = 6 AS 'E22 employee: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(6000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(6000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(3000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(2 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(6 AS INT64) AS `employee_id`, "Fox" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(99 AS INT64) AS `manager_id`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_faang.e22_employee` AS a GROUP BY 1
) AS 'E22 employee: fixture contents';

-- E23 | Facebook
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_facebook.e23_pages` AS
SELECT CAST(10 AS INT64) AS `page_id`, "A" AS `page_name`
UNION ALL
SELECT CAST(20 AS INT64) AS `page_id`, "B" AS `page_name`
UNION ALL
SELECT CAST(30 AS INT64) AS `page_id`, "C" AS `page_name`
UNION ALL
SELECT CAST(40 AS INT64) AS `page_id`, "D" AS `page_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_facebook.e23_pages`) = 4 AS 'E23 pages: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10 AS INT64) AS `page_id`, "A" AS `page_name`
UNION ALL
SELECT CAST(20 AS INT64) AS `page_id`, "B" AS `page_name`
UNION ALL
SELECT CAST(30 AS INT64) AS `page_id`, "C" AS `page_name`
UNION ALL
SELECT CAST(40 AS INT64) AS `page_id`, "D" AS `page_name`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_facebook.e23_pages` AS a GROUP BY 1
) AS 'E23 pages: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_facebook.e23_page_likes` AS
SELECT CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-01' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-02' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(30 AS INT64) AS `page_id`, DATE '2022-01-03' AS `liked_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, CAST(99 AS INT64) AS `page_id`, DATE '2022-01-04' AS `liked_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_facebook.e23_page_likes`) = 4 AS 'E23 page_likes: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-01' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-02' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(30 AS INT64) AS `page_id`, DATE '2022-01-03' AS `liked_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, CAST(99 AS INT64) AS `page_id`, DATE '2022-01-04' AS `liked_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_facebook.e23_page_likes` AS a GROUP BY 1
) AS 'E23 page_likes: fixture contents';

-- E24 | Facebook
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_facebook.e24_posts` AS
SELECT CAST(10 AS INT64) AS `user_id`, CAST(1 AS INT64) AS `post_id`, "a" AS `post_content`, TIMESTAMP '2020-12-31 23:00:00' AS `post_date`
UNION ALL
SELECT CAST(10 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `post_id`, "b" AS `post_content`, TIMESTAMP '2021-01-01 23:00:00' AS `post_date`
UNION ALL
SELECT CAST(10 AS INT64) AS `user_id`, CAST(3 AS INT64) AS `post_id`, "c" AS `post_content`, TIMESTAMP '2021-01-03 01:00:00' AS `post_date`
UNION ALL
SELECT CAST(20 AS INT64) AS `user_id`, CAST(4 AS INT64) AS `post_id`, "d" AS `post_content`, TIMESTAMP '2021-12-31 00:00:00' AS `post_date`
UNION ALL
SELECT CAST(20 AS INT64) AS `user_id`, CAST(5 AS INT64) AS `post_id`, "e" AS `post_content`, TIMESTAMP '2022-01-01 00:00:00' AS `post_date`
UNION ALL
SELECT CAST(30 AS INT64) AS `user_id`, CAST(6 AS INT64) AS `post_id`, "f" AS `post_content`, TIMESTAMP '2021-02-01 01:00:00' AS `post_date`
UNION ALL
SELECT CAST(30 AS INT64) AS `user_id`, CAST(7 AS INT64) AS `post_id`, "g" AS `post_content`, TIMESTAMP '2021-02-01 02:00:00' AS `post_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_facebook.e24_posts`) = 7 AS 'E24 posts: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10 AS INT64) AS `user_id`, CAST(1 AS INT64) AS `post_id`, "a" AS `post_content`, TIMESTAMP '2020-12-31 23:00:00' AS `post_date`
UNION ALL
SELECT CAST(10 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `post_id`, "b" AS `post_content`, TIMESTAMP '2021-01-01 23:00:00' AS `post_date`
UNION ALL
SELECT CAST(10 AS INT64) AS `user_id`, CAST(3 AS INT64) AS `post_id`, "c" AS `post_content`, TIMESTAMP '2021-01-03 01:00:00' AS `post_date`
UNION ALL
SELECT CAST(20 AS INT64) AS `user_id`, CAST(4 AS INT64) AS `post_id`, "d" AS `post_content`, TIMESTAMP '2021-12-31 00:00:00' AS `post_date`
UNION ALL
SELECT CAST(20 AS INT64) AS `user_id`, CAST(5 AS INT64) AS `post_id`, "e" AS `post_content`, TIMESTAMP '2022-01-01 00:00:00' AS `post_date`
UNION ALL
SELECT CAST(30 AS INT64) AS `user_id`, CAST(6 AS INT64) AS `post_id`, "f" AS `post_content`, TIMESTAMP '2021-02-01 01:00:00' AS `post_date`
UNION ALL
SELECT CAST(30 AS INT64) AS `user_id`, CAST(7 AS INT64) AS `post_id`, "g" AS `post_content`, TIMESTAMP '2021-02-01 02:00:00' AS `post_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_facebook.e24_posts` AS a GROUP BY 1
) AS 'E24 posts: fixture contents';

-- E25 | Intuit
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_intuit.e25_tax_filings` AS
SELECT CAST(1 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(2 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Desktop" AS `product`
UNION ALL
SELECT CAST(3 AS INT64) AS `filing_id`, "U2" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(4 AS INT64) AS `filing_id`, "U3" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`
UNION ALL
SELECT CAST(5 AS INT64) AS `filing_id`, "U4" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "Other" AS `product`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_intuit.e25_tax_filings`) = 5 AS 'E25 tax_filings: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(2 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Desktop" AS `product`
UNION ALL
SELECT CAST(3 AS INT64) AS `filing_id`, "U2" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(4 AS INT64) AS `filing_id`, "U3" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`
UNION ALL
SELECT CAST(5 AS INT64) AS `filing_id`, "U4" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "Other" AS `product`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_intuit.e25_tax_filings` AS a GROUP BY 1
) AS 'E25 tax_filings: fixture contents';

-- E26 | JPMorgan
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_jpmorgan.e26_monthly_cards_issued` AS
SELECT "A" AS `card_name`, CAST(100 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "A" AS `card_name`, CAST(300 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "A" AS `card_name`, CAST(200 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2022 AS INT64) AS `issue_year`
UNION ALL
SELECT "B" AS `card_name`, CAST(80 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "B" AS `card_name`, CAST(100 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "C" AS `card_name`, CAST(40 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_jpmorgan.e26_monthly_cards_issued`) = 6 AS 'E26 monthly_cards_issued: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "A" AS `card_name`, CAST(100 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "A" AS `card_name`, CAST(300 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "A" AS `card_name`, CAST(200 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2022 AS INT64) AS `issue_year`
UNION ALL
SELECT "B" AS `card_name`, CAST(80 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "B" AS `card_name`, CAST(100 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "C" AS `card_name`, CAST(40 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_jpmorgan.e26_monthly_cards_issued` AS a GROUP BY 1
) AS 'E26 monthly_cards_issued: fixture contents';

-- E27 | LinkedIn
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_linkedin.e27_candidates` AS
SELECT CAST(1 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "PostgreSQL" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "R" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "R" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "PostgreSQL" AS `skill`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_linkedin.e27_candidates`) = 10 AS 'E27 candidates: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "PostgreSQL" AS `skill`
UNION ALL
SELECT CAST(1 AS INT64) AS `candidate_id`, "R" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(2 AS INT64) AS `candidate_id`, "R" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "Python" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "Tableau" AS `skill`
UNION ALL
SELECT CAST(3 AS INT64) AS `candidate_id`, "PostgreSQL" AS `skill`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_linkedin.e27_candidates` AS a GROUP BY 1
) AS 'E27 candidates: fixture contents';

-- E28 | LinkedIn
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_linkedin.e28_personal_profiles` AS
SELECT CAST(1 AS INT64) AS `profile_id`, "Ada" AS `name`, CAST(100 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `profile_id`, "Ben" AS `name`, CAST(50 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `profile_id`, "Cia" AS `name`, CAST(60 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `profile_id`, "Dan" AS `name`, CAST(120 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `profile_id`, "Eli" AS `name`, CAST(500 AS INT64) AS `followers`, CAST(99 AS INT64) AS `employer_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_linkedin.e28_personal_profiles`) = 5 AS 'E28 personal_profiles: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `profile_id`, "Ada" AS `name`, CAST(100 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `profile_id`, "Ben" AS `name`, CAST(50 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `profile_id`, "Cia" AS `name`, CAST(60 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `profile_id`, "Dan" AS `name`, CAST(120 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `profile_id`, "Eli" AS `name`, CAST(500 AS INT64) AS `followers`, CAST(99 AS INT64) AS `employer_id`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_linkedin.e28_personal_profiles` AS a GROUP BY 1
) AS 'E28 personal_profiles: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_linkedin.e28_company_pages` AS
SELECT CAST(10 AS INT64) AS `company_id`, "A" AS `name`, CAST(50 AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, "B" AS `name`, CAST(60 AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, "C" AS `name`, CAST(80 AS INT64) AS `followers`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_linkedin.e28_company_pages`) = 3 AS 'E28 company_pages: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10 AS INT64) AS `company_id`, "A" AS `name`, CAST(50 AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, "B" AS `name`, CAST(60 AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, "C" AS `name`, CAST(80 AS INT64) AS `followers`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_linkedin.e28_company_pages` AS a GROUP BY 1
) AS 'E28 company_pages: fixture contents';

-- E29 | Microsoft
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_microsoft.e29_messages` AS
SELECT CAST(1 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(20 AS INT64) AS `receiver_id`, "a" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(20 AS INT64) AS `receiver_id`, "b" AS `content`, TIMESTAMP '2022-08-15 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(30 AS INT64) AS `receiver_id`, "c" AS `content`, TIMESTAMP '2022-08-31 23:59:59' AS `sent_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `message_id`, CAST(20 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "d" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `message_id`, CAST(20 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "e" AS `content`, TIMESTAMP '2022-08-02 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "f" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "g" AS `content`, TIMESTAMP '2021-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(8 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "h" AS `content`, TIMESTAMP '2022-09-01 00:00:00' AS `sent_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_microsoft.e29_messages`) = 8 AS 'E29 messages: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(20 AS INT64) AS `receiver_id`, "a" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(20 AS INT64) AS `receiver_id`, "b" AS `content`, TIMESTAMP '2022-08-15 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `message_id`, CAST(10 AS INT64) AS `sender_id`, CAST(30 AS INT64) AS `receiver_id`, "c" AS `content`, TIMESTAMP '2022-08-31 23:59:59' AS `sent_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `message_id`, CAST(20 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "d" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `message_id`, CAST(20 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "e" AS `content`, TIMESTAMP '2022-08-02 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "f" AS `content`, TIMESTAMP '2022-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "g" AS `content`, TIMESTAMP '2021-08-01 00:00:00' AS `sent_date`
UNION ALL
SELECT CAST(8 AS INT64) AS `message_id`, CAST(30 AS INT64) AS `sender_id`, CAST(10 AS INT64) AS `receiver_id`, "h" AS `content`, TIMESTAMP '2022-09-01 00:00:00' AS `sent_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_microsoft.e29_messages` AS a GROUP BY 1
) AS 'E29 messages: fixture contents';

-- E30 | NVIDIA
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_nvidia.e30_products` AS
SELECT CAST(1 AS INT64) AS `product_id`, "A" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, "B" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, "C" AS `product_name`, "DPU" AS `product_line`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, "D" AS `product_name`, "CPU" AS `product_line`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_nvidia.e30_products`) = 4 AS 'E30 products: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `product_id`, "A" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, "B" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, "C" AS `product_name`, "DPU" AS `product_line`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, "D" AS `product_name`, "CPU" AS `product_line`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_nvidia.e30_products` AS a GROUP BY 1
) AS 'E30 products: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_nvidia.e30_transactions` AS
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(200 AS INT64) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(150 AS INT64) AS `amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_nvidia.e30_transactions`) = 4 AS 'E30 transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(200 AS INT64) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(150 AS INT64) AS `amount`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_nvidia.e30_transactions` AS a GROUP BY 1
) AS 'E30 transactions: fixture contents';

-- E31 | NY Times
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_ny_times.e31_viewership` AS
SELECT CAST(1 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(1 AS INT64) AS `user_id`, "tablet" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_ny_times.e31_viewership`) = 5 AS 'E31 viewership: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(1 AS INT64) AS `user_id`, "tablet" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_ny_times.e31_viewership` AS a GROUP BY 1
) AS 'E31 viewership: fixture contents';

-- E32 | PayPal
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_paypal.e32_transactions` AS
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(100 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(40 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(15 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `account_id`, CAST(30 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `account_id`, CAST(50 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `account_id`, CAST(17 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_paypal.e32_transactions`) = 6 AS 'E32 transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(100 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(40 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `account_id`, CAST(15 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `account_id`, CAST(30 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `account_id`, CAST(50 AS NUMERIC) AS `amount`, "Withdrawal" AS `transaction_type`
UNION ALL
SELECT CAST(6 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `account_id`, CAST(17 AS NUMERIC) AS `amount`, "Deposit" AS `transaction_type`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_paypal.e32_transactions` AS a GROUP BY 1
) AS 'E32 transactions: fixture contents';

-- E33 | Playtika
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_playtika.e33_game_reviews` AS
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-15' AS `review_date`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(4 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(5 AS INT64) AS `rating`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_playtika.e33_game_reviews`) = 5 AS 'E33 game_reviews: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-15' AS `review_date`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(4 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_playtika.e33_game_reviews` AS a GROUP BY 1
) AS 'E33 game_reviews: fixture contents';

-- E34 | Postmates
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_postmates.e34_postmates_orders` AS
SELECT CAST(1 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-01 00:00:00' AS `order_timestamp_utc`, CAST(20 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(11 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-02 00:00:00' AS `order_timestamp_utc`, CAST(60 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(2 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-03 00:00:00' AS `order_timestamp_utc`, CAST(10 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(3 AS INT64) AS `customer_id`, CAST(12 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-04 00:00:00' AS `order_timestamp_utc`, CAST(70 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_postmates.e34_postmates_orders`) = 4 AS 'E34 postmates_orders: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-01 00:00:00' AS `order_timestamp_utc`, CAST(20 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(11 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-02 00:00:00' AS `order_timestamp_utc`, CAST(60 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(2 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-03 00:00:00' AS `order_timestamp_utc`, CAST(10 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(3 AS INT64) AS `customer_id`, CAST(12 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-04 00:00:00' AS `order_timestamp_utc`, CAST(70 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_postmates.e34_postmates_orders` AS a GROUP BY 1
) AS 'E34 postmates_orders: fixture contents';

-- E35 | Robinhood
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_robinhood.e35_users` AS
SELECT CAST(1 AS INT64) AS `user_id`, "A" AS `city`, "a@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "A" AS `city`, "b@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "B" AS `city`, "c@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "C" AS `city`, "d@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "D" AS `city`, "e@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_robinhood.e35_users`) = 5 AS 'E35 users: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "A" AS `city`, "a@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "A" AS `city`, "b@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "B" AS `city`, "c@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "C" AS `city`, "d@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "D" AS `city`, "e@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_robinhood.e35_users` AS a GROUP BY 1
) AS 'E35 users: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_robinhood.e35_trades` AS
SELECT CAST(1 AS INT64) AS `order_id`, CAST(1 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(10 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(2 AS INT64) AS `order_id`, CAST(1 AS INT64) AS `user_id`, CAST(1 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(10 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(3 AS INT64) AS `order_id`, CAST(2 AS INT64) AS `user_id`, CAST(3 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(4 AS INT64) AS `order_id`, CAST(3 AS INT64) AS `user_id`, CAST(9 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(5 AS INT64) AS `order_id`, CAST(3 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(6 AS INT64) AS `order_id`, CAST(4 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(7 AS INT64) AS `order_id`, CAST(5 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Cancelled" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_robinhood.e35_trades`) = 7 AS 'E35 trades: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `order_id`, CAST(1 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(10 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(2 AS INT64) AS `order_id`, CAST(1 AS INT64) AS `user_id`, CAST(1 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(10 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(3 AS INT64) AS `order_id`, CAST(2 AS INT64) AS `user_id`, CAST(3 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(4 AS INT64) AS `order_id`, CAST(3 AS INT64) AS `user_id`, CAST(9 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-01 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(5 AS INT64) AS `order_id`, CAST(3 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(6 AS INT64) AS `order_id`, CAST(4 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Completed" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
UNION ALL
SELECT CAST(7 AS INT64) AS `order_id`, CAST(5 AS INT64) AS `user_id`, CAST(2 AS INT64) AS `quantity`, "Cancelled" AS `status`, TIMESTAMP '2022-02-02 00:00:00' AS `date`, CAST(20 AS NUMERIC) AS `price`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_robinhood.e35_trades` AS a GROUP BY 1
) AS 'E35 trades: fixture contents';

-- E36 | Shopify
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_shopify.e36_customers` AS
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `customer_name`, DATE '2024-01-01' AS `signup_date`, "IL" AS `country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `customer_name`, DATE '2024-02-01' AS `signup_date`, "US" AS `country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `customer_name`, DATE '2023-12-31' AS `signup_date`, "IL" AS `country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `customer_name`, DATE '2024-12-31' AS `signup_date`, "GB" AS `country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `customer_name`, DATE '2025-01-01' AS `signup_date`, "US" AS `country`
UNION ALL
SELECT CAST(6 AS INT64) AS `customer_id`, "Fox" AS `customer_name`, DATE '2024-03-01' AS `signup_date`, "IL" AS `country`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_shopify.e36_customers`) = 6 AS 'E36 customers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `customer_name`, DATE '2024-01-01' AS `signup_date`, "IL" AS `country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `customer_name`, DATE '2024-02-01' AS `signup_date`, "US" AS `country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `customer_name`, DATE '2023-12-31' AS `signup_date`, "IL" AS `country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `customer_name`, DATE '2024-12-31' AS `signup_date`, "GB" AS `country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `customer_name`, DATE '2025-01-01' AS `signup_date`, "US" AS `country`
UNION ALL
SELECT CAST(6 AS INT64) AS `customer_id`, "Fox" AS `customer_name`, DATE '2024-03-01' AS `signup_date`, "IL" AS `country`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_shopify.e36_customers` AS a GROUP BY 1
) AS 'E36 customers: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_shopify.e36_purchases` AS
SELECT CAST(1 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2025-01-01' AS `purchase_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2024-02-01' AS `purchase_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `purchase_id`, CAST(6 AS INT64) AS `customer_id`, DATE '2024-04-01' AS `purchase_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `purchase_id`, CAST(3 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `purchase_date`, CAST(50 AS NUMERIC) AS `amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_shopify.e36_purchases`) = 4 AS 'E36 purchases: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2025-01-01' AS `purchase_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2024-02-01' AS `purchase_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `purchase_id`, CAST(6 AS INT64) AS `customer_id`, DATE '2024-04-01' AS `purchase_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `purchase_id`, CAST(3 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `purchase_date`, CAST(50 AS NUMERIC) AS `amount`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_shopify.e36_purchases` AS a GROUP BY 1
) AS 'E36 purchases: fixture contents';

-- E37 | Taboola
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_taboola.e37_content_clicks` AS
SELECT CAST(1 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-08-01 00:00:00' AS `click_date`, CAST(10 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-08-15 00:00:00' AS `click_date`, CAST(30 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(20 AS INT64) AS `content_id`, TIMESTAMP '2022-08-31 23:59:59' AS `click_date`, CAST(15 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-07-31 23:59:59' AS `click_date`, CAST(80 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(5 AS INT64) AS `id`, CAST(20 AS INT64) AS `content_id`, TIMESTAMP '2021-08-01 00:00:00' AS `click_date`, CAST(100 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(6 AS INT64) AS `id`, CAST(30 AS INT64) AS `content_id`, TIMESTAMP '2022-09-01 00:00:00' AS `click_date`, CAST(100 AS INT64) AS `clicks`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_taboola.e37_content_clicks`) = 6 AS 'E37 content_clicks: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-08-01 00:00:00' AS `click_date`, CAST(10 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-08-15 00:00:00' AS `click_date`, CAST(30 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(20 AS INT64) AS `content_id`, TIMESTAMP '2022-08-31 23:59:59' AS `click_date`, CAST(15 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(10 AS INT64) AS `content_id`, TIMESTAMP '2022-07-31 23:59:59' AS `click_date`, CAST(80 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(5 AS INT64) AS `id`, CAST(20 AS INT64) AS `content_id`, TIMESTAMP '2021-08-01 00:00:00' AS `click_date`, CAST(100 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(6 AS INT64) AS `id`, CAST(30 AS INT64) AS `content_id`, TIMESTAMP '2022-09-01 00:00:00' AS `click_date`, CAST(100 AS INT64) AS `clicks`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_taboola.e37_content_clicks` AS a GROUP BY 1
) AS 'E37 content_clicks: fixture contents';

-- E38 | TikTok
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_tiktok.e38_users` AS
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `user_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `user_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `user_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `user_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_tiktok.e38_users`) = 4 AS 'E38 users: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `user_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `user_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `user_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `user_name`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_tiktok.e38_users` AS a GROUP BY 1
) AS 'E38 users: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_tiktok.e38_videos` AS
SELECT CAST(1 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(2 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(3 AS INT64) AS `video_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(4 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(5 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(50 AS INT64) AS `video_length_seconds`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_tiktok.e38_videos`) = 5 AS 'E38 videos: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(2 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(3 AS INT64) AS `video_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(4 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(5 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(50 AS INT64) AS `video_length_seconds`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_tiktok.e38_videos` AS a GROUP BY 1
) AS 'E38 videos: fixture contents';

-- E39 | Visa
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_visa.e39_transactions` AS
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(100 AS INT64) AS `transaction_amount`, "Apple Pay" AS `payment_method`
UNION ALL
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(200 AS INT64) AS `transaction_amount`, "apple pay" AS `payment_method`
UNION ALL
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(900 AS INT64) AS `transaction_amount`, "Chip" AS `payment_method`
UNION ALL
SELECT CAST(2 AS INT64) AS `merchant_id`, CAST(400 AS INT64) AS `transaction_amount`, "Samsung Pay" AS `payment_method`
UNION ALL
SELECT CAST(3 AS INT64) AS `merchant_id`, CAST(150 AS INT64) AS `transaction_amount`, "APPLE PAY" AS `payment_method`
UNION ALL
SELECT CAST(3 AS INT64) AS `merchant_id`, CAST(30 AS INT64) AS `transaction_amount`, "Chip" AS `payment_method`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_visa.e39_transactions`) = 6 AS 'E39 transactions: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(100 AS INT64) AS `transaction_amount`, "Apple Pay" AS `payment_method`
UNION ALL
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(200 AS INT64) AS `transaction_amount`, "apple pay" AS `payment_method`
UNION ALL
SELECT CAST(1 AS INT64) AS `merchant_id`, CAST(900 AS INT64) AS `transaction_amount`, "Chip" AS `payment_method`
UNION ALL
SELECT CAST(2 AS INT64) AS `merchant_id`, CAST(400 AS INT64) AS `transaction_amount`, "Samsung Pay" AS `payment_method`
UNION ALL
SELECT CAST(3 AS INT64) AS `merchant_id`, CAST(150 AS INT64) AS `transaction_amount`, "APPLE PAY" AS `payment_method`
UNION ALL
SELECT CAST(3 AS INT64) AS `merchant_id`, CAST(30 AS INT64) AS `transaction_amount`, "Chip" AS `payment_method`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_visa.e39_transactions` AS a GROUP BY 1
) AS 'E39 transactions: fixture contents';

-- E40 | Wix
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_wix.e40_reviews` AS
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-05' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-06' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-07' AS `review_date`, CAST(200 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-02-01' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-02-02' AS `review_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(6 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2023-01-01' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `rating`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_wix.e40_reviews`) = 6 AS 'E40 reviews: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-05' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-06' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-07' AS `review_date`, CAST(200 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-02-01' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-02-02' AS `review_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(6 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, DATE '2023-01-01' AS `review_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `rating`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_wix.e40_reviews` AS a GROUP BY 1
) AS 'E40 reviews: fixture contents';

-- E41 | Alibaba
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_alibaba.e41_items_per_order` AS
SELECT CAST(1 AS INT64) AS `item_count`, CAST(2 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(2 AS INT64) AS `item_count`, CAST(4 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(3 AS INT64) AS `item_count`, CAST(3 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(5 AS INT64) AS `item_count`, CAST(1 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(8 AS INT64) AS `item_count`, CAST(0 AS INT64) AS `order_occurrences`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_alibaba.e41_items_per_order`) = 5 AS 'E41 items_per_order: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `item_count`, CAST(2 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(2 AS INT64) AS `item_count`, CAST(4 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(3 AS INT64) AS `item_count`, CAST(3 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(5 AS INT64) AS `item_count`, CAST(1 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(8 AS INT64) AS `item_count`, CAST(0 AS INT64) AS `order_occurrences`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_alibaba.e41_items_per_order` AS a GROUP BY 1
) AS 'E41 items_per_order: fixture contents';

-- E42 | FAANG
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_faang.e42_employee` AS
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_faang.e42_employee`) = 5 AS 'E42 employee: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_faang.e42_employee` AS a GROUP BY 1
) AS 'E42 employee: fixture contents';

-- E43 | Facebook
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_facebook.e43_events` AS
SELECT CAST(1 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "other" AS `event_type`, TIMESTAMP '2022-01-03 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2021-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(2 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(2 AS INT64) AS `app_id`, "other" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(3 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-12-31 23:59:59' AS `timestamp`
UNION ALL
SELECT CAST(3 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2022-12-31 23:59:59' AS `timestamp`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_facebook.e43_events`) = 9 AS 'E43 events: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "other" AS `event_type`, TIMESTAMP '2022-01-03 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(1 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2021-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(2 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-01-01 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(2 AS INT64) AS `app_id`, "other" AS `event_type`, TIMESTAMP '2022-01-02 00:00:00' AS `timestamp`
UNION ALL
SELECT CAST(3 AS INT64) AS `app_id`, "impression" AS `event_type`, TIMESTAMP '2022-12-31 23:59:59' AS `timestamp`
UNION ALL
SELECT CAST(3 AS INT64) AS `app_id`, "click" AS `event_type`, TIMESTAMP '2022-12-31 23:59:59' AS `timestamp`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_facebook.e43_events` AS a GROUP BY 1
) AS 'E43 events: fixture contents';

-- E44 | Google
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_google.e44_ad_campaigns` AS
SELECT CAST(1 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(100 AS NUMERIC) AS `ad_spend`, CAST(200 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(2 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(300 AS NUMERIC) AS `ad_spend`, CAST(900 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(3 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(0 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(4 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(70 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(5 AS INT64) AS `campaign_id`, CAST(30 AS INT64) AS `advertiser_id`, CAST(0 AS NUMERIC) AS `ad_spend`, CAST(300 AS NUMERIC) AS `ad_revenue`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_google.e44_ad_campaigns`) = 5 AS 'E44 ad_campaigns: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(100 AS NUMERIC) AS `ad_spend`, CAST(200 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(2 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(300 AS NUMERIC) AS `ad_spend`, CAST(900 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(3 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(0 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(4 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(70 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(5 AS INT64) AS `campaign_id`, CAST(30 AS INT64) AS `advertiser_id`, CAST(0 AS NUMERIC) AS `ad_spend`, CAST(300 AS NUMERIC) AS `ad_revenue`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_google.e44_ad_campaigns` AS a GROUP BY 1
) AS 'E44 ad_campaigns: fixture contents';

-- E45 | LinkedIn
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_linkedin.e45_job_listings` AS
SELECT CAST(1 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(2 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(3 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Engineer" AS `title`, "B" AS `description`
UNION ALL
SELECT CAST(4 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Engineer" AS `title`, "B" AS `description`
UNION ALL
SELECT CAST(5 AS INT64) AS `job_id`, CAST(20 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(6 AS INT64) AS `job_id`, CAST(20 AS INT64) AS `company_id`, "Analyst" AS `title`, "C" AS `description`
UNION ALL
SELECT CAST(7 AS INT64) AS `job_id`, CAST(30 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(8 AS INT64) AS `job_id`, CAST(30 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(9 AS INT64) AS `job_id`, CAST(40 AS INT64) AS `company_id`, "Manager" AS `title`, "D" AS `description`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_linkedin.e45_job_listings`) = 9 AS 'E45 job_listings: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(2 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(3 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Engineer" AS `title`, "B" AS `description`
UNION ALL
SELECT CAST(4 AS INT64) AS `job_id`, CAST(10 AS INT64) AS `company_id`, "Engineer" AS `title`, "B" AS `description`
UNION ALL
SELECT CAST(5 AS INT64) AS `job_id`, CAST(20 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(6 AS INT64) AS `job_id`, CAST(20 AS INT64) AS `company_id`, "Analyst" AS `title`, "C" AS `description`
UNION ALL
SELECT CAST(7 AS INT64) AS `job_id`, CAST(30 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(8 AS INT64) AS `job_id`, CAST(30 AS INT64) AS `company_id`, "Analyst" AS `title`, "A" AS `description`
UNION ALL
SELECT CAST(9 AS INT64) AS `job_id`, CAST(40 AS INT64) AS `company_id`, "Manager" AS `title`, "D" AS `description`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_linkedin.e45_job_listings` AS a GROUP BY 1
) AS 'E45 job_listings: fixture contents';

-- E46 | Oracle
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_oracle.e46_deals` AS
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(40 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(50 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(300 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `deal_size`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_oracle.e46_deals`) = 6 AS 'E46 deals: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(40 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(50 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(300 AS INT64) AS `deal_size`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `deal_size`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_oracle.e46_deals` AS a GROUP BY 1
) AS 'E46 deals: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_oracle.e46_sales_quotas` AS
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `quota`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(250 AS INT64) AS `quota`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_oracle.e46_sales_quotas`) = 4 AS 'E46 sales_quotas: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `quota`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(250 AS INT64) AS `quota`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_oracle.e46_sales_quotas` AS a GROUP BY 1
) AS 'E46 sales_quotas: fixture contents';

-- E47 | Snowflake
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_snowflake.e47_marketing_touches` AS
SELECT CAST(1 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-04-01' AS `event_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "email" AS `event_type`, DATE '2022-04-02' AS `event_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `event_id`, CAST(2 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-03-31' AS `event_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `event_id`, CAST(3 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-05-01' AS `event_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `event_id`, CAST(2 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2021-04-01' AS `event_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_snowflake.e47_marketing_touches`) = 6 AS 'E47 marketing_touches: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-04-01' AS `event_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "email" AS `event_type`, DATE '2022-04-02' AS `event_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `event_id`, CAST(2 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `event_id`, CAST(1 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-03-31' AS `event_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `event_id`, CAST(3 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-05-01' AS `event_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `event_id`, CAST(2 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2021-04-01' AS `event_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_snowflake.e47_marketing_touches` AS a GROUP BY 1
) AS 'E47 marketing_touches: fixture contents';

-- E48 | TikTok
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_tiktok.e48_emails` AS
SELECT CAST(1 AS INT64) AS `email_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 23:55:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `email_id`, CAST(20 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `email_id`, CAST(30 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `email_id`, CAST(40 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 10:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `email_id`, CAST(50 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_tiktok.e48_emails`) = 5 AS 'E48 emails: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `email_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 23:55:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `email_id`, CAST(20 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `email_id`, CAST(30 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `email_id`, CAST(40 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 10:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `email_id`, CAST(50 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_tiktok.e48_emails` AS a GROUP BY 1
) AS 'E48 emails: fixture contents';
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_tiktok.e48_texts` AS
SELECT CAST(1 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, TIMESTAMP '2022-01-01 23:56:00' AS `action_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 00:05:00' AS `action_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 01:05:00' AS `action_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `text_id`, CAST(2 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-01 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `text_id`, CAST(2 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `text_id`, CAST(3 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-03 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `text_id`, CAST(4 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 10:00:00' AS `action_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_tiktok.e48_texts`) = 7 AS 'E48 texts: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, TIMESTAMP '2022-01-01 23:56:00' AS `action_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 00:05:00' AS `action_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `text_id`, CAST(1 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 01:05:00' AS `action_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `text_id`, CAST(2 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-01 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `text_id`, CAST(2 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `text_id`, CAST(3 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, TIMESTAMP '2022-01-03 12:00:00' AS `action_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `text_id`, CAST(4 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, TIMESTAMP '2022-01-02 10:00:00' AS `action_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_tiktok.e48_texts` AS a GROUP BY 1
) AS 'E48 texts: fixture contents';

-- E49 | Twitter
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_twitter.e49_tweets` AS
SELECT CAST(1 AS INT64) AS `tweet_id`, CAST(10 AS INT64) AS `user_id`, "a" AS `msg`, TIMESTAMP '2022-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `tweet_id`, CAST(10 AS INT64) AS `user_id`, "b" AS `msg`, TIMESTAMP '2022-01-02 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `tweet_id`, CAST(20 AS INT64) AS `user_id`, "c" AS `msg`, TIMESTAMP '2022-01-03 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `tweet_id`, CAST(30 AS INT64) AS `user_id`, "d" AS `msg`, TIMESTAMP '2022-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `tweet_id`, CAST(30 AS INT64) AS `user_id`, "e" AS `msg`, TIMESTAMP '2022-12-31 23:59:59' AS `tweet_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `tweet_id`, CAST(40 AS INT64) AS `user_id`, "f" AS `msg`, TIMESTAMP '2021-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `tweet_id`, CAST(20 AS INT64) AS `user_id`, "g" AS `msg`, TIMESTAMP '2023-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(8 AS INT64) AS `tweet_id`, CAST(50 AS INT64) AS `user_id`, "h" AS `msg`, TIMESTAMP '2022-05-01 00:00:00' AS `tweet_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_twitter.e49_tweets`) = 8 AS 'E49 tweets: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `tweet_id`, CAST(10 AS INT64) AS `user_id`, "a" AS `msg`, TIMESTAMP '2022-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `tweet_id`, CAST(10 AS INT64) AS `user_id`, "b" AS `msg`, TIMESTAMP '2022-01-02 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `tweet_id`, CAST(20 AS INT64) AS `user_id`, "c" AS `msg`, TIMESTAMP '2022-01-03 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `tweet_id`, CAST(30 AS INT64) AS `user_id`, "d" AS `msg`, TIMESTAMP '2022-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `tweet_id`, CAST(30 AS INT64) AS `user_id`, "e" AS `msg`, TIMESTAMP '2022-12-31 23:59:59' AS `tweet_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `tweet_id`, CAST(40 AS INT64) AS `user_id`, "f" AS `msg`, TIMESTAMP '2021-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(7 AS INT64) AS `tweet_id`, CAST(20 AS INT64) AS `user_id`, "g" AS `msg`, TIMESTAMP '2023-01-01 00:00:00' AS `tweet_date`
UNION ALL
SELECT CAST(8 AS INT64) AS `tweet_id`, CAST(50 AS INT64) AS `user_id`, "h" AS `msg`, TIMESTAMP '2022-05-01 00:00:00' AS `tweet_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_twitter.e49_tweets` AS a GROUP BY 1
) AS 'E49 tweets: fixture contents';

-- E50 | UnitedHealth
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_unitedhealth.e50_callers` AS
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "a" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(60 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "b" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(20 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "c" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-03 00:00:00' AS `call_date`, CAST(30 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(2 AS INT64) AS `policy_holder_id`, "d" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(50 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(2 AS INT64) AS `policy_holder_id`, "e" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(70 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "f" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(20 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "g" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(30 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "h" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-03 00:00:00' AS `call_date`, CAST(40 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "i" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-04 00:00:00' AS `call_date`, CAST(50 AS INT64) AS `call_duration_secs`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_unitedhealth.e50_callers`) = 9 AS 'E50 callers: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "a" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(60 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "b" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(20 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(1 AS INT64) AS `policy_holder_id`, "c" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-03 00:00:00' AS `call_date`, CAST(30 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(2 AS INT64) AS `policy_holder_id`, "d" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(50 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(2 AS INT64) AS `policy_holder_id`, "e" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(70 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "f" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-01 00:00:00' AS `call_date`, CAST(20 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "g" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-02 00:00:00' AS `call_date`, CAST(30 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "h" AS `case_id`, "claims" AS `call_category`, TIMESTAMP '2022-01-03 00:00:00' AS `call_date`, CAST(40 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(3 AS INT64) AS `policy_holder_id`, "i" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2022-01-04 00:00:00' AS `call_date`, CAST(50 AS INT64) AS `call_duration_secs`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_unitedhealth.e50_callers` AS a GROUP BY 1
) AS 'E50 callers: fixture contents';

-- E51 | Yelp
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_yelp.e51_reviews` AS
SELECT CAST(1 AS INT64) AS `business_id`, CAST(10 AS INT64) AS `review_id`, CAST(5 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `business_id`, CAST(11 AS INT64) AS `review_id`, CAST(4 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `business_id`, CAST(12 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `business_id`, CAST(13 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `business_id`, CAST(14 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_yelp.e51_reviews`) = 5 AS 'E51 reviews: row count';
ASSERT NOT EXISTS (
  SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `business_id`, CAST(10 AS INT64) AS `review_id`, CAST(5 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `business_id`, CAST(11 AS INT64) AS `review_id`, CAST(4 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `business_id`, CAST(12 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `business_id`, CAST(13 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `business_id`, CAST(14 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
  ) AS e GROUP BY 1
  EXCEPT DISTINCT
  SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_yelp.e51_reviews` AS a GROUP BY 1
) AS 'E51 reviews: fixture contents';
