-- COMPANY PRACTICE: isolated cross-level candidate, 2027-01-01
-- NOT active. Do not run against original practice_* datasets.
-- Excludes Bloomberg/2 and Payoneer/5 per user decision; Uber/7 is design only.
-- DDL + sample data; source-derived examples rekeyed by exercise cohort; original Easy fixtures retained.
-- Candidate schemas/seed data are NOT validated against all business outputs. Verify before using.
-- No CREATE OR REPLACE, DROP, DELETE, TRUNCATE or writes to current practice_* datasets.
-- BigQuery job location US. Each company gets one dataset in the candidate environment.

CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_cvs_health` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_google` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_payoneer` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_taboola` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_tesla` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_uber` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_wix` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_accenture` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_amazon` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_apple` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_ebay` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_faang` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_facebook` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_intuit` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_jpmorgan` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_nvidia` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_ny_times` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_paypal` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_playtika` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_postmates` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_robinhood` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_shopify` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_visa` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_alibaba` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_oracle` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_snowflake` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_twitter` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_unitedhealth` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_yelp` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_adobe` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_airbnb` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_bloomberg` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_credit_karma` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_doordash` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_etsy` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_ibm` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_lyft` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_mckinsey` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_netflix` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_pinterest` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_salesforce` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_snapchat` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_spotify` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_stripe` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_swiggy` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_verizon` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_walmart` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_wayfair` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_zillow` OPTIONS(location='US');
CREATE SCHEMA IF NOT EXISTS `sql-interview-518218.practice_v2_zomato` OPTIONS(location='US');

-- customers | existing Easy fixture + 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.customers` AS
SELECT `customer_id`, `user_name`, `user_email`, `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `user_name`, "ada@example.test" AS `user_email`, "Mozilla iPhone" AS `user_agent`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `user_name`, "ben@example.test" AS `user_email`, "Android" AS `user_agent`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `user_name`, "cia@example.test" AS `user_email`, "IPHONE Safari" AS `user_agent`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `user_name`, "dan@example.test" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `user_name`, "eli@example.test" AS `user_email`, "iPad" AS `user_agent`
)
UNION ALL
SELECT CAST(3200101 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "John" AS `first_name`, "Doe" AS `last_name`
UNION ALL
SELECT CAST(3200102 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "Jane" AS `first_name`, "Smith" AS `last_name`
UNION ALL
SELECT CAST(3200103 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "Mary" AS `first_name`, "White" AS `last_name`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `customer_id`, "John Doe" AS `user_name`, "johndoe@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `customer_id`, "Jane Smith" AS `user_name`, "janesmith@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `customer_id`, "James Brown" AS `user_name`, "jamesbrown@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.customers`) = 11 AS 'practice_v2_booking_com.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'user_name', 'user_email', 'user_agent', 'first_name', 'last_name')) = 6 AS 'practice_v2_booking_com.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `customer_id`, `user_name`, `user_email`, `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `user_name`, "ada@example.test" AS `user_email`, "Mozilla iPhone" AS `user_agent`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `user_name`, "ben@example.test" AS `user_email`, "Android" AS `user_agent`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `user_name`, "cia@example.test" AS `user_email`, "IPHONE Safari" AS `user_agent`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `user_name`, "dan@example.test" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `user_name`, "eli@example.test" AS `user_email`, "iPad" AS `user_agent`
)
UNION ALL
SELECT CAST(3200101 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "John" AS `first_name`, "Doe" AS `last_name`
UNION ALL
SELECT CAST(3200102 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "Jane" AS `first_name`, "Smith" AS `last_name`
UNION ALL
SELECT CAST(3200103 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `user_name`, CAST(NULL AS STRING) AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, "Mary" AS `first_name`, "White" AS `last_name`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `customer_id`, "John Doe" AS `user_name`, "johndoe@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `customer_id`, "Jane Smith" AS `user_name`, "janesmith@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `customer_id`, "James Brown" AS `user_name`, "jamesbrown@email.com" AS `user_email`, CAST(NULL AS STRING) AS `user_agent`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.customers` AS a GROUP BY 1
) AS 'practice_v2_booking_com.customers: seed contents';

-- pharmacy_sales | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_cvs_health.pharmacy_sales` AS
SELECT `product_id`, `units_sold`, `total_sales`, `cogs`, `manufacturer`, `drug` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_cvs_health.pharmacy_sales`) = 8 AS 'practice_v2_cvs_health.pharmacy_sales: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_cvs_health.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'pharmacy_sales' AND LOWER(column_name) IN ('product_id', 'units_sold', 'total_sales', 'cogs', 'manufacturer', 'drug')) = 6 AS 'practice_v2_cvs_health.pharmacy_sales: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `product_id`, `units_sold`, `total_sales`, `cogs`, `manufacturer`, `drug` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_cvs_health.pharmacy_sales` AS a GROUP BY 1
) AS 'practice_v2_cvs_health.pharmacy_sales: seed contents';

-- ads | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.ads` AS
SELECT `ad_id`, `name`, `status`, `impressions`, `last_updated` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.ads`) = 6 AS 'practice_v2_google.ads: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ads' AND LOWER(column_name) IN ('ad_id', 'name', 'status', 'impressions', 'last_updated')) = 5 AS 'practice_v2_google.ads: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `ad_id`, `name`, `status`, `impressions`, `last_updated` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.ads` AS a GROUP BY 1
) AS 'practice_v2_google.ads: seed contents';

-- user_profiles | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.user_profiles` AS
SELECT `user_id`, `first_name`, `last_name`, `skills` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "SQL, Python" AS `skills`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "Pythonista, SQL" AS `skills`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "PYTHON" AS `skills`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "Excel, R" AS `skills`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `skills`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.user_profiles`) = 5 AS 'practice_v2_linkedin.user_profiles: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_profiles' AND LOWER(column_name) IN ('user_id', 'first_name', 'last_name', 'skills')) = 4 AS 'practice_v2_linkedin.user_profiles: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `first_name`, `last_name`, `skills` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "SQL, Python" AS `skills`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "Pythonista, SQL" AS `skills`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "PYTHON" AS `skills`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "Excel, R" AS `skills`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `skills`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.user_profiles` AS a GROUP BY 1
) AS 'practice_v2_linkedin.user_profiles: seed contents';

-- sales | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.sales` AS
SELECT `sales_id`, `customer_id`, `product_id`, `product_type`, `sales_year`, `sales_region`, `units_sold` FROM (
SELECT CAST(1 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2016 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(10 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(2 AS INT64) AS `sales_id`, "C2" AS `customer_id`, "P2" AS `product_id`, "Hardware" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(50 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(3 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2015 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(30 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(4 AS INT64) AS `sales_id`, "C3" AS `customer_id`, "P2" AS `product_id`, "Software" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Europe" AS `sales_region`, CAST(40 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(5 AS INT64) AS `sales_id`, "C4" AS `customer_id`, "P3" AS `product_id`, "Software" AS `product_type`, CAST(2025 AS INT64) AS `sales_year`, "North America" AS `sales_region`, CAST(12 AS INT64) AS `units_sold`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.sales`) = 5 AS 'practice_v2_microsoft.sales: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'sales' AND LOWER(column_name) IN ('sales_id', 'customer_id', 'product_id', 'product_type', 'sales_year', 'sales_region', 'units_sold')) = 7 AS 'practice_v2_microsoft.sales: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `sales_id`, `customer_id`, `product_id`, `product_type`, `sales_year`, `sales_region`, `units_sold` FROM (
SELECT CAST(1 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2016 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(10 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(2 AS INT64) AS `sales_id`, "C2" AS `customer_id`, "P2" AS `product_id`, "Hardware" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(50 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(3 AS INT64) AS `sales_id`, "C1" AS `customer_id`, "P1" AS `product_id`, "Software" AS `product_type`, CAST(2015 AS INT64) AS `sales_year`, "Asia" AS `sales_region`, CAST(30 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(4 AS INT64) AS `sales_id`, "C3" AS `customer_id`, "P2" AS `product_id`, "Software" AS `product_type`, CAST(2024 AS INT64) AS `sales_year`, "Europe" AS `sales_region`, CAST(40 AS INT64) AS `units_sold`
UNION ALL
SELECT CAST(5 AS INT64) AS `sales_id`, "C4" AS `customer_id`, "P3" AS `product_id`, "Software" AS `product_type`, CAST(2025 AS INT64) AS `sales_year`, "North America" AS `sales_region`, CAST(12 AS INT64) AS `units_sold`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.sales` AS a GROUP BY 1
) AS 'practice_v2_microsoft.sales: seed contents';

-- employees | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.employees` AS
SELECT `emp_id`, `first_name`, `last_name`, `email`, `job_description` FROM (
SELECT CAST(1 AS INT64) AS `emp_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "AI Engineer" AS `job_description`
UNION ALL
SELECT CAST(2 AS INT64) AS `emp_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Manager" AS `job_description`
UNION ALL
SELECT CAST(3 AS INT64) AS `emp_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Analyst - ai" AS `job_description`
UNION ALL
SELECT CAST(4 AS INT64) AS `emp_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, "Data Engineer" AS `job_description`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.employees`) = 4 AS 'practice_v2_microsoft.employees: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employees' AND LOWER(column_name) IN ('emp_id', 'first_name', 'last_name', 'email', 'job_description')) = 5 AS 'practice_v2_microsoft.employees: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `emp_id`, `first_name`, `last_name`, `email`, `job_description` FROM (
SELECT CAST(1 AS INT64) AS `emp_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "AI Engineer" AS `job_description`
UNION ALL
SELECT CAST(2 AS INT64) AS `emp_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Manager" AS `job_description`
UNION ALL
SELECT CAST(3 AS INT64) AS `emp_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Analyst - ai" AS `job_description`
UNION ALL
SELECT CAST(4 AS INT64) AS `emp_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, "Data Engineer" AS `job_description`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.employees` AS a GROUP BY 1
) AS 'practice_v2_microsoft.employees: seed contents';

-- customers | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.customers` AS
SELECT `customer_id`, `first_name`, `last_name`, `email`, `company_name`, CAST(NULL AS STRING) AS `customer_name` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "TechWorks" AS `company_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Ltd" AS `company_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Biotech" AS `company_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, CAST(NULL AS STRING) AS `company_name`
)
UNION ALL
SELECT CAST(17001001 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "XYZ Corp" AS `company_name`, "John Doe" AS `customer_name`
UNION ALL
SELECT CAST(17001002 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "ABC Inc" AS `company_name`, "Jane Smith" AS `customer_name`
UNION ALL
SELECT CAST(17001003 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "DEF Ltd" AS `company_name`, "Jim Brown" AS `customer_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.customers`) = 7 AS 'practice_v2_monday_com.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'first_name', 'last_name', 'email', 'company_name', 'customer_name')) = 6 AS 'practice_v2_monday_com.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `customer_id`, `first_name`, `last_name`, `email`, `company_name`, CAST(NULL AS STRING) AS `customer_name` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@example.test" AS `email`, "TechWorks" AS `company_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@example.test" AS `email`, "Retail Ltd" AS `company_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@example.test" AS `email`, "Biotech" AS `company_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@example.test" AS `email`, CAST(NULL AS STRING) AS `company_name`
)
UNION ALL
SELECT CAST(17001001 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "XYZ Corp" AS `company_name`, "John Doe" AS `customer_name`
UNION ALL
SELECT CAST(17001002 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "ABC Inc" AS `company_name`, "Jane Smith" AS `customer_name`
UNION ALL
SELECT CAST(17001003 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "DEF Ltd" AS `company_name`, "Jim Brown" AS `customer_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.customers` AS a GROUP BY 1
) AS 'practice_v2_monday_com.customers: seed contents';

-- customers | existing Easy fixture + 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_payoneer.customers` AS
SELECT `customer_ID`, `First_name`, `Last_name`, `Email`, `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date` FROM (
SELECT CAST(1 AS INT64) AS `customer_ID`, "Ada" AS `First_name`, "Ray" AS `Last_name`, "a@gmail.com" AS `Email`, "Israel" AS `Country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_ID`, "Ben" AS `First_name`, "Fox" AS `Last_name`, "b@outlook.com" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_ID`, "Cia" AS `First_name`, "Kay" AS `Last_name`, "c@GMAIL.COM" AS `Email`, "UK" AS `Country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_ID`, "Dan" AS `First_name`, "Li" AS `Last_name`, "d@gmail.com.example" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_ID`, "Eli" AS `First_name`, "Wu" AS `Last_name`, CAST(NULL AS STRING) AS `Email`, "Israel" AS `Country`
)
UNION ALL
SELECT CAST(10000101 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user101@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000102 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user102@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000103 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user103@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000104 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user104@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10100001 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "johndoe@gmail.com" AS `Email`, "USA" AS `Country`, "John Doe" AS `customer_name`, DATE '2021-01-05' AS `registration_date`
UNION ALL
SELECT CAST(10100002 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "janesmith@gmail.com" AS `Email`, "CANADA" AS `Country`, "Jane Smith" AS `customer_name`, DATE '2022-06-08' AS `registration_date`
UNION ALL
SELECT CAST(10100003 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "helenbrown@gmail.com" AS `Email`, "UK" AS `Country`, "Helen Brown" AS `customer_name`, DATE '2021-11-10' AS `registration_date`
UNION ALL
SELECT CAST(10300123 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "john.doe@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "John Doe" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10300124 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "jane.doe@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "Jane Doe" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10300125 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "tom.smith@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "Tom Smith" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.customers`) = 15 AS 'practice_v2_payoneer.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'first_name', 'last_name', 'email', 'country', 'customer_name', 'registration_date')) = 7 AS 'practice_v2_payoneer.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `customer_ID`, `First_name`, `Last_name`, `Email`, `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date` FROM (
SELECT CAST(1 AS INT64) AS `customer_ID`, "Ada" AS `First_name`, "Ray" AS `Last_name`, "a@gmail.com" AS `Email`, "Israel" AS `Country`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_ID`, "Ben" AS `First_name`, "Fox" AS `Last_name`, "b@outlook.com" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_ID`, "Cia" AS `First_name`, "Kay" AS `Last_name`, "c@GMAIL.COM" AS `Email`, "UK" AS `Country`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_ID`, "Dan" AS `First_name`, "Li" AS `Last_name`, "d@gmail.com.example" AS `Email`, "USA" AS `Country`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_ID`, "Eli" AS `First_name`, "Wu" AS `Last_name`, CAST(NULL AS STRING) AS `Email`, "Israel" AS `Country`
)
UNION ALL
SELECT CAST(10000101 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user101@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000102 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user102@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000103 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user103@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10000104 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "user104@email.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, CAST(NULL AS STRING) AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10100001 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "johndoe@gmail.com" AS `Email`, "USA" AS `Country`, "John Doe" AS `customer_name`, DATE '2021-01-05' AS `registration_date`
UNION ALL
SELECT CAST(10100002 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "janesmith@gmail.com" AS `Email`, "CANADA" AS `Country`, "Jane Smith" AS `customer_name`, DATE '2022-06-08' AS `registration_date`
UNION ALL
SELECT CAST(10100003 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "helenbrown@gmail.com" AS `Email`, "UK" AS `Country`, "Helen Brown" AS `customer_name`, DATE '2021-11-10' AS `registration_date`
UNION ALL
SELECT CAST(10300123 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "john.doe@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "John Doe" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10300124 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "jane.doe@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "Jane Doe" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
UNION ALL
SELECT CAST(10300125 AS INT64) AS `customer_ID`, CAST(NULL AS STRING) AS `First_name`, CAST(NULL AS STRING) AS `Last_name`, "tom.smith@gmail.com" AS `Email`, CAST(NULL AS STRING) AS `Country`, "Tom Smith" AS `customer_name`, CAST(NULL AS DATE) AS `registration_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.customers` AS a GROUP BY 1
) AS 'practice_v2_payoneer.customers: seed contents';

-- clients | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_taboola.clients` AS
SELECT `client_id`, `name`, `city` FROM (
SELECT CAST(1 AS INT64) AS `client_id`, "Ada Ray" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(2 AS INT64) AS `client_id`, "Ben Fox" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(3 AS INT64) AS `client_id`, "Avi Kay" AS `name`, "Boston" AS `city`
UNION ALL
SELECT CAST(4 AS INT64) AS `client_id`, "Amir Li" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(5 AS INT64) AS `client_id`, "Cia Wu" AS `name`, "Boston" AS `city`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.clients`) = 5 AS 'practice_v2_taboola.clients: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'clients' AND LOWER(column_name) IN ('client_id', 'name', 'city')) = 3 AS 'practice_v2_taboola.clients: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `client_id`, `name`, `city` FROM (
SELECT CAST(1 AS INT64) AS `client_id`, "Ada Ray" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(2 AS INT64) AS `client_id`, "Ben Fox" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(3 AS INT64) AS `client_id`, "Avi Kay" AS `name`, "Boston" AS `city`
UNION ALL
SELECT CAST(4 AS INT64) AS `client_id`, "Amir Li" AS `name`, "New York" AS `city`
UNION ALL
SELECT CAST(5 AS INT64) AS `client_id`, "Cia Wu" AS `name`, "Boston" AS `city`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.clients` AS a GROUP BY 1
) AS 'practice_v2_taboola.clients: seed contents';

-- parts_assembly | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tesla.parts_assembly` AS
SELECT `part`, `finish_date`, `assembly_step` FROM (
SELECT "wheel" AS `part`, TIMESTAMP '2024-01-01 12:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "wheel" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(2 AS INT64) AS `assembly_step`
UNION ALL
SELECT "seat" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "door" AS `part`, TIMESTAMP '2024-01-02 09:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tesla.parts_assembly`) = 4 AS 'practice_v2_tesla.parts_assembly: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tesla.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'parts_assembly' AND LOWER(column_name) IN ('part', 'finish_date', 'assembly_step')) = 3 AS 'practice_v2_tesla.parts_assembly: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `part`, `finish_date`, `assembly_step` FROM (
SELECT "wheel" AS `part`, TIMESTAMP '2024-01-01 12:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "wheel" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(2 AS INT64) AS `assembly_step`
UNION ALL
SELECT "seat" AS `part`, CAST(NULL AS TIMESTAMP) AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
UNION ALL
SELECT "door" AS `part`, TIMESTAMP '2024-01-02 09:00:00' AS `finish_date`, CAST(1 AS INT64) AS `assembly_step`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tesla.parts_assembly` AS a GROUP BY 1
) AS 'practice_v2_tesla.parts_assembly: seed contents';

-- users | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.users` AS
SELECT `user_id`, `full_name`, `registration_date`, `email` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada Ray" AS `full_name`, DATE '2024-01-01' AS `registration_date`, "ada@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben Fox" AS `full_name`, DATE '2024-02-01' AS `registration_date`, "ben@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia Kay" AS `full_name`, DATE '2024-02-02' AS `registration_date`, "cia@gmail.com" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan Li" AS `full_name`, DATE '2024-03-01' AS `registration_date`, "dan@gmail.com.example" AS `email`
)
UNION ALL
SELECT CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS STRING) AS `full_name`, DATE '2022-08-15' AS `registration_date`, CAST(NULL AS STRING) AS `email`
UNION ALL
SELECT CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS STRING) AS `full_name`, DATE '2022-08-21' AS `registration_date`, CAST(NULL AS STRING) AS `email`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.users`) = 6 AS 'practice_v2_uber.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'full_name', 'registration_date', 'email')) = 4 AS 'practice_v2_uber.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `full_name`, `registration_date`, `email` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada Ray" AS `full_name`, DATE '2024-01-01' AS `registration_date`, "ada@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben Fox" AS `full_name`, DATE '2024-02-01' AS `registration_date`, "ben@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia Kay" AS `full_name`, DATE '2024-02-02' AS `registration_date`, "cia@gmail.com" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan Li" AS `full_name`, DATE '2024-03-01' AS `registration_date`, "dan@gmail.com.example" AS `email`
)
UNION ALL
SELECT CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS STRING) AS `full_name`, DATE '2022-08-15' AS `registration_date`, CAST(NULL AS STRING) AS `email`
UNION ALL
SELECT CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS STRING) AS `full_name`, DATE '2022-08-21' AS `registration_date`, CAST(NULL AS STRING) AS `email`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.users` AS a GROUP BY 1
) AS 'practice_v2_uber.users: seed contents';

-- customers | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.customers` AS
SELECT `customer_id`, `first_name`, `last_name`, `email`, CAST(NULL AS STRING) AS `full_name`, CAST(NULL AS STRING) AS `date_registered` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@GMAIL.COM" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@gmail.com.example" AS `email`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `email`
)
UNION ALL
SELECT CAST(16001001 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Alice" AS `full_name`, "06/08/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001002 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Bob" AS `full_name`, "06/10/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001003 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Charlie" AS `full_name`, "06/18/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001004 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Dave" AS `full_name`, "07/26/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001005 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Eve" AS `full_name`, "07/05/2021" AS `date_registered`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.customers`) = 10 AS 'practice_v2_wix.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'first_name', 'last_name', 'email', 'full_name', 'date_registered')) = 6 AS 'practice_v2_wix.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `customer_id`, `first_name`, `last_name`, `email`, CAST(NULL AS STRING) AS `full_name`, CAST(NULL AS STRING) AS `date_registered` FROM (
SELECT CAST(1 AS INT64) AS `customer_id`, "Ada" AS `first_name`, "Ray" AS `last_name`, "a@gmail.com" AS `email`
UNION ALL
SELECT CAST(2 AS INT64) AS `customer_id`, "Ben" AS `first_name`, "Fox" AS `last_name`, "b@outlook.com" AS `email`
UNION ALL
SELECT CAST(3 AS INT64) AS `customer_id`, "Cia" AS `first_name`, "Kay" AS `last_name`, "c@GMAIL.COM" AS `email`
UNION ALL
SELECT CAST(4 AS INT64) AS `customer_id`, "Dan" AS `first_name`, "Li" AS `last_name`, "d@gmail.com.example" AS `email`
UNION ALL
SELECT CAST(5 AS INT64) AS `customer_id`, "Eli" AS `first_name`, "Wu" AS `last_name`, CAST(NULL AS STRING) AS `email`
)
UNION ALL
SELECT CAST(16001001 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Alice" AS `full_name`, "06/08/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001002 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Bob" AS `full_name`, "06/10/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001003 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Charlie" AS `full_name`, "06/18/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001004 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Dave" AS `full_name`, "07/26/2021" AS `date_registered`
UNION ALL
SELECT CAST(16001005 AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `first_name`, CAST(NULL AS STRING) AS `last_name`, CAST(NULL AS STRING) AS `email`, "Eve" AS `full_name`, "07/05/2021" AS `date_registered`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.customers` AS a GROUP BY 1
) AS 'practice_v2_wix.customers: seed contents';

-- projects | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.projects` AS
SELECT `project_id`, `year`, `project_name`, `cost`, `start_date`, `end_date` FROM (
SELECT CAST(1 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`, DATE '2021-01-01' AS `start_date`, DATE '2021-01-11' AS `end_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Beta" AS `project_name`, CAST(300 AS NUMERIC) AS `cost`, DATE '2021-02-01' AS `start_date`, DATE '2021-02-21' AS `end_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(500 AS NUMERIC) AS `cost`, DATE '2022-03-15' AS `start_date`, DATE '2022-03-15' AS `end_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Delta" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`, DATE '2022-12-20' AS `start_date`, DATE '2023-01-09' AS `end_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Epsilon" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`, DATE '2023-01-01' AS `start_date`, DATE '2023-01-11' AS `end_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Zeta" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`, DATE '2023-02-01' AS `start_date`, DATE '2023-02-16' AS `end_date`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.projects`) = 6 AS 'practice_v2_accenture.projects: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'projects' AND LOWER(column_name) IN ('project_id', 'year', 'project_name', 'cost', 'start_date', 'end_date')) = 6 AS 'practice_v2_accenture.projects: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `project_id`, `year`, `project_name`, `cost`, `start_date`, `end_date` FROM (
SELECT CAST(1 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`, DATE '2021-01-01' AS `start_date`, DATE '2021-01-11' AS `end_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `project_id`, CAST(2021 AS INT64) AS `year`, "Beta" AS `project_name`, CAST(300 AS NUMERIC) AS `cost`, DATE '2021-02-01' AS `start_date`, DATE '2021-02-21' AS `end_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Alpha" AS `project_name`, CAST(500 AS NUMERIC) AS `cost`, DATE '2022-03-15' AS `start_date`, DATE '2022-03-15' AS `end_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `project_id`, CAST(2022 AS INT64) AS `year`, "Delta" AS `project_name`, CAST(100 AS NUMERIC) AS `cost`, DATE '2022-12-20' AS `start_date`, DATE '2023-01-09' AS `end_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Epsilon" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`, DATE '2023-01-01' AS `start_date`, DATE '2023-01-11' AS `end_date`
UNION ALL
SELECT CAST(6 AS INT64) AS `project_id`, CAST(2023 AS INT64) AS `year`, "Zeta" AS `project_name`, CAST(70 AS NUMERIC) AS `cost`, DATE '2023-02-01' AS `start_date`, DATE '2023-02-16' AS `end_date`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.projects` AS a GROUP BY 1
) AS 'practice_v2_accenture.projects: seed contents';

-- reviews | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.reviews` AS
SELECT `review_id`, `user_id`, `submit_date`, `product_id`, `stars` FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(12 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-07-30 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `stars`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.reviews`) = 5 AS 'practice_v2_amazon.reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'reviews' AND LOWER(column_name) IN ('review_id', 'user_id', 'submit_date', 'product_id', 'stars')) = 5 AS 'practice_v2_amazon.reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `review_id`, `user_id`, `submit_date`, `product_id`, `stars` FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-06-20 00:00:00' AS `submit_date`, CAST(200 AS INT64) AS `product_id`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(12 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(11 AS INT64) AS `user_id`, TIMESTAMP '2022-07-30 00:00:00' AS `submit_date`, CAST(100 AS INT64) AS `product_id`, CAST(4 AS INT64) AS `stars`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.reviews` AS a GROUP BY 1
) AS 'practice_v2_amazon.reviews: seed contents';

-- transactions | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.transactions` AS
SELECT `transaction_id`, `customer_id`, `purchase_amount`, CAST(NULL AS TIMESTAMP) AS `transaction_date` FROM (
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
)
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800001 AS INT64) AS `customer_id`, CAST(9.99 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800001 AS INT64) AS `customer_id`, CAST(55 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-17 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(149.5 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-05 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(4.89 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-06 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(34 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-07 10:00:00' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.transactions`) = 11 AS 'practice_v2_amazon.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'customer_id', 'purchase_amount', 'transaction_date')) = 4 AS 'practice_v2_amazon.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `transaction_id`, `customer_id`, `purchase_amount`, CAST(NULL AS TIMESTAMP) AS `transaction_date` FROM (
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
)
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800001 AS INT64) AS `customer_id`, CAST(9.99 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800001 AS INT64) AS `customer_id`, CAST(55 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-17 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(149.5 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-05 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(4.89 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-06 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(1800002 AS INT64) AS `customer_id`, CAST(34 AS NUMERIC) AS `purchase_amount`, TIMESTAMP '2022-08-07 10:00:00' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.transactions` AS a GROUP BY 1
) AS 'practice_v2_amazon.transactions: seed contents';

-- trade_in_transactions | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_apple.trade_in_transactions` AS
SELECT `transaction_id`, `model_id`, `store_id`, `transaction_date` FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-01' AS `transaction_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.trade_in_transactions`) = 5 AS 'practice_v2_apple.trade_in_transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'trade_in_transactions' AND LOWER(column_name) IN ('transaction_id', 'model_id', 'store_id', 'transaction_date')) = 4 AS 'practice_v2_apple.trade_in_transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `transaction_id`, `model_id`, `store_id`, `transaction_date` FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-01' AS `transaction_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(10 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(1 AS INT64) AS `store_id`, DATE '2022-01-02' AS `transaction_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(20 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `transaction_id`, CAST(30 AS INT64) AS `model_id`, CAST(2 AS INT64) AS `store_id`, DATE '2022-01-03' AS `transaction_date`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_apple.trade_in_transactions` AS a GROUP BY 1
) AS 'practice_v2_apple.trade_in_transactions: seed contents';

-- trade_in_models | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_apple.trade_in_models` AS
SELECT `model_id`, `model_name`, `payout_amount` FROM (
SELECT CAST(10 AS INT64) AS `model_id`, "Model A" AS `model_name`, CAST(200 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(20 AS INT64) AS `model_id`, "Model B" AS `model_name`, CAST(300 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(30 AS INT64) AS `model_id`, "Model C" AS `model_name`, CAST(100 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(40 AS INT64) AS `model_id`, "Model D" AS `model_name`, CAST(400 AS INT64) AS `payout_amount`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.trade_in_models`) = 4 AS 'practice_v2_apple.trade_in_models: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'trade_in_models' AND LOWER(column_name) IN ('model_id', 'model_name', 'payout_amount')) = 3 AS 'practice_v2_apple.trade_in_models: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `model_id`, `model_name`, `payout_amount` FROM (
SELECT CAST(10 AS INT64) AS `model_id`, "Model A" AS `model_name`, CAST(200 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(20 AS INT64) AS `model_id`, "Model B" AS `model_name`, CAST(300 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(30 AS INT64) AS `model_id`, "Model C" AS `model_name`, CAST(100 AS INT64) AS `payout_amount`
UNION ALL
SELECT CAST(40 AS INT64) AS `model_id`, "Model D" AS `model_name`, CAST(400 AS INT64) AS `payout_amount`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_apple.trade_in_models` AS a GROUP BY 1
) AS 'practice_v2_apple.trade_in_models: seed contents';

-- hotel_reviews | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.hotel_reviews` AS
SELECT `hotel_id`, `user_id`, `submit_date`, `stars` FROM (
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(11 AS INT64) AS `user_id`, DATE '2022-01-20' AS `submit_date`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(12 AS INT64) AS `user_id`, DATE '2022-02-01' AS `submit_date`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(13 AS INT64) AS `user_id`, DATE '2023-01-01' AS `submit_date`, CAST(4 AS INT64) AS `stars`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.hotel_reviews`) = 5 AS 'practice_v2_booking_com.hotel_reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'hotel_reviews' AND LOWER(column_name) IN ('hotel_id', 'user_id', 'submit_date', 'stars')) = 4 AS 'practice_v2_booking_com.hotel_reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `hotel_id`, `user_id`, `submit_date`, `stars` FROM (
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(5 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(11 AS INT64) AS `user_id`, DATE '2022-01-20' AS `submit_date`, CAST(3 AS INT64) AS `stars`
UNION ALL
SELECT CAST(2 AS INT64) AS `hotel_id`, CAST(10 AS INT64) AS `user_id`, DATE '2022-01-05' AS `submit_date`, CAST(2 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(12 AS INT64) AS `user_id`, DATE '2022-02-01' AS `submit_date`, CAST(1 AS INT64) AS `stars`
UNION ALL
SELECT CAST(1 AS INT64) AS `hotel_id`, CAST(13 AS INT64) AS `user_id`, DATE '2023-01-01' AS `submit_date`, CAST(4 AS INT64) AS `stars`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.hotel_reviews` AS a GROUP BY 1
) AS 'practice_v2_booking_com.hotel_reviews: seed contents';

-- transactions | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_ebay.transactions` AS
SELECT `transaction_id`, `product_id`, `user_id`, `spend` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ebay.transactions`) = 8 AS 'practice_v2_ebay.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ebay.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'product_id', 'user_id', 'spend')) = 4 AS 'practice_v2_ebay.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `transaction_id`, `product_id`, `user_id`, `spend` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_ebay.transactions` AS a GROUP BY 1
) AS 'practice_v2_ebay.transactions: seed contents';

-- employees | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_faang.employees` AS
SELECT `employee_id`, `name`, `salary`, `department_id`, `manager_id` FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(3000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(2 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(6 AS INT64) AS `employee_id`, "Fox" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(99 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(7 AS INT64) AS `employee_id`, "Gia" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(3 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(8 AS INT64) AS `employee_id`, "Hal" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(3 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_faang.employees`) = 8 AS 'practice_v2_faang.employees: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_faang.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employees' AND LOWER(column_name) IN ('employee_id', 'name', 'salary', 'department_id', 'manager_id')) = 5 AS 'practice_v2_faang.employees: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `employee_id`, `name`, `salary`, `department_id`, `manager_id` FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, "Ada" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, "Ben" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, "Cia" AS `name`, CAST(5500 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, "Dan" AS `name`, CAST(5000 AS INT64) AS `salary`, CAST(1 AS INT64) AS `department_id`, CAST(1 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `employee_id`, "Eli" AS `name`, CAST(3000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(2 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(6 AS INT64) AS `employee_id`, "Fox" AS `name`, CAST(4000 AS INT64) AS `salary`, CAST(2 AS INT64) AS `department_id`, CAST(99 AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(7 AS INT64) AS `employee_id`, "Gia" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(3 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
UNION ALL
SELECT CAST(8 AS INT64) AS `employee_id`, "Hal" AS `name`, CAST(7000 AS INT64) AS `salary`, CAST(3 AS INT64) AS `department_id`, CAST(NULL AS INT64) AS `manager_id`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_faang.employees` AS a GROUP BY 1
) AS 'practice_v2_faang.employees: seed contents';

-- pages | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.pages` AS
SELECT `page_id`, `page_name` FROM (
SELECT CAST(10 AS INT64) AS `page_id`, "A" AS `page_name`
UNION ALL
SELECT CAST(20 AS INT64) AS `page_id`, "B" AS `page_name`
UNION ALL
SELECT CAST(30 AS INT64) AS `page_id`, "C" AS `page_name`
UNION ALL
SELECT CAST(40 AS INT64) AS `page_id`, "D" AS `page_name`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.pages`) = 4 AS 'practice_v2_facebook.pages: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'pages' AND LOWER(column_name) IN ('page_id', 'page_name')) = 2 AS 'practice_v2_facebook.pages: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `page_id`, `page_name` FROM (
SELECT CAST(10 AS INT64) AS `page_id`, "A" AS `page_name`
UNION ALL
SELECT CAST(20 AS INT64) AS `page_id`, "B" AS `page_name`
UNION ALL
SELECT CAST(30 AS INT64) AS `page_id`, "C" AS `page_name`
UNION ALL
SELECT CAST(40 AS INT64) AS `page_id`, "D" AS `page_name`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.pages` AS a GROUP BY 1
) AS 'practice_v2_facebook.pages: seed contents';

-- page_likes | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.page_likes` AS
SELECT `user_id`, `page_id`, `liked_date` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-01' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-02' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(30 AS INT64) AS `page_id`, DATE '2022-01-03' AS `liked_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, CAST(99 AS INT64) AS `page_id`, DATE '2022-01-04' AS `liked_date`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.page_likes`) = 4 AS 'practice_v2_facebook.page_likes: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'page_likes' AND LOWER(column_name) IN ('user_id', 'page_id', 'liked_date')) = 3 AS 'practice_v2_facebook.page_likes: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `page_id`, `liked_date` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-01' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `page_id`, DATE '2022-01-02' AS `liked_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, CAST(30 AS INT64) AS `page_id`, DATE '2022-01-03' AS `liked_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, CAST(99 AS INT64) AS `page_id`, DATE '2022-01-04' AS `liked_date`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.page_likes` AS a GROUP BY 1
) AS 'practice_v2_facebook.page_likes: seed contents';

-- posts | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.posts` AS
SELECT `user_id`, `post_id`, `post_content`, `post_date` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.posts`) = 7 AS 'practice_v2_facebook.posts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'posts' AND LOWER(column_name) IN ('user_id', 'post_id', 'post_content', 'post_date')) = 4 AS 'practice_v2_facebook.posts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `post_id`, `post_content`, `post_date` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.posts` AS a GROUP BY 1
) AS 'practice_v2_facebook.posts: seed contents';

-- tax_filings | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_intuit.tax_filings` AS
SELECT `filing_id`, `user_id`, `filing_date`, `product` FROM (
SELECT CAST(1 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(2 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Desktop" AS `product`
UNION ALL
SELECT CAST(3 AS INT64) AS `filing_id`, "U2" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(4 AS INT64) AS `filing_id`, "U3" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`
UNION ALL
SELECT CAST(5 AS INT64) AS `filing_id`, "U4" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "Other" AS `product`
)
UNION ALL
SELECT CAST(7000001 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2019-04-14 00:00:00' AS `filing_date`, "TurboTax Desktop 2019" AS `product`
UNION ALL
SELECT CAST(7000002 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2020-04-15 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(7000003 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2021-04-15 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000004 AS INT64) AS `filing_id`, "7000002" AS `user_id`, TIMESTAMP '2020-04-07 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000005 AS INT64) AS `filing_id`, "7000002" AS `user_id`, TIMESTAMP '2021-04-10 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000006 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2020-04-07 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000007 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2021-04-15 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000008 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2022-03-11 00:00:00' AS `filing_date`, "QuickBooks Desktop Pro" AS `product`
UNION ALL
SELECT CAST(7000009 AS INT64) AS `filing_id`, "7000004" AS `user_id`, TIMESTAMP '2022-04-15 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_intuit.tax_filings`) = 14 AS 'practice_v2_intuit.tax_filings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_intuit.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'tax_filings' AND LOWER(column_name) IN ('filing_id', 'user_id', 'filing_date', 'product')) = 4 AS 'practice_v2_intuit.tax_filings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `filing_id`, `user_id`, `filing_date`, `product` FROM (
SELECT CAST(1 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(2 AS INT64) AS `filing_id`, "U1" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Desktop" AS `product`
UNION ALL
SELECT CAST(3 AS INT64) AS `filing_id`, "U2" AS `user_id`, TIMESTAMP '2020-04-01 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(4 AS INT64) AS `filing_id`, "U3" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`
UNION ALL
SELECT CAST(5 AS INT64) AS `filing_id`, "U4" AS `user_id`, TIMESTAMP '2021-04-01 00:00:00' AS `filing_date`, "Other" AS `product`
)
UNION ALL
SELECT CAST(7000001 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2019-04-14 00:00:00' AS `filing_date`, "TurboTax Desktop 2019" AS `product`
UNION ALL
SELECT CAST(7000002 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2020-04-15 00:00:00' AS `filing_date`, "TurboTax Deluxe" AS `product`
UNION ALL
SELECT CAST(7000003 AS INT64) AS `filing_id`, "7000001" AS `user_id`, TIMESTAMP '2021-04-15 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000004 AS INT64) AS `filing_id`, "7000002" AS `user_id`, TIMESTAMP '2020-04-07 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000005 AS INT64) AS `filing_id`, "7000002" AS `user_id`, TIMESTAMP '2021-04-10 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000006 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2020-04-07 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000007 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2021-04-15 00:00:00' AS `filing_date`, "TurboTax Online" AS `product`
UNION ALL
SELECT CAST(7000008 AS INT64) AS `filing_id`, "7000003" AS `user_id`, TIMESTAMP '2022-03-11 00:00:00' AS `filing_date`, "QuickBooks Desktop Pro" AS `product`
UNION ALL
SELECT CAST(7000009 AS INT64) AS `filing_id`, "7000004" AS `user_id`, TIMESTAMP '2022-04-15 00:00:00' AS `filing_date`, "QuickBooks Online" AS `product`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_intuit.tax_filings` AS a GROUP BY 1
) AS 'practice_v2_intuit.tax_filings: seed contents';

-- monthly_cards_issued | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_jpmorgan.monthly_cards_issued` AS
SELECT `card_name`, `issued_amount`, `issue_month`, `issue_year` FROM (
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
)
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(170000 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(175000 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(180000 AS INT64) AS `issued_amount`, CAST(3 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Freedom Flex" AS `card_name`, CAST(65000 AS INT64) AS `issued_amount`, CAST(3 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Freedom Flex" AS `card_name`, CAST(70000 AS INT64) AS `issued_amount`, CAST(4 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_jpmorgan.monthly_cards_issued`) = 11 AS 'practice_v2_jpmorgan.monthly_cards_issued: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_jpmorgan.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'monthly_cards_issued' AND LOWER(column_name) IN ('card_name', 'issued_amount', 'issue_month', 'issue_year')) = 4 AS 'practice_v2_jpmorgan.monthly_cards_issued: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `card_name`, `issued_amount`, `issue_month`, `issue_year` FROM (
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
)
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(170000 AS INT64) AS `issued_amount`, CAST(1 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(175000 AS INT64) AS `issued_amount`, CAST(2 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Sapphire Reserve" AS `card_name`, CAST(180000 AS INT64) AS `issued_amount`, CAST(3 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Freedom Flex" AS `card_name`, CAST(65000 AS INT64) AS `issued_amount`, CAST(3 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
UNION ALL
SELECT "Chase Freedom Flex" AS `card_name`, CAST(70000 AS INT64) AS `issued_amount`, CAST(4 AS INT64) AS `issue_month`, CAST(2021 AS INT64) AS `issue_year`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_jpmorgan.monthly_cards_issued` AS a GROUP BY 1
) AS 'practice_v2_jpmorgan.monthly_cards_issued: seed contents';

-- candidates | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.candidates` AS
SELECT `candidate_id`, `skill` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.candidates`) = 10 AS 'practice_v2_linkedin.candidates: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'candidates' AND LOWER(column_name) IN ('candidate_id', 'skill')) = 2 AS 'practice_v2_linkedin.candidates: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `candidate_id`, `skill` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.candidates` AS a GROUP BY 1
) AS 'practice_v2_linkedin.candidates: seed contents';

-- personal_profiles | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.personal_profiles` AS
SELECT `profile_id`, `name`, `followers`, `employer_id` FROM (
SELECT CAST(1 AS INT64) AS `profile_id`, "Ada" AS `name`, CAST(100 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `profile_id`, "Ben" AS `name`, CAST(50 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `profile_id`, "Cia" AS `name`, CAST(60 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `profile_id`, "Dan" AS `name`, CAST(120 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `profile_id`, "Eli" AS `name`, CAST(500 AS INT64) AS `followers`, CAST(99 AS INT64) AS `employer_id`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.personal_profiles`) = 5 AS 'practice_v2_linkedin.personal_profiles: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'personal_profiles' AND LOWER(column_name) IN ('profile_id', 'name', 'followers', 'employer_id')) = 4 AS 'practice_v2_linkedin.personal_profiles: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `profile_id`, `name`, `followers`, `employer_id` FROM (
SELECT CAST(1 AS INT64) AS `profile_id`, "Ada" AS `name`, CAST(100 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `profile_id`, "Ben" AS `name`, CAST(50 AS INT64) AS `followers`, CAST(10 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `profile_id`, "Cia" AS `name`, CAST(60 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `profile_id`, "Dan" AS `name`, CAST(120 AS INT64) AS `followers`, CAST(20 AS INT64) AS `employer_id`
UNION ALL
SELECT CAST(5 AS INT64) AS `profile_id`, "Eli" AS `name`, CAST(500 AS INT64) AS `followers`, CAST(99 AS INT64) AS `employer_id`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.personal_profiles` AS a GROUP BY 1
) AS 'practice_v2_linkedin.personal_profiles: seed contents';

-- company_pages | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.company_pages` AS
SELECT `company_id`, `name`, `followers`, CAST(NULL AS INT64) AS `personal_profile_id` FROM (
SELECT CAST(10 AS INT64) AS `company_id`, "A" AS `name`, CAST(50 AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, "B" AS `name`, CAST(60 AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, "C" AS `name`, CAST(80 AS INT64) AS `followers`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.company_pages`) = 3 AS 'practice_v2_linkedin.company_pages: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'company_pages' AND LOWER(column_name) IN ('company_id', 'name', 'followers', 'personal_profile_id')) = 4 AS 'practice_v2_linkedin.company_pages: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `company_id`, `name`, `followers`, CAST(NULL AS INT64) AS `personal_profile_id` FROM (
SELECT CAST(10 AS INT64) AS `company_id`, "A" AS `name`, CAST(50 AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, "B" AS `name`, CAST(60 AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, "C" AS `name`, CAST(80 AS INT64) AS `followers`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.company_pages` AS a GROUP BY 1
) AS 'practice_v2_linkedin.company_pages: seed contents';

-- messages | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.messages` AS
SELECT `message_id`, `sender_id`, `receiver_id`, `content`, `sent_date` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.messages`) = 8 AS 'practice_v2_microsoft.messages: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'messages' AND LOWER(column_name) IN ('message_id', 'sender_id', 'receiver_id', 'content', 'sent_date')) = 5 AS 'practice_v2_microsoft.messages: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `message_id`, `sender_id`, `receiver_id`, `content`, `sent_date` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.messages` AS a GROUP BY 1
) AS 'practice_v2_microsoft.messages: seed contents';

-- products | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_nvidia.products` AS
SELECT `product_id`, `product_name`, `product_line` FROM (
SELECT CAST(1 AS INT64) AS `product_id`, "A" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, "B" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, "C" AS `product_name`, "DPU" AS `product_line`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, "D" AS `product_name`, "CPU" AS `product_line`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.products`) = 4 AS 'practice_v2_nvidia.products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'products' AND LOWER(column_name) IN ('product_id', 'product_name', 'product_line')) = 3 AS 'practice_v2_nvidia.products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `product_id`, `product_name`, `product_line` FROM (
SELECT CAST(1 AS INT64) AS `product_id`, "A" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(2 AS INT64) AS `product_id`, "B" AS `product_name`, "GPU" AS `product_line`
UNION ALL
SELECT CAST(3 AS INT64) AS `product_id`, "C" AS `product_name`, "DPU" AS `product_line`
UNION ALL
SELECT CAST(4 AS INT64) AS `product_id`, "D" AS `product_name`, "CPU" AS `product_line`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.products` AS a GROUP BY 1
) AS 'practice_v2_nvidia.products: seed contents';

-- transactions | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_nvidia.transactions` AS
SELECT `transaction_id`, `product_id`, `amount` FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(200 AS INT64) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(150 AS INT64) AS `amount`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.transactions`) = 4 AS 'practice_v2_nvidia.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'product_id', 'amount')) = 3 AS 'practice_v2_nvidia.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `transaction_id`, `product_id`, `amount` FROM (
SELECT CAST(1 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(100 AS INT64) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `transaction_id`, CAST(1 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `transaction_id`, CAST(2 AS INT64) AS `product_id`, CAST(200 AS INT64) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `transaction_id`, CAST(3 AS INT64) AS `product_id`, CAST(150 AS INT64) AS `amount`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_nvidia.transactions` AS a GROUP BY 1
) AS 'practice_v2_nvidia.transactions: seed contents';

-- viewership | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_ny_times.viewership` AS
SELECT `user_id`, `device_type`, `view_time` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(1 AS INT64) AS `user_id`, "tablet" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ny_times.viewership`) = 5 AS 'practice_v2_ny_times.viewership: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ny_times.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'viewership' AND LOWER(column_name) IN ('user_id', 'device_type', 'view_time')) = 3 AS 'practice_v2_ny_times.viewership: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `device_type`, `view_time` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(1 AS INT64) AS `user_id`, "tablet" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "phone" AS `device_type`, TIMESTAMP '2022-01-02 00:00:00' AS `view_time`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "laptop" AS `device_type`, TIMESTAMP '2022-01-01 00:00:00' AS `view_time`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_ny_times.viewership` AS a GROUP BY 1
) AS 'practice_v2_ny_times.viewership: seed contents';

-- transactions | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_paypal.transactions` AS
SELECT `transaction_id`, `account_id`, `amount`, `transaction_type` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.transactions`) = 6 AS 'practice_v2_paypal.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'account_id', 'amount', 'transaction_type')) = 4 AS 'practice_v2_paypal.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `transaction_id`, `account_id`, `amount`, `transaction_type` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.transactions` AS a GROUP BY 1
) AS 'practice_v2_paypal.transactions: seed contents';

-- game_reviews | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.game_reviews` AS
SELECT `review_id`, `user_id`, `game_id`, `review_date`, `rating` FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-15' AS `review_date`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(4 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_reviews`) = 5 AS 'practice_v2_playtika.game_reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'game_reviews' AND LOWER(column_name) IN ('review_id', 'user_id', 'game_id', 'review_date', 'rating')) = 5 AS 'practice_v2_playtika.game_reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `review_id`, `user_id`, `game_id`, `review_date`, `rating` FROM (
SELECT CAST(1 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
UNION ALL
SELECT CAST(2 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-06-15' AS `review_date`, CAST(2 AS INT64) AS `rating`
UNION ALL
SELECT CAST(3 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-06-01' AS `review_date`, CAST(3 AS INT64) AS `rating`
UNION ALL
SELECT CAST(4 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `user_id`, CAST(10 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(4 AS INT64) AS `rating`
UNION ALL
SELECT CAST(5 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `user_id`, CAST(20 AS INT64) AS `game_id`, DATE '2022-07-01' AS `review_date`, CAST(5 AS INT64) AS `rating`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_reviews` AS a GROUP BY 1
) AS 'practice_v2_playtika.game_reviews: seed contents';

-- postmates_orders | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_postmates.postmates_orders` AS
SELECT `id`, `customer_id`, `courier_id`, `seller_id`, `order_timestamp_utc`, `amount`, `city_id` FROM (
SELECT CAST(1 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-01 00:00:00' AS `order_timestamp_utc`, CAST(20 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(11 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-02 00:00:00' AS `order_timestamp_utc`, CAST(60 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(2 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-03 00:00:00' AS `order_timestamp_utc`, CAST(10 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(3 AS INT64) AS `customer_id`, CAST(12 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-04 00:00:00' AS `order_timestamp_utc`, CAST(70 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_postmates.postmates_orders`) = 4 AS 'practice_v2_postmates.postmates_orders: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_postmates.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'postmates_orders' AND LOWER(column_name) IN ('id', 'customer_id', 'courier_id', 'seller_id', 'order_timestamp_utc', 'amount', 'city_id')) = 7 AS 'practice_v2_postmates.postmates_orders: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `id`, `customer_id`, `courier_id`, `seller_id`, `order_timestamp_utc`, `amount`, `city_id` FROM (
SELECT CAST(1 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-01 00:00:00' AS `order_timestamp_utc`, CAST(20 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(2 AS INT64) AS `id`, CAST(1 AS INT64) AS `customer_id`, CAST(11 AS INT64) AS `courier_id`, CAST(100 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-02 00:00:00' AS `order_timestamp_utc`, CAST(60 AS NUMERIC) AS `amount`, CAST(1 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(3 AS INT64) AS `id`, CAST(2 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-03 00:00:00' AS `order_timestamp_utc`, CAST(10 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
UNION ALL
SELECT CAST(4 AS INT64) AS `id`, CAST(3 AS INT64) AS `customer_id`, CAST(12 AS INT64) AS `courier_id`, CAST(101 AS INT64) AS `seller_id`, TIMESTAMP '2022-01-04 00:00:00' AS `order_timestamp_utc`, CAST(70 AS NUMERIC) AS `amount`, CAST(2 AS INT64) AS `city_id`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_postmates.postmates_orders` AS a GROUP BY 1
) AS 'practice_v2_postmates.postmates_orders: seed contents';

-- users | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_robinhood.users` AS
SELECT `user_id`, `city`, `email`, `signup_date` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "A" AS `city`, "a@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "A" AS `city`, "b@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "B" AS `city`, "c@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "C" AS `city`, "d@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "D" AS `city`, "e@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.users`) = 5 AS 'practice_v2_robinhood.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'city', 'email', 'signup_date')) = 4 AS 'practice_v2_robinhood.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `city`, `email`, `signup_date` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "A" AS `city`, "a@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "A" AS `city`, "b@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "B" AS `city`, "c@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "C" AS `city`, "d@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `user_id`, "D" AS `city`, "e@example.test" AS `email`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.users` AS a GROUP BY 1
) AS 'practice_v2_robinhood.users: seed contents';

-- trades | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_robinhood.trades` AS
SELECT `order_id`, `user_id`, `quantity`, `status`, `date`, `price` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.trades`) = 7 AS 'practice_v2_robinhood.trades: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'trades' AND LOWER(column_name) IN ('order_id', 'user_id', 'quantity', 'status', 'date', 'price')) = 6 AS 'practice_v2_robinhood.trades: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `order_id`, `user_id`, `quantity`, `status`, `date`, `price` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_robinhood.trades` AS a GROUP BY 1
) AS 'practice_v2_robinhood.trades: seed contents';

-- customers | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_shopify.customers` AS
SELECT `customer_id`, `customer_name`, `signup_date`, `country` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.customers`) = 6 AS 'practice_v2_shopify.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'customer_name', 'signup_date', 'country')) = 4 AS 'practice_v2_shopify.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `customer_id`, `customer_name`, `signup_date`, `country` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.customers` AS a GROUP BY 1
) AS 'practice_v2_shopify.customers: seed contents';

-- purchases | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_shopify.purchases` AS
SELECT `purchase_id`, `customer_id`, `purchase_date`, `amount` FROM (
SELECT CAST(1 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2025-01-01' AS `purchase_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2024-02-01' AS `purchase_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `purchase_id`, CAST(6 AS INT64) AS `customer_id`, DATE '2024-04-01' AS `purchase_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `purchase_id`, CAST(3 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `purchase_date`, CAST(50 AS NUMERIC) AS `amount`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.purchases`) = 4 AS 'practice_v2_shopify.purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchases' AND LOWER(column_name) IN ('purchase_id', 'customer_id', 'purchase_date', 'amount')) = 4 AS 'practice_v2_shopify.purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `purchase_id`, `customer_id`, `purchase_date`, `amount` FROM (
SELECT CAST(1 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2025-01-01' AS `purchase_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(2 AS INT64) AS `purchase_id`, CAST(2 AS INT64) AS `customer_id`, DATE '2024-02-01' AS `purchase_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(3 AS INT64) AS `purchase_id`, CAST(6 AS INT64) AS `customer_id`, DATE '2024-04-01' AS `purchase_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(4 AS INT64) AS `purchase_id`, CAST(3 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `purchase_date`, CAST(50 AS NUMERIC) AS `amount`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.purchases` AS a GROUP BY 1
) AS 'practice_v2_shopify.purchases: seed contents';

-- content_clicks | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_taboola.content_clicks` AS
SELECT `id`, `content_id`, `click_date`, `clicks` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.content_clicks`) = 6 AS 'practice_v2_taboola.content_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'content_clicks' AND LOWER(column_name) IN ('id', 'content_id', 'click_date', 'clicks')) = 4 AS 'practice_v2_taboola.content_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `id`, `content_id`, `click_date`, `clicks` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.content_clicks` AS a GROUP BY 1
) AS 'practice_v2_taboola.content_clicks: seed contents';

-- users | existing Easy fixture + 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.users` AS
SELECT `user_id`, `user_name`, CAST(NULL AS DATE) AS `signup_date`, CAST(NULL AS STRING) AS `country` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `user_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `user_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `user_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `user_name`
)
UNION ALL
SELECT CAST(13100001 AS INT64) AS `user_id`, "user1" AS `user_name`, DATE '2020-01-01' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100002 AS INT64) AS `user_id`, "user2" AS `user_name`, DATE '2020-02-02' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100003 AS INT64) AS `user_id`, "user3" AS `user_name`, DATE '2020-05-05' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100004 AS INT64) AS `user_id`, "user4" AS `user_name`, DATE '2020-12-12' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13200001 AS INT64) AS `user_id`, "user1" AS `user_name`, DATE '2021-01-01' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(13200002 AS INT64) AS `user_id`, "user2" AS `user_name`, DATE '2021-02-01' AS `signup_date`, "Canada" AS `country`
UNION ALL
SELECT CAST(13200003 AS INT64) AS `user_id`, "user3" AS `user_name`, DATE '2021-01-31' AS `signup_date`, "UK" AS `country`
UNION ALL
SELECT CAST(13200004 AS INT64) AS `user_id`, "user4" AS `user_name`, DATE '2021-01-30' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(13200005 AS INT64) AS `user_id`, "user5" AS `user_name`, DATE '2021-01-15' AS `signup_date`, "Canada" AS `country`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.users`) = 13 AS 'practice_v2_tiktok.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'user_name', 'signup_date', 'country')) = 4 AS 'practice_v2_tiktok.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `user_id`, `user_name`, CAST(NULL AS DATE) AS `signup_date`, CAST(NULL AS STRING) AS `country` FROM (
SELECT CAST(1 AS INT64) AS `user_id`, "Ada" AS `user_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `user_id`, "Ben" AS `user_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `user_id`, "Cia" AS `user_name`
UNION ALL
SELECT CAST(4 AS INT64) AS `user_id`, "Dan" AS `user_name`
)
UNION ALL
SELECT CAST(13100001 AS INT64) AS `user_id`, "user1" AS `user_name`, DATE '2020-01-01' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100002 AS INT64) AS `user_id`, "user2" AS `user_name`, DATE '2020-02-02' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100003 AS INT64) AS `user_id`, "user3" AS `user_name`, DATE '2020-05-05' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13100004 AS INT64) AS `user_id`, "user4" AS `user_name`, DATE '2020-12-12' AS `signup_date`, CAST(NULL AS STRING) AS `country`
UNION ALL
SELECT CAST(13200001 AS INT64) AS `user_id`, "user1" AS `user_name`, DATE '2021-01-01' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(13200002 AS INT64) AS `user_id`, "user2" AS `user_name`, DATE '2021-02-01' AS `signup_date`, "Canada" AS `country`
UNION ALL
SELECT CAST(13200003 AS INT64) AS `user_id`, "user3" AS `user_name`, DATE '2021-01-31' AS `signup_date`, "UK" AS `country`
UNION ALL
SELECT CAST(13200004 AS INT64) AS `user_id`, "user4" AS `user_name`, DATE '2021-01-30' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(13200005 AS INT64) AS `user_id`, "user5" AS `user_name`, DATE '2021-01-15' AS `signup_date`, "Canada" AS `country`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.users` AS a GROUP BY 1
) AS 'practice_v2_tiktok.users: seed contents';

-- videos | existing Easy fixture + 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.videos` AS
SELECT `video_id`, `user_id`, `upload_date`, `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes` FROM (
SELECT CAST(1 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(2 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(3 AS INT64) AS `video_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(4 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(5 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(50 AS INT64) AS `video_length_seconds`
)
UNION ALL
SELECT CAST(13101001 AS INT64) AS `video_id`, CAST(13100001 AS INT64) AS `user_id`, DATE '2020-01-02' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101002 AS INT64) AS `video_id`, CAST(13100001 AS INT64) AS `user_id`, DATE '2020-01-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101003 AS INT64) AS `video_id`, CAST(13100002 AS INT64) AS `user_id`, DATE '2020-02-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101004 AS INT64) AS `video_id`, CAST(13100003 AS INT64) AS `user_id`, DATE '2020-03-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101005 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-04-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101006 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101007 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101008 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101009 AS INT64) AS `video_id`, CAST(13100003 AS INT64) AS `user_id`, DATE '2020-06-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101010 AS INT64) AS `video_id`, CAST(13100002 AS INT64) AS `user_id`, DATE '2020-07-07' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200101 AS INT64) AS `video_id`, CAST(13200001 AS INT64) AS `user_id`, DATE '2021-01-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(500 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200102 AS INT64) AS `video_id`, CAST(13200002 AS INT64) AS `user_id`, DATE '2021-02-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(1000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200103 AS INT64) AS `video_id`, CAST(13200001 AS INT64) AS `user_id`, DATE '2021-02-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(1500 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200104 AS INT64) AS `video_id`, CAST(13200003 AS INT64) AS `user_id`, DATE '2021-03-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(2000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200105 AS INT64) AS `video_id`, CAST(13200004 AS INT64) AS `user_id`, DATE '2021-03-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(250 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200106 AS INT64) AS `video_id`, CAST(13200005 AS INT64) AS `user_id`, DATE '2021-04-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(5000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300001 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300002 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(45 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300003 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(75 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300004 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300005 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.videos`) = 26 AS 'practice_v2_tiktok.videos: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'videos' AND LOWER(column_name) IN ('video_id', 'user_id', 'upload_date', 'video_length_seconds', 'video_likes')) = 5 AS 'practice_v2_tiktok.videos: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `video_id`, `user_id`, `upload_date`, `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes` FROM (
SELECT CAST(1 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(2 AS INT64) AS `video_id`, CAST(1 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(3 AS INT64) AS `video_id`, CAST(2 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(4 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-01' AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`
UNION ALL
SELECT CAST(5 AS INT64) AS `video_id`, CAST(3 AS INT64) AS `user_id`, DATE '2022-01-02' AS `upload_date`, CAST(50 AS INT64) AS `video_length_seconds`
)
UNION ALL
SELECT CAST(13101001 AS INT64) AS `video_id`, CAST(13100001 AS INT64) AS `user_id`, DATE '2020-01-02' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101002 AS INT64) AS `video_id`, CAST(13100001 AS INT64) AS `user_id`, DATE '2020-01-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101003 AS INT64) AS `video_id`, CAST(13100002 AS INT64) AS `user_id`, DATE '2020-02-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101004 AS INT64) AS `video_id`, CAST(13100003 AS INT64) AS `user_id`, DATE '2020-03-03' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101005 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-04-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101006 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101007 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101008 AS INT64) AS `video_id`, CAST(13100004 AS INT64) AS `user_id`, DATE '2020-05-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101009 AS INT64) AS `video_id`, CAST(13100003 AS INT64) AS `user_id`, DATE '2020-06-04' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13101010 AS INT64) AS `video_id`, CAST(13100002 AS INT64) AS `user_id`, DATE '2020-07-07' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200101 AS INT64) AS `video_id`, CAST(13200001 AS INT64) AS `user_id`, DATE '2021-01-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(500 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200102 AS INT64) AS `video_id`, CAST(13200002 AS INT64) AS `user_id`, DATE '2021-02-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(1000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200103 AS INT64) AS `video_id`, CAST(13200001 AS INT64) AS `user_id`, DATE '2021-02-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(1500 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200104 AS INT64) AS `video_id`, CAST(13200003 AS INT64) AS `user_id`, DATE '2021-03-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(2000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200105 AS INT64) AS `video_id`, CAST(13200004 AS INT64) AS `user_id`, DATE '2021-03-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(250 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13200106 AS INT64) AS `video_id`, CAST(13200005 AS INT64) AS `user_id`, DATE '2021-04-01' AS `upload_date`, CAST(NULL AS INT64) AS `video_length_seconds`, CAST(5000 AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300001 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(60 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300002 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(45 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300003 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(75 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300004 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(120 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
UNION ALL
SELECT CAST(13300005 AS INT64) AS `video_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS DATE) AS `upload_date`, CAST(30 AS INT64) AS `video_length_seconds`, CAST(NULL AS INT64) AS `video_likes`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.videos` AS a GROUP BY 1
) AS 'practice_v2_tiktok.videos: seed contents';

-- transactions | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_visa.transactions` AS
SELECT `merchant_id`, `transaction_amount`, `payment_method` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_visa.transactions`) = 6 AS 'practice_v2_visa.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_visa.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('merchant_id', 'transaction_amount', 'payment_method')) = 3 AS 'practice_v2_visa.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `merchant_id`, `transaction_amount`, `payment_method` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_visa.transactions` AS a GROUP BY 1
) AS 'practice_v2_visa.transactions: seed contents';

-- reviews | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.reviews` AS
SELECT `review_id`, `user_id`, `review_date`, `product_id`, `rating` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.reviews`) = 6 AS 'practice_v2_wix.reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'reviews' AND LOWER(column_name) IN ('review_id', 'user_id', 'review_date', 'product_id', 'rating')) = 5 AS 'practice_v2_wix.reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `review_id`, `user_id`, `review_date`, `product_id`, `rating` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.reviews` AS a GROUP BY 1
) AS 'practice_v2_wix.reviews: seed contents';

-- items_per_order | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_alibaba.items_per_order` AS
SELECT `item_count`, `order_occurrences` FROM (
SELECT CAST(1 AS INT64) AS `item_count`, CAST(2 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(2 AS INT64) AS `item_count`, CAST(4 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(3 AS INT64) AS `item_count`, CAST(3 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(5 AS INT64) AS `item_count`, CAST(1 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(8 AS INT64) AS `item_count`, CAST(0 AS INT64) AS `order_occurrences`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_alibaba.items_per_order`) = 5 AS 'practice_v2_alibaba.items_per_order: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_alibaba.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'items_per_order' AND LOWER(column_name) IN ('item_count', 'order_occurrences')) = 2 AS 'practice_v2_alibaba.items_per_order: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `item_count`, `order_occurrences` FROM (
SELECT CAST(1 AS INT64) AS `item_count`, CAST(2 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(2 AS INT64) AS `item_count`, CAST(4 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(3 AS INT64) AS `item_count`, CAST(3 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(5 AS INT64) AS `item_count`, CAST(1 AS INT64) AS `order_occurrences`
UNION ALL
SELECT CAST(8 AS INT64) AS `item_count`, CAST(0 AS INT64) AS `order_occurrences`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_alibaba.items_per_order` AS a GROUP BY 1
) AS 'practice_v2_alibaba.items_per_order: seed contents';

-- events | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.events` AS
SELECT `app_id`, `event_type`, `timestamp` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.events`) = 9 AS 'practice_v2_facebook.events: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'events' AND LOWER(column_name) IN ('app_id', 'event_type', 'timestamp')) = 3 AS 'practice_v2_facebook.events: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `app_id`, `event_type`, `timestamp` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.events` AS a GROUP BY 1
) AS 'practice_v2_facebook.events: seed contents';

-- ad_campaigns | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.ad_campaigns` AS
SELECT `campaign_id`, `advertiser_id`, `ad_spend`, `ad_revenue` FROM (
SELECT CAST(1 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(100 AS NUMERIC) AS `ad_spend`, CAST(200 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(2 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(300 AS NUMERIC) AS `ad_spend`, CAST(900 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(3 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(0 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(4 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(70 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(5 AS INT64) AS `campaign_id`, CAST(30 AS INT64) AS `advertiser_id`, CAST(0 AS NUMERIC) AS `ad_spend`, CAST(300 AS NUMERIC) AS `ad_revenue`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_campaigns`) = 5 AS 'practice_v2_google.ad_campaigns: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_campaigns' AND LOWER(column_name) IN ('campaign_id', 'advertiser_id', 'ad_spend', 'ad_revenue')) = 4 AS 'practice_v2_google.ad_campaigns: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `campaign_id`, `advertiser_id`, `ad_spend`, `ad_revenue` FROM (
SELECT CAST(1 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(100 AS NUMERIC) AS `ad_spend`, CAST(200 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(2 AS INT64) AS `campaign_id`, CAST(10 AS INT64) AS `advertiser_id`, CAST(300 AS NUMERIC) AS `ad_spend`, CAST(900 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(3 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(0 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(4 AS INT64) AS `campaign_id`, CAST(20 AS INT64) AS `advertiser_id`, CAST(50 AS NUMERIC) AS `ad_spend`, CAST(70 AS NUMERIC) AS `ad_revenue`
UNION ALL
SELECT CAST(5 AS INT64) AS `campaign_id`, CAST(30 AS INT64) AS `advertiser_id`, CAST(0 AS NUMERIC) AS `ad_spend`, CAST(300 AS NUMERIC) AS `ad_revenue`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_campaigns` AS a GROUP BY 1
) AS 'practice_v2_google.ad_campaigns: seed contents';

-- job_listings | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.job_listings` AS
SELECT `job_id`, `company_id`, `title`, `description` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.job_listings`) = 9 AS 'practice_v2_linkedin.job_listings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'job_listings' AND LOWER(column_name) IN ('job_id', 'company_id', 'title', 'description')) = 4 AS 'practice_v2_linkedin.job_listings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `job_id`, `company_id`, `title`, `description` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.job_listings` AS a GROUP BY 1
) AS 'practice_v2_linkedin.job_listings: seed contents';

-- deals | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_oracle.deals` AS
SELECT `employee_id`, `deal_size` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.deals`) = 6 AS 'practice_v2_oracle.deals: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'deals' AND LOWER(column_name) IN ('employee_id', 'deal_size')) = 2 AS 'practice_v2_oracle.deals: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `employee_id`, `deal_size` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.deals` AS a GROUP BY 1
) AS 'practice_v2_oracle.deals: seed contents';

-- sales_quotas | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_oracle.sales_quotas` AS
SELECT `employee_id`, `quota` FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `quota`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(250 AS INT64) AS `quota`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.sales_quotas`) = 4 AS 'practice_v2_oracle.sales_quotas: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'sales_quotas' AND LOWER(column_name) IN ('employee_id', 'quota')) = 2 AS 'practice_v2_oracle.sales_quotas: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `employee_id`, `quota` FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(200 AS INT64) AS `quota`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(250 AS INT64) AS `quota`
UNION ALL
SELECT CAST(4 AS INT64) AS `employee_id`, CAST(100 AS INT64) AS `quota`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.sales_quotas` AS a GROUP BY 1
) AS 'practice_v2_oracle.sales_quotas: seed contents';

-- marketing_touches | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_snowflake.marketing_touches` AS
SELECT `event_id`, `contact_id`, `event_type`, `event_date` FROM (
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
)
UNION ALL
SELECT CAST(12000001 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-04-17' AS `event_date`
UNION ALL
SELECT CAST(12000002 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-23' AS `event_date`
UNION ALL
SELECT CAST(12000003 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "whitepaper_download" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000004 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "handson_lab" AS `event_type`, DATE '2022-04-19' AS `event_date`
UNION ALL
SELECT CAST(12000005 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-23' AS `event_date`
UNION ALL
SELECT CAST(12000006 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "conference_registration" AS `event_type`, DATE '2022-04-24' AS `event_date`
UNION ALL
SELECT CAST(12000007 AS INT64) AS `event_id`, CAST(12000003 AS INT64) AS `contact_id`, "whitepaper_download" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000008 AS INT64) AS `event_id`, CAST(12000004 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000009 AS INT64) AS `event_id`, CAST(12000004 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-05-14' AS `event_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.marketing_touches`) = 15 AS 'practice_v2_snowflake.marketing_touches: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'marketing_touches' AND LOWER(column_name) IN ('event_id', 'contact_id', 'event_type', 'event_date')) = 4 AS 'practice_v2_snowflake.marketing_touches: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `event_id`, `contact_id`, `event_type`, `event_date` FROM (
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
)
UNION ALL
SELECT CAST(12000001 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-04-17' AS `event_date`
UNION ALL
SELECT CAST(12000002 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-23' AS `event_date`
UNION ALL
SELECT CAST(12000003 AS INT64) AS `event_id`, CAST(12000001 AS INT64) AS `contact_id`, "whitepaper_download" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000004 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "handson_lab" AS `event_type`, DATE '2022-04-19' AS `event_date`
UNION ALL
SELECT CAST(12000005 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-23' AS `event_date`
UNION ALL
SELECT CAST(12000006 AS INT64) AS `event_id`, CAST(12000002 AS INT64) AS `contact_id`, "conference_registration" AS `event_type`, DATE '2022-04-24' AS `event_date`
UNION ALL
SELECT CAST(12000007 AS INT64) AS `event_id`, CAST(12000003 AS INT64) AS `contact_id`, "whitepaper_download" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000008 AS INT64) AS `event_id`, CAST(12000004 AS INT64) AS `contact_id`, "trial_request" AS `event_type`, DATE '2022-04-30' AS `event_date`
UNION ALL
SELECT CAST(12000009 AS INT64) AS `event_id`, CAST(12000004 AS INT64) AS `contact_id`, "webinar" AS `event_type`, DATE '2022-05-14' AS `event_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.marketing_touches` AS a GROUP BY 1
) AS 'practice_v2_snowflake.marketing_touches: seed contents';

-- emails | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.emails` AS
SELECT `email_id`, `user_id`, `signup_date` FROM (
SELECT CAST(1 AS INT64) AS `email_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 23:55:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `email_id`, CAST(20 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `email_id`, CAST(30 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `email_id`, CAST(40 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 10:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `email_id`, CAST(50 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
)
UNION ALL
SELECT CAST(13500125 AS INT64) AS `email_id`, CAST(13507771 AS INT64) AS `user_id`, TIMESTAMP '2022-06-14 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(13500236 AS INT64) AS `email_id`, CAST(13506950 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(13500433 AS INT64) AS `email_id`, CAST(13501052 AS INT64) AS `user_id`, TIMESTAMP '2022-07-09 00:00:00' AS `signup_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.emails`) = 8 AS 'practice_v2_tiktok.emails: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'emails' AND LOWER(column_name) IN ('email_id', 'user_id', 'signup_date')) = 3 AS 'practice_v2_tiktok.emails: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `email_id`, `user_id`, `signup_date` FROM (
SELECT CAST(1 AS INT64) AS `email_id`, CAST(10 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 23:55:00' AS `signup_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `email_id`, CAST(20 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `email_id`, CAST(30 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `email_id`, CAST(40 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 10:00:00' AS `signup_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `email_id`, CAST(50 AS INT64) AS `user_id`, TIMESTAMP '2022-01-01 00:00:00' AS `signup_date`
)
UNION ALL
SELECT CAST(13500125 AS INT64) AS `email_id`, CAST(13507771 AS INT64) AS `user_id`, TIMESTAMP '2022-06-14 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(13500236 AS INT64) AS `email_id`, CAST(13506950 AS INT64) AS `user_id`, TIMESTAMP '2022-07-01 00:00:00' AS `signup_date`
UNION ALL
SELECT CAST(13500433 AS INT64) AS `email_id`, CAST(13501052 AS INT64) AS `user_id`, TIMESTAMP '2022-07-09 00:00:00' AS `signup_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.emails` AS a GROUP BY 1
) AS 'practice_v2_tiktok.emails: seed contents';

-- texts | existing Easy fixture + 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.texts` AS
SELECT `text_id`, `email_id`, `signup_action`, `action_date` FROM (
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
)
UNION ALL
SELECT CAST(13506878 AS INT64) AS `text_id`, CAST(13500125 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`
UNION ALL
SELECT CAST(13506920 AS INT64) AS `text_id`, CAST(13500236 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`
UNION ALL
SELECT CAST(13506994 AS INT64) AS `text_id`, CAST(13500236 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.texts`) = 10 AS 'practice_v2_tiktok.texts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'texts' AND LOWER(column_name) IN ('text_id', 'email_id', 'signup_action', 'action_date')) = 4 AS 'practice_v2_tiktok.texts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `text_id`, `email_id`, `signup_action`, `action_date` FROM (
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
)
UNION ALL
SELECT CAST(13506878 AS INT64) AS `text_id`, CAST(13500125 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`
UNION ALL
SELECT CAST(13506920 AS INT64) AS `text_id`, CAST(13500236 AS INT64) AS `email_id`, "Not Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`
UNION ALL
SELECT CAST(13506994 AS INT64) AS `text_id`, CAST(13500236 AS INT64) AS `email_id`, "Confirmed" AS `signup_action`, CAST(NULL AS TIMESTAMP) AS `action_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.texts` AS a GROUP BY 1
) AS 'practice_v2_tiktok.texts: seed contents';

-- tweets | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_twitter.tweets` AS
SELECT `tweet_id`, `user_id`, `msg`, `tweet_date` FROM (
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
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.tweets`) = 8 AS 'practice_v2_twitter.tweets: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'tweets' AND LOWER(column_name) IN ('tweet_id', 'user_id', 'msg', 'tweet_date')) = 4 AS 'practice_v2_twitter.tweets: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `tweet_id`, `user_id`, `msg`, `tweet_date` FROM (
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
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.tweets` AS a GROUP BY 1
) AS 'practice_v2_twitter.tweets: seed contents';

-- callers | existing Easy fixture + 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_unitedhealth.callers` AS
SELECT `policy_holder_id`, `case_id`, `call_category`, `call_date`, `call_duration_secs` FROM (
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
)
UNION ALL
SELECT CAST(14700001 AS INT64) AS `policy_holder_id`, "f1d012f9-9d02-4966-a968-bf6c5bc9a9fe" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-04-13 19:16:53' AS `call_date`, CAST(144 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700001 AS INT64) AS `policy_holder_id`, "41ce8fb6-1ddd-4f50-ac31-07bfcce6aaab" AS `case_id`, "authorisation" AS `call_category`, TIMESTAMP '2023-05-25 09:09:30' AS `call_date`, CAST(815 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "9b1af84b-eedb-4c21-9730-6f099cc2cc5e" AS `case_id`, CAST(NULL AS STRING) AS `call_category`, TIMESTAMP '2023-01-26 01:21:27' AS `call_date`, CAST(992 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "8471a3d4-6fc7-4bb2-9fc7-4583e3638a9e" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-03-09 10:58:54' AS `call_date`, CAST(128 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "38208fae-bad0-49bf-99aa-7842ba2e37bc" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-06-05 07:35:43' AS `call_date`, CAST(619 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800013 AS INT64) AS `policy_holder_id`, "894a08c6-82c6-49ed-84a0-b627752cdca7" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-01-11 02:09:23' AS `call_date`, CAST(794 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800013 AS INT64) AS `policy_holder_id`, "7ee4e5f0-4924-47f7-8809-172bb59c6ef0" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-02-01 18:41:03' AS `call_date`, CAST(659 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800014 AS INT64) AS `policy_holder_id`, "0b68aafa-6907-43c3-9dbd-a6c171cf5006" AS `case_id`, "claims assistance" AS `call_category`, TIMESTAMP '2023-02-17 10:03:27' AS `call_date`, CAST(757 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800014 AS INT64) AS `policy_holder_id`, "c4660294-9443-4aba-b6d4-f39a9d5e5f00" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-02-21 13:57:31' AS `call_date`, CAST(36 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800015 AS INT64) AS `policy_holder_id`, "06545ac5-18f5-4ae8-9b1e-087c7dc8deca" AS `case_id`, "member portal" AS `call_category`, TIMESTAMP '2023-01-08 03:19:24' AS `call_date`, CAST(973 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800015 AS INT64) AS `policy_holder_id`, "9580a1ad-842a-482f-a05c-7e1c09b926b3" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-01-09 01:33:06' AS `call_date`, CAST(729 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900001 AS INT64) AS `policy_holder_id`, "f1d012f9-9d02-4966-a968-bf6c5bc9a9fe" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-04-13 19:16:53' AS `call_date`, CAST(144 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900001 AS INT64) AS `policy_holder_id`, "41ce8fb6-1ddd-4f50-ac31-07bfcce6aaab" AS `case_id`, "authorisation" AS `call_category`, TIMESTAMP '2023-05-25 09:09:30' AS `call_date`, CAST(815 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900002 AS INT64) AS `policy_holder_id`, "8471a3d4-6fc7-4bb2-9fc7-4583e3638a9e" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-03-09 10:58:54' AS `call_date`, CAST(128 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900002 AS INT64) AS `policy_holder_id`, "38208fae-bad0-49bf-99aa-7842ba2e37bc" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-06-05 07:35:43' AS `call_date`, CAST(619 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "f0e7a8e3-df93-40f3-9b5e-fadff9ebe072" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-01-12 04:53:41' AS `call_date`, CAST(483 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "b72f91e6-c3f8-4358-a1f2-c9507e8dcba4" AS `case_id`, "member portal" AS `call_category`, TIMESTAMP '2023-04-04 20:03:22' AS `call_date`, CAST(275 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "3acbe22d-22b3-4144-954d-74c127bc49ea" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-04-12 00:05:29' AS `call_date`, CAST(329 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "e32b61c2-a90d-4371-a5ee-6bc44fa49bbd" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-05-25 06:07:41' AS `call_date`, CAST(512 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "6099f469-b5d6-4447-9acf-d936355eae7c" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-06-11 12:04:21' AS `call_date`, CAST(33 AS INT64) AS `call_duration_secs`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_unitedhealth.callers`) = 29 AS 'practice_v2_unitedhealth.callers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_unitedhealth.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'callers' AND LOWER(column_name) IN ('policy_holder_id', 'case_id', 'call_category', 'call_date', 'call_duration_secs')) = 5 AS 'practice_v2_unitedhealth.callers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `policy_holder_id`, `case_id`, `call_category`, `call_date`, `call_duration_secs` FROM (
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
)
UNION ALL
SELECT CAST(14700001 AS INT64) AS `policy_holder_id`, "f1d012f9-9d02-4966-a968-bf6c5bc9a9fe" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-04-13 19:16:53' AS `call_date`, CAST(144 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700001 AS INT64) AS `policy_holder_id`, "41ce8fb6-1ddd-4f50-ac31-07bfcce6aaab" AS `case_id`, "authorisation" AS `call_category`, TIMESTAMP '2023-05-25 09:09:30' AS `call_date`, CAST(815 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "9b1af84b-eedb-4c21-9730-6f099cc2cc5e" AS `case_id`, CAST(NULL AS STRING) AS `call_category`, TIMESTAMP '2023-01-26 01:21:27' AS `call_date`, CAST(992 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "8471a3d4-6fc7-4bb2-9fc7-4583e3638a9e" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-03-09 10:58:54' AS `call_date`, CAST(128 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14700002 AS INT64) AS `policy_holder_id`, "38208fae-bad0-49bf-99aa-7842ba2e37bc" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-06-05 07:35:43' AS `call_date`, CAST(619 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800013 AS INT64) AS `policy_holder_id`, "894a08c6-82c6-49ed-84a0-b627752cdca7" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-01-11 02:09:23' AS `call_date`, CAST(794 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800013 AS INT64) AS `policy_holder_id`, "7ee4e5f0-4924-47f7-8809-172bb59c6ef0" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-02-01 18:41:03' AS `call_date`, CAST(659 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800014 AS INT64) AS `policy_holder_id`, "0b68aafa-6907-43c3-9dbd-a6c171cf5006" AS `case_id`, "claims assistance" AS `call_category`, TIMESTAMP '2023-02-17 10:03:27' AS `call_date`, CAST(757 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800014 AS INT64) AS `policy_holder_id`, "c4660294-9443-4aba-b6d4-f39a9d5e5f00" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-02-21 13:57:31' AS `call_date`, CAST(36 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800015 AS INT64) AS `policy_holder_id`, "06545ac5-18f5-4ae8-9b1e-087c7dc8deca" AS `case_id`, "member portal" AS `call_category`, TIMESTAMP '2023-01-08 03:19:24' AS `call_date`, CAST(973 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14800015 AS INT64) AS `policy_holder_id`, "9580a1ad-842a-482f-a05c-7e1c09b926b3" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-01-09 01:33:06' AS `call_date`, CAST(729 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900001 AS INT64) AS `policy_holder_id`, "f1d012f9-9d02-4966-a968-bf6c5bc9a9fe" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-04-13 19:16:53' AS `call_date`, CAST(144 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900001 AS INT64) AS `policy_holder_id`, "41ce8fb6-1ddd-4f50-ac31-07bfcce6aaab" AS `case_id`, "authorisation" AS `call_category`, TIMESTAMP '2023-05-25 09:09:30' AS `call_date`, CAST(815 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900002 AS INT64) AS `policy_holder_id`, "8471a3d4-6fc7-4bb2-9fc7-4583e3638a9e" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-03-09 10:58:54' AS `call_date`, CAST(128 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900002 AS INT64) AS `policy_holder_id`, "38208fae-bad0-49bf-99aa-7842ba2e37bc" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-06-05 07:35:43' AS `call_date`, CAST(619 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "f0e7a8e3-df93-40f3-9b5e-fadff9ebe072" AS `case_id`, "provider network" AS `call_category`, TIMESTAMP '2023-01-12 04:53:41' AS `call_date`, CAST(483 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "b72f91e6-c3f8-4358-a1f2-c9507e8dcba4" AS `case_id`, "member portal" AS `call_category`, TIMESTAMP '2023-04-04 20:03:22' AS `call_date`, CAST(275 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "3acbe22d-22b3-4144-954d-74c127bc49ea" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-04-12 00:05:29' AS `call_date`, CAST(329 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "e32b61c2-a90d-4371-a5ee-6bc44fa49bbd" AS `case_id`, "benefits" AS `call_category`, TIMESTAMP '2023-05-25 06:07:41' AS `call_date`, CAST(512 AS INT64) AS `call_duration_secs`
UNION ALL
SELECT CAST(14900003 AS INT64) AS `policy_holder_id`, "6099f469-b5d6-4447-9acf-d936355eae7c" AS `case_id`, "emergency assistance" AS `call_category`, TIMESTAMP '2023-06-11 12:04:21' AS `call_date`, CAST(33 AS INT64) AS `call_duration_secs`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_unitedhealth.callers` AS a GROUP BY 1
) AS 'practice_v2_unitedhealth.callers: seed contents';

-- reviews | existing Easy fixture + 0 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_yelp.reviews` AS
SELECT `business_id`, `review_id`, `review_stars`, `review_date` FROM (
SELECT CAST(1 AS INT64) AS `business_id`, CAST(10 AS INT64) AS `review_id`, CAST(5 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `business_id`, CAST(11 AS INT64) AS `review_id`, CAST(4 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `business_id`, CAST(12 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `business_id`, CAST(13 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `business_id`, CAST(14 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
);
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_yelp.reviews`) = 5 AS 'practice_v2_yelp.reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_yelp.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'reviews' AND LOWER(column_name) IN ('business_id', 'review_id', 'review_stars', 'review_date')) = 4 AS 'practice_v2_yelp.reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT `business_id`, `review_id`, `review_stars`, `review_date` FROM (
SELECT CAST(1 AS INT64) AS `business_id`, CAST(10 AS INT64) AS `review_id`, CAST(5 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(2 AS INT64) AS `business_id`, CAST(11 AS INT64) AS `review_id`, CAST(4 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(3 AS INT64) AS `business_id`, CAST(12 AS INT64) AS `review_id`, CAST(3 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(4 AS INT64) AS `business_id`, CAST(13 AS INT64) AS `review_id`, CAST(2 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
UNION ALL
SELECT CAST(5 AS INT64) AS `business_id`, CAST(14 AS INT64) AS `review_id`, CAST(1 AS INT64) AS `review_stars`, TIMESTAMP '2022-01-01 00:00:00' AS `review_date`
)
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_yelp.reviews` AS a GROUP BY 1
) AS 'practice_v2_yelp.reviews: seed contents';

-- employee_experience | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.employee_experience` AS
SELECT CAST(300101 AS INT64) AS `employee_id`, "Digital Transformation" AS `domain`, CAST(9 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300102 AS INT64) AS `employee_id`, "Supply Chain" AS `domain`, CAST(6 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300102 AS INT64) AS `employee_id`, "IoT" AS `domain`, CAST(7 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300103 AS INT64) AS `employee_id`, "Change Management" AS `domain`, CAST(4 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "DevOps" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "Cloud Migration" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "Agile Transformation" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.employee_experience`) = 7 AS 'practice_v2_accenture.employee_experience: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employee_experience' AND LOWER(column_name) IN ('employee_id', 'domain', 'years_of_experience')) = 3 AS 'practice_v2_accenture.employee_experience: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(300101 AS INT64) AS `employee_id`, "Digital Transformation" AS `domain`, CAST(9 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300102 AS INT64) AS `employee_id`, "Supply Chain" AS `domain`, CAST(6 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300102 AS INT64) AS `employee_id`, "IoT" AS `domain`, CAST(7 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300103 AS INT64) AS `employee_id`, "Change Management" AS `domain`, CAST(4 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "DevOps" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "Cloud Migration" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`
UNION ALL
SELECT CAST(300104 AS INT64) AS `employee_id`, "Agile Transformation" AS `domain`, CAST(5 AS INT64) AS `years_of_experience`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.employee_experience` AS a GROUP BY 1
) AS 'practice_v2_accenture.employee_experience: seed contents';

-- product_views | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.product_views` AS
SELECT CAST(401001 AS INT64) AS `view_id`, CAST(400123 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(402015 AS INT64) AS `view_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(403036 AS INT64) AS `view_id`, CAST(400362 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `view_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(404879 AS INT64) AS `view_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(405623 AS INT64) AS `view_id`, CAST(400981 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.product_views`) = 5 AS 'practice_v2_accenture.product_views: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'product_views' AND LOWER(column_name) IN ('view_id', 'user_id', 'view_date', 'product_id')) = 4 AS 'practice_v2_accenture.product_views: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(401001 AS INT64) AS `view_id`, CAST(400123 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(402015 AS INT64) AS `view_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(403036 AS INT64) AS `view_id`, CAST(400362 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `view_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(404879 AS INT64) AS `view_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(405623 AS INT64) AS `view_id`, CAST(400981 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `view_date`, CAST(422552 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.product_views` AS a GROUP BY 1
) AS 'practice_v2_accenture.product_views: seed contents';

-- cart_additions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.cart_additions` AS
SELECT CAST(402123 AS INT64) AS `cart_id`, CAST(400123 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `add_to_cart_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(403856 AS INT64) AS `cart_id`, CAST(400362 AS INT64) AS `user_id`, DATETIME '2022-06-21 00:00:00' AS `add_to_cart_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(404987 AS INT64) AS `cart_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-07-30 00:00:00' AS `add_to_cart_date`, CAST(422552 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.cart_additions`) = 3 AS 'practice_v2_accenture.cart_additions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cart_additions' AND LOWER(column_name) IN ('cart_id', 'user_id', 'add_to_cart_date', 'product_id')) = 4 AS 'practice_v2_accenture.cart_additions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(402123 AS INT64) AS `cart_id`, CAST(400123 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `add_to_cart_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(403856 AS INT64) AS `cart_id`, CAST(400362 AS INT64) AS `user_id`, DATETIME '2022-06-21 00:00:00' AS `add_to_cart_date`, CAST(420001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(404987 AS INT64) AS `cart_id`, CAST(400265 AS INT64) AS `user_id`, DATETIME '2022-07-30 00:00:00' AS `add_to_cart_date`, CAST(422552 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.cart_additions` AS a GROUP BY 1
) AS 'practice_v2_accenture.cart_additions: seed contents';

-- employee_compensation | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.employee_compensation` AS
SELECT CAST(500001 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(40 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500002 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(90 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500003 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(500 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500004 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(10 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500005 AS INT64) AS `employee_id`, "Engineer" AS `title`, CAST(130 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500006 AS INT64) AS `employee_id`, "Engineer" AS `title`, CAST(140 AS NUMERIC) AS `salary`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.employee_compensation`) = 6 AS 'practice_v2_accenture.employee_compensation: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employee_compensation' AND LOWER(column_name) IN ('employee_id', 'title', 'salary')) = 3 AS 'practice_v2_accenture.employee_compensation: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(500001 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(40 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500002 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(90 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500003 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(500 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500004 AS INT64) AS `employee_id`, "Analyst" AS `title`, CAST(10 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500005 AS INT64) AS `employee_id`, "Engineer" AS `title`, CAST(130 AS NUMERIC) AS `salary`
UNION ALL
SELECT CAST(500006 AS INT64) AS `employee_id`, "Engineer" AS `title`, CAST(140 AS NUMERIC) AS `salary`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.employee_compensation` AS a GROUP BY 1
) AS 'practice_v2_accenture.employee_compensation: seed contents';

-- products | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.products` AS
SELECT CAST(600001 AS INT64) AS `product_id`, "Shoes" AS `category`, "Sperry Boat Shoe" AS `name`
UNION ALL
SELECT CAST(600002 AS INT64) AS `product_id`, "" AS `category`, "Adidas Stan Smith" AS `name`
UNION ALL
SELECT CAST(600003 AS INT64) AS `product_id`, "" AS `category`, "Vans Authentic" AS `name`
UNION ALL
SELECT CAST(600004 AS INT64) AS `product_id`, "Jeans" AS `category`, "Levi 511" AS `name`
UNION ALL
SELECT CAST(600005 AS INT64) AS `product_id`, "" AS `category`, "Wrangler Straight Fit" AS `name`
UNION ALL
SELECT CAST(600006 AS INT64) AS `product_id`, "Shirts" AS `category`, "Lacoste Classic Polo" AS `name`
UNION ALL
SELECT CAST(600007 AS INT64) AS `product_id`, "" AS `category`, "Nautica Linen Shirt" AS `name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.products`) = 7 AS 'practice_v2_accenture.products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'products' AND LOWER(column_name) IN ('product_id', 'category', 'name')) = 3 AS 'practice_v2_accenture.products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(600001 AS INT64) AS `product_id`, "Shoes" AS `category`, "Sperry Boat Shoe" AS `name`
UNION ALL
SELECT CAST(600002 AS INT64) AS `product_id`, "" AS `category`, "Adidas Stan Smith" AS `name`
UNION ALL
SELECT CAST(600003 AS INT64) AS `product_id`, "" AS `category`, "Vans Authentic" AS `name`
UNION ALL
SELECT CAST(600004 AS INT64) AS `product_id`, "Jeans" AS `category`, "Levi 511" AS `name`
UNION ALL
SELECT CAST(600005 AS INT64) AS `product_id`, "" AS `category`, "Wrangler Straight Fit" AS `name`
UNION ALL
SELECT CAST(600006 AS INT64) AS `product_id`, "Shirts" AS `category`, "Lacoste Classic Polo" AS `name`
UNION ALL
SELECT CAST(600007 AS INT64) AS `product_id`, "" AS `category`, "Nautica Linen Shirt" AS `name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.products` AS a GROUP BY 1
) AS 'practice_v2_accenture.products: seed contents';

-- staffing | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.staffing` AS
SELECT CAST(700001 AS INT64) AS `employee_id`, CAST(700101 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700001 AS INT64) AS `employee_id`, CAST(700102 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700002 AS INT64) AS `employee_id`, CAST(700101 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700003 AS INT64) AS `employee_id`, CAST(700103 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700003 AS INT64) AS `employee_id`, CAST(700104 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700004 AS INT64) AS `employee_id`, CAST(700104 AS INT64) AS `engagement_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.staffing`) = 6 AS 'practice_v2_accenture.staffing: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'staffing' AND LOWER(column_name) IN ('employee_id', 'engagement_id')) = 2 AS 'practice_v2_accenture.staffing: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(700001 AS INT64) AS `employee_id`, CAST(700101 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700001 AS INT64) AS `employee_id`, CAST(700102 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700002 AS INT64) AS `employee_id`, CAST(700101 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700003 AS INT64) AS `employee_id`, CAST(700103 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700003 AS INT64) AS `employee_id`, CAST(700104 AS INT64) AS `engagement_id`
UNION ALL
SELECT CAST(700004 AS INT64) AS `employee_id`, CAST(700104 AS INT64) AS `engagement_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.staffing` AS a GROUP BY 1
) AS 'practice_v2_accenture.staffing: seed contents';

-- engagements | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_accenture.engagements` AS
SELECT CAST(700101 AS INT64) AS `engagement_id`, "Alpha" AS `project_name`, "Acme" AS `client_name`
UNION ALL
SELECT CAST(700102 AS INT64) AS `engagement_id`, "Beta" AS `project_name`, "Acme" AS `client_name`
UNION ALL
SELECT CAST(700103 AS INT64) AS `engagement_id`, "Gamma" AS `project_name`, "North" AS `client_name`
UNION ALL
SELECT CAST(700104 AS INT64) AS `engagement_id`, "Delta" AS `project_name`, "South" AS `client_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.engagements`) = 4 AS 'practice_v2_accenture.engagements: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'engagements' AND LOWER(column_name) IN ('engagement_id', 'project_name', 'client_name')) = 3 AS 'practice_v2_accenture.engagements: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(700101 AS INT64) AS `engagement_id`, "Alpha" AS `project_name`, "Acme" AS `client_name`
UNION ALL
SELECT CAST(700102 AS INT64) AS `engagement_id`, "Beta" AS `project_name`, "Acme" AS `client_name`
UNION ALL
SELECT CAST(700103 AS INT64) AS `engagement_id`, "Gamma" AS `project_name`, "North" AS `client_name`
UNION ALL
SELECT CAST(700104 AS INT64) AS `engagement_id`, "Delta" AS `project_name`, "South" AS `client_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_accenture.engagements` AS a GROUP BY 1
) AS 'practice_v2_accenture.engagements: seed contents';

-- transactions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_adobe.transactions` AS
SELECT CAST(800001 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(90 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800001 AS INT64) AS `customer_id`, "Illustrator" AS `product`, CAST(45 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800001 AS INT64) AS `customer_id`, "Acrobat" AS `product`, CAST(20 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800002 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(50 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800003 AS INT64) AS `customer_id`, "Illustrator" AS `product`, CAST(100 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800004 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(40 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800004 AS INT64) AS `customer_id`, "Lightroom" AS `product`, CAST(30 AS NUMERIC) AS `revenue`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_adobe.transactions`) = 7 AS 'practice_v2_adobe.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_adobe.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('customer_id', 'product', 'revenue')) = 3 AS 'practice_v2_adobe.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(800001 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(90 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800001 AS INT64) AS `customer_id`, "Illustrator" AS `product`, CAST(45 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800001 AS INT64) AS `customer_id`, "Acrobat" AS `product`, CAST(20 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800002 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(50 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800003 AS INT64) AS `customer_id`, "Illustrator" AS `product`, CAST(100 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800004 AS INT64) AS `customer_id`, "Photoshop" AS `product`, CAST(40 AS NUMERIC) AS `revenue`
UNION ALL
SELECT CAST(800004 AS INT64) AS `customer_id`, "Lightroom" AS `product`, CAST(30 AS NUMERIC) AS `revenue`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_adobe.transactions` AS a GROUP BY 1
) AS 'practice_v2_adobe.transactions: seed contents';

-- bookings | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_airbnb.bookings` AS
SELECT CAST(900001 AS INT64) AS `booking_id`, CAST(900010 AS INT64) AS `user_id`, DATE '2022-01-04' AS `booking_date`
UNION ALL
SELECT CAST(900002 AS INT64) AS `booking_id`, CAST(900010 AS INT64) AS `user_id`, DATE '2022-02-05' AS `booking_date`
UNION ALL
SELECT CAST(900003 AS INT64) AS `booking_id`, CAST(900011 AS INT64) AS `user_id`, DATE '2022-01-03' AS `booking_date`
UNION ALL
SELECT CAST(900004 AS INT64) AS `booking_id`, CAST(900012 AS INT64) AS `user_id`, DATE '2022-01-05' AS `booking_date`
UNION ALL
SELECT CAST(900005 AS INT64) AS `booking_id`, CAST(900013 AS INT64) AS `user_id`, DATE '2022-01-07' AS `booking_date`
UNION ALL
SELECT CAST(900006 AS INT64) AS `booking_id`, CAST(900014 AS INT64) AS `user_id`, DATE '2022-01-08' AS `booking_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.bookings`) = 6 AS 'practice_v2_airbnb.bookings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'bookings' AND LOWER(column_name) IN ('booking_id', 'user_id', 'booking_date')) = 3 AS 'practice_v2_airbnb.bookings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(900001 AS INT64) AS `booking_id`, CAST(900010 AS INT64) AS `user_id`, DATE '2022-01-04' AS `booking_date`
UNION ALL
SELECT CAST(900002 AS INT64) AS `booking_id`, CAST(900010 AS INT64) AS `user_id`, DATE '2022-02-05' AS `booking_date`
UNION ALL
SELECT CAST(900003 AS INT64) AS `booking_id`, CAST(900011 AS INT64) AS `user_id`, DATE '2022-01-03' AS `booking_date`
UNION ALL
SELECT CAST(900004 AS INT64) AS `booking_id`, CAST(900012 AS INT64) AS `user_id`, DATE '2022-01-05' AS `booking_date`
UNION ALL
SELECT CAST(900005 AS INT64) AS `booking_id`, CAST(900013 AS INT64) AS `user_id`, DATE '2022-01-07' AS `booking_date`
UNION ALL
SELECT CAST(900006 AS INT64) AS `booking_id`, CAST(900014 AS INT64) AS `user_id`, DATE '2022-01-08' AS `booking_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.bookings` AS a GROUP BY 1
) AS 'practice_v2_airbnb.bookings: seed contents';

-- booking_attribution | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_airbnb.booking_attribution` AS
SELECT CAST(900001 AS INT64) AS `booking_id`, "Search" AS `channel`
UNION ALL
SELECT CAST(900002 AS INT64) AS `booking_id`, "Direct" AS `channel`
UNION ALL
SELECT CAST(900003 AS INT64) AS `booking_id`, "Search" AS `channel`
UNION ALL
SELECT CAST(900004 AS INT64) AS `booking_id`, "Social" AS `channel`
UNION ALL
SELECT CAST(900005 AS INT64) AS `booking_id`, CAST(NULL AS STRING) AS `channel`
UNION ALL
SELECT CAST(900006 AS INT64) AS `booking_id`, "Search" AS `channel`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.booking_attribution`) = 6 AS 'practice_v2_airbnb.booking_attribution: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'booking_attribution' AND LOWER(column_name) IN ('booking_id', 'channel')) = 2 AS 'practice_v2_airbnb.booking_attribution: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(900001 AS INT64) AS `booking_id`, "Search" AS `channel`
UNION ALL
SELECT CAST(900002 AS INT64) AS `booking_id`, "Direct" AS `channel`
UNION ALL
SELECT CAST(900003 AS INT64) AS `booking_id`, "Search" AS `channel`
UNION ALL
SELECT CAST(900004 AS INT64) AS `booking_id`, "Social" AS `channel`
UNION ALL
SELECT CAST(900005 AS INT64) AS `booking_id`, CAST(NULL AS STRING) AS `channel`
UNION ALL
SELECT CAST(900006 AS INT64) AS `booking_id`, "Search" AS `channel`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.booking_attribution` AS a GROUP BY 1
) AS 'practice_v2_airbnb.booking_attribution: seed contents';

-- rental_availability | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_airbnb.rental_availability` AS
SELECT CAST(1000001 AS INT64) AS `listing_id`, "2021-01-01" AS `available_from`, "2021-01-09" AS `available_to`
UNION ALL
SELECT CAST(1000001 AS INT64) AS `listing_id`, "2021-02-01" AS `available_from`, "2021-02-06" AS `available_to`
UNION ALL
SELECT CAST(1000002 AS INT64) AS `listing_id`, "2021-01-01" AS `available_from`, "2021-01-13" AS `available_to`
UNION ALL
SELECT CAST(1000003 AS INT64) AS `listing_id`, "2021-03-01" AS `available_from`, "2021-03-02" AS `available_to`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.rental_availability`) = 4 AS 'practice_v2_airbnb.rental_availability: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'rental_availability' AND LOWER(column_name) IN ('listing_id', 'available_from', 'available_to')) = 3 AS 'practice_v2_airbnb.rental_availability: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1000001 AS INT64) AS `listing_id`, "2021-01-01" AS `available_from`, "2021-01-09" AS `available_to`
UNION ALL
SELECT CAST(1000001 AS INT64) AS `listing_id`, "2021-02-01" AS `available_from`, "2021-02-06" AS `available_to`
UNION ALL
SELECT CAST(1000002 AS INT64) AS `listing_id`, "2021-01-01" AS `available_from`, "2021-01-13" AS `available_to`
UNION ALL
SELECT CAST(1000003 AS INT64) AS `listing_id`, "2021-03-01" AS `available_from`, "2021-03-02" AS `available_to`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.rental_availability` AS a GROUP BY 1
) AS 'practice_v2_airbnb.rental_availability: seed contents';

-- property_amenities | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_airbnb.property_amenities` AS
SELECT CAST(1100001 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100001 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100002 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100002 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100003 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100004 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100004 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100005 AS INT64) AS `rental_id`, "parking" AS `amenity`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.property_amenities`) = 8 AS 'practice_v2_airbnb.property_amenities: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'property_amenities' AND LOWER(column_name) IN ('rental_id', 'amenity')) = 2 AS 'practice_v2_airbnb.property_amenities: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1100001 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100001 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100002 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100002 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100003 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100004 AS INT64) AS `rental_id`, "pool" AS `amenity`
UNION ALL
SELECT CAST(1100004 AS INT64) AS `rental_id`, "wifi" AS `amenity`
UNION ALL
SELECT CAST(1100005 AS INT64) AS `rental_id`, "parking" AS `amenity`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_airbnb.property_amenities` AS a GROUP BY 1
) AS 'practice_v2_airbnb.property_amenities: seed contents';

-- products | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.products` AS
SELECT CAST(1703690 AS INT64) AS `product_id`, "Game of Thrones" AS `product_name`, "Books" AS `category_name`
UNION ALL
SELECT CAST(1705520 AS INT64) AS `product_id`, "Refrigerator" AS `product_name`, "Home Appliances" AS `category_name`
UNION ALL
SELECT CAST(1705952 AS INT64) AS `product_id`, "Dishwasher" AS `product_name`, "Home Appliances" AS `category_name`
UNION ALL
SELECT CAST(1703561 AS INT64) AS `product_id`, "IKGAI" AS `product_name`, "Books" AS `category_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.products`) = 4 AS 'practice_v2_amazon.products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'products' AND LOWER(column_name) IN ('product_id', 'product_name', 'category_name')) = 3 AS 'practice_v2_amazon.products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1703690 AS INT64) AS `product_id`, "Game of Thrones" AS `product_name`, "Books" AS `category_name`
UNION ALL
SELECT CAST(1705520 AS INT64) AS `product_id`, "Refrigerator" AS `product_name`, "Home Appliances" AS `category_name`
UNION ALL
SELECT CAST(1705952 AS INT64) AS `product_id`, "Dishwasher" AS `product_name`, "Home Appliances" AS `category_name`
UNION ALL
SELECT CAST(1703561 AS INT64) AS `product_id`, "IKGAI" AS `product_name`, "Books" AS `category_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.products` AS a GROUP BY 1
) AS 'practice_v2_amazon.products: seed contents';

-- product_sales_summary | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.product_sales_summary` AS
SELECT CAST(1703690 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `sales_quantity`, CAST(4.9 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1705520 AS INT64) AS `product_id`, CAST(70 AS INT64) AS `sales_quantity`, CAST(3.8 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1705952 AS INT64) AS `product_id`, CAST(70 AS INT64) AS `sales_quantity`, CAST(4 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1703561 AS INT64) AS `product_id`, CAST(290 AS INT64) AS `sales_quantity`, CAST(4.5 AS NUMERIC) AS `rating`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.product_sales_summary`) = 4 AS 'practice_v2_amazon.product_sales_summary: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'product_sales_summary' AND LOWER(column_name) IN ('product_id', 'sales_quantity', 'rating')) = 3 AS 'practice_v2_amazon.product_sales_summary: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1703690 AS INT64) AS `product_id`, CAST(300 AS INT64) AS `sales_quantity`, CAST(4.9 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1705520 AS INT64) AS `product_id`, CAST(70 AS INT64) AS `sales_quantity`, CAST(3.8 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1705952 AS INT64) AS `product_id`, CAST(70 AS INT64) AS `sales_quantity`, CAST(4 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(1703561 AS INT64) AS `product_id`, CAST(290 AS INT64) AS `sales_quantity`, CAST(4.5 AS NUMERIC) AS `rating`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.product_sales_summary` AS a GROUP BY 1
) AS 'practice_v2_amazon.product_sales_summary: seed contents';

-- purchase_activity | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.purchase_activity` AS
SELECT DATE '2022-01-01' AS `order_date`, "Book" AS `product_type`, CAST(2 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-01-02' AS `order_date`, "Book" AS `product_type`, CAST(4 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-02-01' AS `order_date`, "Book" AS `product_type`, CAST(3 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-01-01' AS `order_date`, "Electronics" AS `product_type`, CAST(1 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-02-01' AS `order_date`, "Electronics" AS `product_type`, CAST(6 AS INT64) AS `quantity`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.purchase_activity`) = 5 AS 'practice_v2_amazon.purchase_activity: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchase_activity' AND LOWER(column_name) IN ('order_date', 'product_type', 'quantity')) = 3 AS 'practice_v2_amazon.purchase_activity: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT DATE '2022-01-01' AS `order_date`, "Book" AS `product_type`, CAST(2 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-01-02' AS `order_date`, "Book" AS `product_type`, CAST(4 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-02-01' AS `order_date`, "Book" AS `product_type`, CAST(3 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-01-01' AS `order_date`, "Electronics" AS `product_type`, CAST(1 AS INT64) AS `quantity`
UNION ALL
SELECT DATE '2022-02-01' AS `order_date`, "Electronics" AS `product_type`, CAST(6 AS INT64) AS `quantity`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.purchase_activity` AS a GROUP BY 1
) AS 'practice_v2_amazon.purchase_activity: seed contents';

-- order_items | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.order_items` AS
SELECT "appliance" AS `category`, "refrigerator" AS `product`, CAST(2000165 AS INT64) AS `user_id`, CAST(246 AS NUMERIC) AS `spend`, TIMESTAMP '2021-12-26 12:00:00' AS `transaction_date`
UNION ALL
SELECT "appliance" AS `category`, "refrigerator" AS `product`, CAST(2000123 AS INT64) AS `user_id`, CAST(299.99 AS NUMERIC) AS `spend`, TIMESTAMP '2022-03-02 12:00:00' AS `transaction_date`
UNION ALL
SELECT "appliance" AS `category`, "washing machine" AS `product`, CAST(2000123 AS INT64) AS `user_id`, CAST(219.8 AS NUMERIC) AS `spend`, TIMESTAMP '2022-03-02 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "vacuum" AS `product`, CAST(2000178 AS INT64) AS `user_id`, CAST(152 AS NUMERIC) AS `spend`, TIMESTAMP '2022-04-05 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "wireless headset" AS `product`, CAST(2000156 AS INT64) AS `user_id`, CAST(249.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "vacuum" AS `product`, CAST(2000145 AS INT64) AS `user_id`, CAST(189 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-15 12:00:00' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.order_items`) = 6 AS 'practice_v2_amazon.order_items: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'order_items' AND LOWER(column_name) IN ('category', 'product', 'user_id', 'spend', 'transaction_date')) = 5 AS 'practice_v2_amazon.order_items: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "appliance" AS `category`, "refrigerator" AS `product`, CAST(2000165 AS INT64) AS `user_id`, CAST(246 AS NUMERIC) AS `spend`, TIMESTAMP '2021-12-26 12:00:00' AS `transaction_date`
UNION ALL
SELECT "appliance" AS `category`, "refrigerator" AS `product`, CAST(2000123 AS INT64) AS `user_id`, CAST(299.99 AS NUMERIC) AS `spend`, TIMESTAMP '2022-03-02 12:00:00' AS `transaction_date`
UNION ALL
SELECT "appliance" AS `category`, "washing machine" AS `product`, CAST(2000123 AS INT64) AS `user_id`, CAST(219.8 AS NUMERIC) AS `spend`, TIMESTAMP '2022-03-02 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "vacuum" AS `product`, CAST(2000178 AS INT64) AS `user_id`, CAST(152 AS NUMERIC) AS `spend`, TIMESTAMP '2022-04-05 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "wireless headset" AS `product`, CAST(2000156 AS INT64) AS `user_id`, CAST(249.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`
UNION ALL
SELECT "electronics" AS `category`, "vacuum" AS `product`, CAST(2000145 AS INT64) AS `user_id`, CAST(189 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-15 12:00:00' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.order_items` AS a GROUP BY 1
) AS 'practice_v2_amazon.order_items: seed contents';

-- warehouse_inventory | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.warehouse_inventory` AS
SELECT CAST(2101374 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "mini refrigerator" AS `item_category`, CAST(68 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2104245 AS INT64) AS `item_id`, "not_prime" AS `item_type`, "standing lamp" AS `item_category`, CAST(26.4 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2102452 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "television" AS `item_category`, CAST(85 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2103255 AS INT64) AS `item_id`, "not_prime" AS `item_type`, "side table" AS `item_category`, CAST(22.6 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2101672 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "laptop" AS `item_category`, CAST(8.5 AS NUMERIC) AS `square_footage`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.warehouse_inventory`) = 5 AS 'practice_v2_amazon.warehouse_inventory: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'warehouse_inventory' AND LOWER(column_name) IN ('item_id', 'item_type', 'item_category', 'square_footage')) = 4 AS 'practice_v2_amazon.warehouse_inventory: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(2101374 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "mini refrigerator" AS `item_category`, CAST(68 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2104245 AS INT64) AS `item_id`, "not_prime" AS `item_type`, "standing lamp" AS `item_category`, CAST(26.4 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2102452 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "television" AS `item_category`, CAST(85 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2103255 AS INT64) AS `item_id`, "not_prime" AS `item_type`, "side table" AS `item_category`, CAST(22.6 AS NUMERIC) AS `square_footage`
UNION ALL
SELECT CAST(2101672 AS INT64) AS `item_id`, "prime_eligible" AS `item_type`, "laptop" AS `item_category`, CAST(8.5 AS NUMERIC) AS `square_footage`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.warehouse_inventory` AS a GROUP BY 1
) AS 'practice_v2_amazon.warehouse_inventory: seed contents';

-- server_sessions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.server_sessions` AS
SELECT CAST(2200001 AS INT64) AS `server_id`, TIMESTAMP '2022-08-02 10:00:00' AS `status_time`, "start" AS `session_status`
UNION ALL
SELECT CAST(2200001 AS INT64) AS `server_id`, TIMESTAMP '2022-08-04 10:00:00' AS `status_time`, "stop" AS `session_status`
UNION ALL
SELECT CAST(2200002 AS INT64) AS `server_id`, TIMESTAMP '2022-08-17 10:00:00' AS `status_time`, "start" AS `session_status`
UNION ALL
SELECT CAST(2200002 AS INT64) AS `server_id`, TIMESTAMP '2022-08-24 10:00:00' AS `status_time`, "stop" AS `session_status`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.server_sessions`) = 4 AS 'practice_v2_amazon.server_sessions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'server_sessions' AND LOWER(column_name) IN ('server_id', 'status_time', 'session_status')) = 3 AS 'practice_v2_amazon.server_sessions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(2200001 AS INT64) AS `server_id`, TIMESTAMP '2022-08-02 10:00:00' AS `status_time`, "start" AS `session_status`
UNION ALL
SELECT CAST(2200001 AS INT64) AS `server_id`, TIMESTAMP '2022-08-04 10:00:00' AS `status_time`, "stop" AS `session_status`
UNION ALL
SELECT CAST(2200002 AS INT64) AS `server_id`, TIMESTAMP '2022-08-17 10:00:00' AS `status_time`, "start" AS `session_status`
UNION ALL
SELECT CAST(2200002 AS INT64) AS `server_id`, TIMESTAMP '2022-08-24 10:00:00' AS `status_time`, "stop" AS `session_status`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.server_sessions` AS a GROUP BY 1
) AS 'practice_v2_amazon.server_sessions: seed contents';

-- order_lines | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.order_lines` AS
SELECT CAST(2300001 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-01 08:00:00" AS `order_datetime`, CAST(2300010 AS INT64) AS `item_id`, CAST(1 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300001 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-01 08:00:00" AS `order_datetime`, CAST(2300011 AS INT64) AS `item_id`, CAST(2 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300002 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-02 09:00:00" AS `order_datetime`, CAST(2300012 AS INT64) AS `item_id`, CAST(1 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300003 AS INT64) AS `order_id`, CAST(2300002 AS INT64) AS `customer_id`, "2022-02-04 09:00:00" AS `order_datetime`, CAST(2300010 AS INT64) AS `item_id`, CAST(3 AS INT64) AS `order_quantity`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.order_lines`) = 4 AS 'practice_v2_amazon.order_lines: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'order_lines' AND LOWER(column_name) IN ('order_id', 'customer_id', 'order_datetime', 'item_id', 'order_quantity')) = 5 AS 'practice_v2_amazon.order_lines: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(2300001 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-01 08:00:00" AS `order_datetime`, CAST(2300010 AS INT64) AS `item_id`, CAST(1 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300001 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-01 08:00:00" AS `order_datetime`, CAST(2300011 AS INT64) AS `item_id`, CAST(2 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300002 AS INT64) AS `order_id`, CAST(2300001 AS INT64) AS `customer_id`, "2022-01-02 09:00:00" AS `order_datetime`, CAST(2300012 AS INT64) AS `item_id`, CAST(1 AS INT64) AS `order_quantity`
UNION ALL
SELECT CAST(2300003 AS INT64) AS `order_id`, CAST(2300002 AS INT64) AS `customer_id`, "2022-02-04 09:00:00" AS `order_datetime`, CAST(2300010 AS INT64) AS `item_id`, CAST(3 AS INT64) AS `order_quantity`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.order_lines` AS a GROUP BY 1
) AS 'practice_v2_amazon.order_lines: seed contents';

-- items | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_amazon.items` AS
SELECT CAST(2300010 AS INT64) AS `item_id`, "Books" AS `item_category`
UNION ALL
SELECT CAST(2300011 AS INT64) AS `item_id`, "Tools" AS `item_category`
UNION ALL
SELECT CAST(2300012 AS INT64) AS `item_id`, "Books" AS `item_category`
UNION ALL
SELECT CAST(2300013 AS INT64) AS `item_id`, "Electronics" AS `item_category`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.items`) = 4 AS 'practice_v2_amazon.items: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'items' AND LOWER(column_name) IN ('item_id', 'item_category')) = 2 AS 'practice_v2_amazon.items: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(2300010 AS INT64) AS `item_id`, "Books" AS `item_category`
UNION ALL
SELECT CAST(2300011 AS INT64) AS `item_id`, "Tools" AS `item_category`
UNION ALL
SELECT CAST(2300012 AS INT64) AS `item_id`, "Books" AS `item_category`
UNION ALL
SELECT CAST(2300013 AS INT64) AS `item_id`, "Electronics" AS `item_category`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_amazon.items` AS a GROUP BY 1
) AS 'practice_v2_amazon.items: seed contents';

-- purchases | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_apple.purchases` AS
SELECT CAST(2500001 AS INT64) AS `transaction_id`, CAST(2500001 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-08-01 09:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500002 AS INT64) AS `transaction_id`, CAST(2500001 AS INT64) AS `customer_id`, "AirPods" AS `product_name`, DATETIME '2022-08-01 09:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500003 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-09-01 10:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500004 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "iPad" AS `product_name`, DATETIME '2022-09-02 11:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500005 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "AirPods" AS `product_name`, DATETIME '2022-09-03 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500006 AS INT64) AS `transaction_id`, CAST(2500003 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-09-01 10:00:00' AS `transaction_timestamp`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.purchases`) = 6 AS 'practice_v2_apple.purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_apple.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchases' AND LOWER(column_name) IN ('transaction_id', 'customer_id', 'product_name', 'transaction_timestamp')) = 4 AS 'practice_v2_apple.purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(2500001 AS INT64) AS `transaction_id`, CAST(2500001 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-08-01 09:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500002 AS INT64) AS `transaction_id`, CAST(2500001 AS INT64) AS `customer_id`, "AirPods" AS `product_name`, DATETIME '2022-08-01 09:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500003 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-09-01 10:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500004 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "iPad" AS `product_name`, DATETIME '2022-09-02 11:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500005 AS INT64) AS `transaction_id`, CAST(2500002 AS INT64) AS `customer_id`, "AirPods" AS `product_name`, DATETIME '2022-09-03 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(2500006 AS INT64) AS `transaction_id`, CAST(2500003 AS INT64) AS `customer_id`, "iPhone" AS `product_name`, DATETIME '2022-09-01 10:00:00' AS `transaction_timestamp`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_apple.purchases` AS a GROUP BY 1
) AS 'practice_v2_apple.purchases: seed contents';

-- stock_prices | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_bloomberg.stock_prices` AS
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(120 AS NUMERIC) AS `open`, CAST(125 AS NUMERIC) AS `high`, CAST(110 AS NUMERIC) AS `low`, CAST(124 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(125 AS NUMERIC) AS `open`, CAST(130 AS NUMERIC) AS `high`, CAST(120 AS NUMERIC) AS `low`, CAST(129 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(119 AS NUMERIC) AS `open`, CAST(122 AS NUMERIC) AS `high`, CAST(115 AS NUMERIC) AS `low`, CAST(121 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(109 AS NUMERIC) AS `high`, CAST(90 AS NUMERIC) AS `low`, CAST(105 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(108 AS NUMERIC) AS `open`, CAST(115 AS NUMERIC) AS `high`, CAST(100 AS NUMERIC) AS `low`, CAST(111 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(120 AS NUMERIC) AS `open`, CAST(125 AS NUMERIC) AS `high`, CAST(116 AS NUMERIC) AS `low`, CAST(123 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_bloomberg.stock_prices`) = 18 AS 'practice_v2_bloomberg.stock_prices: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_bloomberg.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'stock_prices' AND LOWER(column_name) IN ('date', 'ticker', 'open', 'high', 'low', 'close')) = 6 AS 'practice_v2_bloomberg.stock_prices: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(120 AS NUMERIC) AS `open`, CAST(125 AS NUMERIC) AS `high`, CAST(110 AS NUMERIC) AS `low`, CAST(124 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(125 AS NUMERIC) AS `open`, CAST(130 AS NUMERIC) AS `high`, CAST(120 AS NUMERIC) AS `low`, CAST(129 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "AAPL" AS `ticker`, CAST(119 AS NUMERIC) AS `open`, CAST(122 AS NUMERIC) AS `high`, CAST(115 AS NUMERIC) AS `low`, CAST(121 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(109 AS NUMERIC) AS `high`, CAST(90 AS NUMERIC) AS `low`, CAST(105 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(108 AS NUMERIC) AS `open`, CAST(115 AS NUMERIC) AS `high`, CAST(100 AS NUMERIC) AS `low`, CAST(111 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "AMZN" AS `ticker`, CAST(120 AS NUMERIC) AS `open`, CAST(125 AS NUMERIC) AS `high`, CAST(116 AS NUMERIC) AS `low`, CAST(123 AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "META" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "GOOG" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "GOOGL" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-01-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(100 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-02-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(105 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
UNION ALL
SELECT DATETIME '2022-03-01 00:00:00' AS `date`, "NFLX" AS `ticker`, CAST(110 AS NUMERIC) AS `open`, CAST(NULL AS NUMERIC) AS `high`, CAST(NULL AS NUMERIC) AS `low`, CAST(NULL AS NUMERIC) AS `close`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_bloomberg.stock_prices` AS a GROUP BY 1
) AS 'practice_v2_bloomberg.stock_prices: seed contents';

-- bookings | 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.bookings` AS
SELECT CAST(3109001 AS INT64) AS `booking_id`, CAST(3100567 AS INT64) AS `customer_id`, DATETIME '2018-06-15 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3109502 AS INT64) AS `booking_id`, CAST(3100890 AS INT64) AS `customer_id`, DATETIME '2018-06-25 00:00:00' AS `booking_date`, CAST(3180052 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3107704 AS INT64) AS `booking_id`, CAST(3100123 AS INT64) AS `customer_id`, DATETIME '2018-07-18 00:00:00' AS `booking_date`, CAST(3180052 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3106925 AS INT64) AS `booking_id`, CAST(3100567 AS INT64) AS `customer_id`, DATETIME '2018-07-01 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3104289 AS INT64) AS `booking_id`, CAST(3100234 AS INT64) AS `customer_id`, DATETIME '2018-07-05 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201001 AS INT64) AS `booking_id`, CAST(3200101 AS INT64) AS `customer_id`, DATETIME '2022-09-08 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201002 AS INT64) AS `booking_id`, CAST(3200102 AS INT64) AS `customer_id`, DATETIME '2022-09-15 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201003 AS INT64) AS `booking_id`, CAST(3200101 AS INT64) AS `customer_id`, DATETIME '2022-08-25 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `booking_id`, CAST(3400001 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400001 AS INT64) AS `room_id`, DATE '2022-07-01' AS `check_in_date`, DATE '2022-07-07' AS `check_out_date`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `booking_id`, CAST(3400002 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400003 AS INT64) AS `room_id`, DATE '2022-08-15' AS `check_in_date`, DATE '2022-08-19' AS `check_out_date`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `booking_id`, CAST(3400001 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400002 AS INT64) AS `room_id`, DATE '2022-09-01' AS `check_in_date`, DATE '2022-09-10' AS `check_out_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.bookings`) = 11 AS 'practice_v2_booking_com.bookings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'bookings' AND LOWER(column_name) IN ('booking_id', 'customer_id', 'booking_date', 'hotel_id', 'room_id', 'check_in_date', 'check_out_date')) = 7 AS 'practice_v2_booking_com.bookings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3109001 AS INT64) AS `booking_id`, CAST(3100567 AS INT64) AS `customer_id`, DATETIME '2018-06-15 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3109502 AS INT64) AS `booking_id`, CAST(3100890 AS INT64) AS `customer_id`, DATETIME '2018-06-25 00:00:00' AS `booking_date`, CAST(3180052 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3107704 AS INT64) AS `booking_id`, CAST(3100123 AS INT64) AS `customer_id`, DATETIME '2018-07-18 00:00:00' AS `booking_date`, CAST(3180052 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3106925 AS INT64) AS `booking_id`, CAST(3100567 AS INT64) AS `customer_id`, DATETIME '2018-07-01 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3104289 AS INT64) AS `booking_id`, CAST(3100234 AS INT64) AS `customer_id`, DATETIME '2018-07-05 00:00:00' AS `booking_date`, CAST(3170001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201001 AS INT64) AS `booking_id`, CAST(3200101 AS INT64) AS `customer_id`, DATETIME '2022-09-08 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201002 AS INT64) AS `booking_id`, CAST(3200102 AS INT64) AS `customer_id`, DATETIME '2022-09-15 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3201003 AS INT64) AS `booking_id`, CAST(3200101 AS INT64) AS `customer_id`, DATETIME '2022-08-25 00:00:00' AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `room_id`, CAST(NULL AS DATE) AS `check_in_date`, CAST(NULL AS DATE) AS `check_out_date`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `booking_id`, CAST(3400001 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400001 AS INT64) AS `room_id`, DATE '2022-07-01' AS `check_in_date`, DATE '2022-07-07' AS `check_out_date`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `booking_id`, CAST(3400002 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400003 AS INT64) AS `room_id`, DATE '2022-08-15' AS `check_in_date`, DATE '2022-08-19' AS `check_out_date`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `booking_id`, CAST(3400001 AS INT64) AS `customer_id`, CAST(NULL AS DATETIME) AS `booking_date`, CAST(NULL AS INT64) AS `hotel_id`, CAST(3400002 AS INT64) AS `room_id`, DATE '2022-09-01' AS `check_in_date`, DATE '2022-09-10' AS `check_out_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.bookings` AS a GROUP BY 1
) AS 'practice_v2_booking_com.bookings: seed contents';

-- hotels | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.hotels` AS
SELECT CAST(3170001 AS INT64) AS `hotel_id`, CAST(5 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3180052 AS INT64) AS `hotel_id`, CAST(4 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3179011 AS INT64) AS `hotel_id`, CAST(4 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "Hotel California" AS `hotel_name`, "California, USA" AS `location`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "The Ritz" AS `hotel_name`, "London, UK" AS `location`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "Rydges" AS `hotel_name`, "Sydney, AU" AS `location`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.hotels`) = 6 AS 'practice_v2_booking_com.hotels: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'hotels' AND LOWER(column_name) IN ('hotel_id', 'rank', 'hotel_name', 'location')) = 4 AS 'practice_v2_booking_com.hotels: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3170001 AS INT64) AS `hotel_id`, CAST(5 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3180052 AS INT64) AS `hotel_id`, CAST(4 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3179011 AS INT64) AS `hotel_id`, CAST(4 AS INT64) AS `rank`, CAST(NULL AS STRING) AS `hotel_name`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(3400001 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "Hotel California" AS `hotel_name`, "California, USA" AS `location`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "The Ritz" AS `hotel_name`, "London, UK" AS `location`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `hotel_id`, CAST(NULL AS INT64) AS `rank`, "Rydges" AS `hotel_name`, "Sydney, AU" AS `location`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.hotels` AS a GROUP BY 1
) AS 'practice_v2_booking_com.hotels: seed contents';

-- booking_reviews | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.booking_reviews` AS
SELECT CAST(3200201 AS INT64) AS `review_id`, CAST(3201001 AS INT64) AS `booking_id`, CAST(5 AS NUMERIC) AS `star_rating`
UNION ALL
SELECT CAST(3200202 AS INT64) AS `review_id`, CAST(3201002 AS INT64) AS `booking_id`, CAST(2 AS NUMERIC) AS `star_rating`
UNION ALL
SELECT CAST(3200203 AS INT64) AS `review_id`, CAST(3201003 AS INT64) AS `booking_id`, CAST(5 AS NUMERIC) AS `star_rating`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.booking_reviews`) = 3 AS 'practice_v2_booking_com.booking_reviews: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'booking_reviews' AND LOWER(column_name) IN ('review_id', 'booking_id', 'star_rating')) = 3 AS 'practice_v2_booking_com.booking_reviews: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3200201 AS INT64) AS `review_id`, CAST(3201001 AS INT64) AS `booking_id`, CAST(5 AS NUMERIC) AS `star_rating`
UNION ALL
SELECT CAST(3200202 AS INT64) AS `review_id`, CAST(3201002 AS INT64) AS `booking_id`, CAST(2 AS NUMERIC) AS `star_rating`
UNION ALL
SELECT CAST(3200203 AS INT64) AS `review_id`, CAST(3201003 AS INT64) AS `booking_id`, CAST(5 AS NUMERIC) AS `star_rating`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.booking_reviews` AS a GROUP BY 1
) AS 'practice_v2_booking_com.booking_reviews: seed contents';

-- ad_views | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.ad_views` AS
SELECT CAST(3306001 AS INT64) AS `view_id`, CAST(3300121 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3306502 AS INT64) AS `view_id`, CAST(3300129 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305623 AS INT64) AS `view_id`, CAST(3300135 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305392 AS INT64) AS `view_id`, CAST(3300157 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3304577 AS INT64) AS `view_id`, CAST(3300165 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.ad_views`) = 5 AS 'practice_v2_booking_com.ad_views: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_views' AND LOWER(column_name) IN ('view_id', 'user_id', 'view_date', 'ad_id')) = 4 AS 'practice_v2_booking_com.ad_views: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3306001 AS INT64) AS `view_id`, CAST(3300121 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3306502 AS INT64) AS `view_id`, CAST(3300129 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305623 AS INT64) AS `view_id`, CAST(3300135 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305392 AS INT64) AS `view_id`, CAST(3300157 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3304577 AS INT64) AS `view_id`, CAST(3300165 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `view_date`, CAST(3350101 AS INT64) AS `ad_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.ad_views` AS a GROUP BY 1
) AS 'practice_v2_booking_com.ad_views: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.ad_clicks` AS
SELECT CAST(3307689 AS INT64) AS `click_id`, CAST(3300121 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305029 AS INT64) AS `click_id`, CAST(3300155 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `click_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3303645 AS INT64) AS `click_id`, CAST(3300135 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3304587 AS INT64) AS `click_id`, CAST(3300173 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3306054 AS INT64) AS `click_id`, CAST(3300165 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.ad_clicks`) = 5 AS 'practice_v2_booking_com.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('click_id', 'user_id', 'click_date', 'ad_id')) = 4 AS 'practice_v2_booking_com.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3307689 AS INT64) AS `click_id`, CAST(3300121 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3305029 AS INT64) AS `click_id`, CAST(3300155 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `click_date`, CAST(3369235 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3303645 AS INT64) AS `click_id`, CAST(3300135 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3304587 AS INT64) AS `click_id`, CAST(3300173 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(3306054 AS INT64) AS `click_id`, CAST(3300165 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `click_date`, CAST(3350101 AS INT64) AS `ad_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_booking_com.ad_clicks: seed contents';

-- rooms | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_booking_com.rooms` AS
SELECT CAST(3400001 AS INT64) AS `room_id`, CAST(3400001 AS INT64) AS `hotel_id`, "Single" AS `room_type`, CAST(70 AS NUMERIC) AS `price_per_night`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `room_id`, CAST(3400001 AS INT64) AS `hotel_id`, "Double" AS `room_type`, CAST(90 AS NUMERIC) AS `price_per_night`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `room_id`, CAST(3400002 AS INT64) AS `hotel_id`, "Luxury Suite" AS `room_type`, CAST(300 AS NUMERIC) AS `price_per_night`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.rooms`) = 3 AS 'practice_v2_booking_com.rooms: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'rooms' AND LOWER(column_name) IN ('room_id', 'hotel_id', 'room_type', 'price_per_night')) = 4 AS 'practice_v2_booking_com.rooms: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3400001 AS INT64) AS `room_id`, CAST(3400001 AS INT64) AS `hotel_id`, "Single" AS `room_type`, CAST(70 AS NUMERIC) AS `price_per_night`
UNION ALL
SELECT CAST(3400002 AS INT64) AS `room_id`, CAST(3400001 AS INT64) AS `hotel_id`, "Double" AS `room_type`, CAST(90 AS NUMERIC) AS `price_per_night`
UNION ALL
SELECT CAST(3400003 AS INT64) AS `room_id`, CAST(3400002 AS INT64) AS `hotel_id`, "Luxury Suite" AS `room_type`, CAST(300 AS NUMERIC) AS `price_per_night`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_booking_com.rooms` AS a GROUP BY 1
) AS 'practice_v2_booking_com.rooms: seed contents';

-- loan_submissions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_credit_karma.loan_submissions` AS
SELECT CAST(3900001 AS INT64) AS `user_id`, "personal" AS `type`, "approved" AS `status`
UNION ALL
SELECT CAST(3900002 AS INT64) AS `user_id`, "personal" AS `type`, "denied" AS `status`
UNION ALL
SELECT CAST(3900003 AS INT64) AS `user_id`, "auto" AS `type`, "approved" AS `status`
UNION ALL
SELECT CAST(3900001 AS INT64) AS `user_id`, "auto" AS `type`, "pending" AS `status`
UNION ALL
SELECT CAST(3900004 AS INT64) AS `user_id`, "auto" AS `type`, "denied" AS `status`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_credit_karma.loan_submissions`) = 5 AS 'practice_v2_credit_karma.loan_submissions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_credit_karma.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'loan_submissions' AND LOWER(column_name) IN ('user_id', 'type', 'status')) = 3 AS 'practice_v2_credit_karma.loan_submissions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(3900001 AS INT64) AS `user_id`, "personal" AS `type`, "approved" AS `status`
UNION ALL
SELECT CAST(3900002 AS INT64) AS `user_id`, "personal" AS `type`, "denied" AS `status`
UNION ALL
SELECT CAST(3900003 AS INT64) AS `user_id`, "auto" AS `type`, "approved" AS `status`
UNION ALL
SELECT CAST(3900001 AS INT64) AS `user_id`, "auto" AS `type`, "pending" AS `status`
UNION ALL
SELECT CAST(3900004 AS INT64) AS `user_id`, "auto" AS `type`, "denied" AS `status`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_credit_karma.loan_submissions` AS a GROUP BY 1
) AS 'practice_v2_credit_karma.loan_submissions: seed contents';

-- orders | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_doordash.orders` AS
SELECT CAST(4000001 AS INT64) AS `order_id`, CAST(4000001 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-02 09:00:00' AS `order_ts`, CAST(4000101 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000002 AS INT64) AS `order_id`, CAST(4000001 AS INT64) AS `customer_id`, "completed incorrectly" AS `status`, DATETIME '2022-06-04 09:00:00' AS `order_ts`, CAST(4000102 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000003 AS INT64) AS `order_id`, CAST(4000002 AS INT64) AS `customer_id`, "never_received" AS `status`, DATETIME '2022-06-06 09:00:00' AS `order_ts`, CAST(4000103 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000004 AS INT64) AS `order_id`, CAST(4000002 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-07 09:00:00' AS `order_ts`, CAST(4000104 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000005 AS INT64) AS `order_id`, CAST(4000003 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-02 09:00:00' AS `order_ts`, CAST(4000105 AS INT64) AS `trip_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.orders`) = 5 AS 'practice_v2_doordash.orders: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'orders' AND LOWER(column_name) IN ('order_id', 'customer_id', 'status', 'order_ts', 'trip_id')) = 5 AS 'practice_v2_doordash.orders: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4000001 AS INT64) AS `order_id`, CAST(4000001 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-02 09:00:00' AS `order_ts`, CAST(4000101 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000002 AS INT64) AS `order_id`, CAST(4000001 AS INT64) AS `customer_id`, "completed incorrectly" AS `status`, DATETIME '2022-06-04 09:00:00' AS `order_ts`, CAST(4000102 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000003 AS INT64) AS `order_id`, CAST(4000002 AS INT64) AS `customer_id`, "never_received" AS `status`, DATETIME '2022-06-06 09:00:00' AS `order_ts`, CAST(4000103 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000004 AS INT64) AS `order_id`, CAST(4000002 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-07 09:00:00' AS `order_ts`, CAST(4000104 AS INT64) AS `trip_id`
UNION ALL
SELECT CAST(4000005 AS INT64) AS `order_id`, CAST(4000003 AS INT64) AS `customer_id`, "completed successfully" AS `status`, DATETIME '2022-06-02 09:00:00' AS `order_ts`, CAST(4000105 AS INT64) AS `trip_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.orders` AS a GROUP BY 1
) AS 'practice_v2_doordash.orders: seed contents';

-- deliveries | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_doordash.deliveries` AS
SELECT CAST(4000101 AS INT64) AS `trip_id`, CAST(4000001 AS INT64) AS `dasher_id`, DATETIME '2022-06-02 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-02 09:35:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000102 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-04 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-04 09:40:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000103 AS INT64) AS `trip_id`, CAST(4000001 AS INT64) AS `dasher_id`, DATETIME '2022-06-06 09:30:00' AS `est_deliv_ts`, CAST(NULL AS DATETIME) AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000104 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-07 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-07 10:10:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000105 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-02 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-02 09:35:00' AS `act_deliv_ts`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.deliveries`) = 5 AS 'practice_v2_doordash.deliveries: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'deliveries' AND LOWER(column_name) IN ('trip_id', 'dasher_id', 'est_deliv_ts', 'act_deliv_ts')) = 4 AS 'practice_v2_doordash.deliveries: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4000101 AS INT64) AS `trip_id`, CAST(4000001 AS INT64) AS `dasher_id`, DATETIME '2022-06-02 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-02 09:35:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000102 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-04 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-04 09:40:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000103 AS INT64) AS `trip_id`, CAST(4000001 AS INT64) AS `dasher_id`, DATETIME '2022-06-06 09:30:00' AS `est_deliv_ts`, CAST(NULL AS DATETIME) AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000104 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-07 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-07 10:10:00' AS `act_deliv_ts`
UNION ALL
SELECT CAST(4000105 AS INT64) AS `trip_id`, CAST(4000002 AS INT64) AS `dasher_id`, DATETIME '2022-06-02 09:30:00' AS `est_deliv_ts`, DATETIME '2022-06-02 09:35:00' AS `act_deliv_ts`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.deliveries` AS a GROUP BY 1
) AS 'practice_v2_doordash.deliveries: seed contents';

-- customers | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_doordash.customers` AS
SELECT CAST(4000001 AS INT64) AS `customer_id`, DATE '2022-06-01' AS `signup_ts`
UNION ALL
SELECT CAST(4000002 AS INT64) AS `customer_id`, DATE '2022-06-03' AS `signup_ts`
UNION ALL
SELECT CAST(4000003 AS INT64) AS `customer_id`, DATE '2022-05-30' AS `signup_ts`
UNION ALL
SELECT CAST(4000004 AS INT64) AS `customer_id`, DATE '2022-06-05' AS `signup_ts`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.customers`) = 4 AS 'practice_v2_doordash.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'signup_ts')) = 2 AS 'practice_v2_doordash.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4000001 AS INT64) AS `customer_id`, DATE '2022-06-01' AS `signup_ts`
UNION ALL
SELECT CAST(4000002 AS INT64) AS `customer_id`, DATE '2022-06-03' AS `signup_ts`
UNION ALL
SELECT CAST(4000003 AS INT64) AS `customer_id`, DATE '2022-05-30' AS `signup_ts`
UNION ALL
SELECT CAST(4000004 AS INT64) AS `customer_id`, DATE '2022-06-05' AS `signup_ts`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_doordash.customers` AS a GROUP BY 1
) AS 'practice_v2_doordash.customers: seed contents';

-- transactions | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_etsy.transactions` AS
SELECT CAST(4100001 AS INT64) AS `transaction_id`, CAST(4100001 AS INT64) AS `user_id`, CAST(40 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100002 AS INT64) AS `transaction_id`, CAST(4100001 AS INT64) AS `user_id`, CAST(90 AS NUMERIC) AS `spend`, DATE '2022-03-02' AS `transaction_date`
UNION ALL
SELECT CAST(4100003 AS INT64) AS `transaction_id`, CAST(4100002 AS INT64) AS `user_id`, CAST(70 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100004 AS INT64) AS `transaction_id`, CAST(4100002 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100005 AS INT64) AS `transaction_id`, CAST(4100003 AS INT64) AS `user_id`, CAST(51 AS NUMERIC) AS `spend`, DATE '2022-03-03' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200001 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-04' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200002 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-10' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200003 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-08' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200003 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-12' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.transactions`) = 9 AS 'practice_v2_etsy.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'user_id', 'spend', 'transaction_date')) = 4 AS 'practice_v2_etsy.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4100001 AS INT64) AS `transaction_id`, CAST(4100001 AS INT64) AS `user_id`, CAST(40 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100002 AS INT64) AS `transaction_id`, CAST(4100001 AS INT64) AS `user_id`, CAST(90 AS NUMERIC) AS `spend`, DATE '2022-03-02' AS `transaction_date`
UNION ALL
SELECT CAST(4100003 AS INT64) AS `transaction_id`, CAST(4100002 AS INT64) AS `user_id`, CAST(70 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100004 AS INT64) AS `transaction_id`, CAST(4100002 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `spend`, DATE '2022-03-01' AS `transaction_date`
UNION ALL
SELECT CAST(4100005 AS INT64) AS `transaction_id`, CAST(4100003 AS INT64) AS `user_id`, CAST(51 AS NUMERIC) AS `spend`, DATE '2022-03-03' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200001 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-04' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200002 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-10' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200003 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-08' AS `transaction_date`
UNION ALL
SELECT CAST(NULL AS INT64) AS `transaction_id`, CAST(4200003 AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, DATE '2022-03-12' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.transactions` AS a GROUP BY 1
) AS 'practice_v2_etsy.transactions: seed contents';

-- users | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_etsy.users` AS
SELECT CAST(4200001 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200002 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200003 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200004 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.users`) = 4 AS 'practice_v2_etsy.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'signup_date')) = 2 AS 'practice_v2_etsy.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4200001 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200002 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200003 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
UNION ALL
SELECT CAST(4200004 AS INT64) AS `user_id`, DATE '2022-03-01' AS `signup_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_etsy.users` AS a GROUP BY 1
) AS 'practice_v2_etsy.users: seed contents';

-- departments | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_faang.departments` AS
SELECT CAST(1 AS INT64) AS `department_id`, "Analytics" AS `department_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `department_id`, "Engineering" AS `department_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `department_id`, "Operations" AS `department_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_faang.departments`) = 3 AS 'practice_v2_faang.departments: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_faang.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'departments' AND LOWER(column_name) IN ('department_id', 'department_name')) = 2 AS 'practice_v2_faang.departments: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `department_id`, "Analytics" AS `department_name`
UNION ALL
SELECT CAST(2 AS INT64) AS `department_id`, "Engineering" AS `department_name`
UNION ALL
SELECT CAST(3 AS INT64) AS `department_id`, "Operations" AS `department_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_faang.departments` AS a GROUP BY 1
) AS 'practice_v2_faang.departments: seed contents';

-- user_events | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.user_events` AS
SELECT CAST(4900445 AS INT64) AS `user_id`, CAST(4907765 AS INT64) AS `event_id`, "sign-in" AS `event_type`, DATETIME '2022-05-31 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900742 AS INT64) AS `user_id`, CAST(4906458 AS INT64) AS `event_id`, "sign-in" AS `event_type`, DATETIME '2022-06-03 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900445 AS INT64) AS `user_id`, CAST(4903634 AS INT64) AS `event_id`, "like" AS `event_type`, DATETIME '2022-06-05 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900742 AS INT64) AS `user_id`, CAST(4901374 AS INT64) AS `event_id`, "comment" AS `event_type`, DATETIME '2022-06-05 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900648 AS INT64) AS `user_id`, CAST(4903124 AS INT64) AS `event_id`, "like" AS `event_type`, DATETIME '2022-06-18 12:00:00' AS `event_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_events`) = 5 AS 'practice_v2_facebook.user_events: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_events' AND LOWER(column_name) IN ('user_id', 'event_id', 'event_type', 'event_date')) = 4 AS 'practice_v2_facebook.user_events: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(4900445 AS INT64) AS `user_id`, CAST(4907765 AS INT64) AS `event_id`, "sign-in" AS `event_type`, DATETIME '2022-05-31 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900742 AS INT64) AS `user_id`, CAST(4906458 AS INT64) AS `event_id`, "sign-in" AS `event_type`, DATETIME '2022-06-03 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900445 AS INT64) AS `user_id`, CAST(4903634 AS INT64) AS `event_id`, "like" AS `event_type`, DATETIME '2022-06-05 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900742 AS INT64) AS `user_id`, CAST(4901374 AS INT64) AS `event_id`, "comment" AS `event_type`, DATETIME '2022-06-05 12:00:00' AS `event_date`
UNION ALL
SELECT CAST(4900648 AS INT64) AS `user_id`, CAST(4903124 AS INT64) AS `event_id`, "like" AS `event_type`, DATETIME '2022-06-18 12:00:00' AS `event_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_events` AS a GROUP BY 1
) AS 'practice_v2_facebook.user_events: seed contents';

-- advertiser_status | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.advertiser_status` AS
SELECT "bing" AS `user_id`, "NEW" AS `status`
UNION ALL
SELECT "yahoo" AS `user_id`, "NEW" AS `status`
UNION ALL
SELECT "alibaba" AS `user_id`, "EXISTING" AS `status`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.advertiser_status`) = 3 AS 'practice_v2_facebook.advertiser_status: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'advertiser_status' AND LOWER(column_name) IN ('user_id', 'status')) = 2 AS 'practice_v2_facebook.advertiser_status: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "bing" AS `user_id`, "NEW" AS `status`
UNION ALL
SELECT "yahoo" AS `user_id`, "NEW" AS `status`
UNION ALL
SELECT "alibaba" AS `user_id`, "EXISTING" AS `status`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.advertiser_status` AS a GROUP BY 1
) AS 'practice_v2_facebook.advertiser_status: seed contents';

-- daily_payments | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.daily_payments` AS
SELECT "yahoo" AS `user_id`, CAST(45 AS NUMERIC) AS `paid`
UNION ALL
SELECT "alibaba" AS `user_id`, CAST(100 AS NUMERIC) AS `paid`
UNION ALL
SELECT "target" AS `user_id`, CAST(13 AS NUMERIC) AS `paid`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.daily_payments`) = 3 AS 'practice_v2_facebook.daily_payments: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'daily_payments' AND LOWER(column_name) IN ('user_id', 'paid')) = 2 AS 'practice_v2_facebook.daily_payments: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "yahoo" AS `user_id`, CAST(45 AS NUMERIC) AS `paid`
UNION ALL
SELECT "alibaba" AS `user_id`, CAST(100 AS NUMERIC) AS `paid`
UNION ALL
SELECT "target" AS `user_id`, CAST(13 AS NUMERIC) AS `paid`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.daily_payments` AS a GROUP BY 1
) AS 'practice_v2_facebook.daily_payments: seed contents';

-- user_emails | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.user_emails` AS
SELECT CAST(5100001 AS INT64) AS `user_id`, "personal" AS `email_type`, "a@example.test" AS `email`
UNION ALL
SELECT CAST(5100001 AS INT64) AS `user_id`, "business" AS `email_type`, "b@example.test" AS `email`
UNION ALL
SELECT CAST(5100001 AS INT64) AS `user_id`, "recovery" AS `email_type`, "c@example.test" AS `email`
UNION ALL
SELECT CAST(5100002 AS INT64) AS `user_id`, "personal" AS `email_type`, "d@example.test" AS `email`
UNION ALL
SELECT CAST(5100003 AS INT64) AS `user_id`, "business" AS `email_type`, "e@example.test" AS `email`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_emails`) = 5 AS 'practice_v2_facebook.user_emails: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_emails' AND LOWER(column_name) IN ('user_id', 'email_type', 'email')) = 3 AS 'practice_v2_facebook.user_emails: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5100001 AS INT64) AS `user_id`, "personal" AS `email_type`, "a@example.test" AS `email`
UNION ALL
SELECT CAST(5100001 AS INT64) AS `user_id`, "business" AS `email_type`, "b@example.test" AS `email`
UNION ALL
SELECT CAST(5100001 AS INT64) AS `user_id`, "recovery" AS `email_type`, "c@example.test" AS `email`
UNION ALL
SELECT CAST(5100002 AS INT64) AS `user_id`, "personal" AS `email_type`, "d@example.test" AS `email`
UNION ALL
SELECT CAST(5100003 AS INT64) AS `user_id`, "business" AS `email_type`, "e@example.test" AS `email`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_emails` AS a GROUP BY 1
) AS 'practice_v2_facebook.user_emails: seed contents';

-- user_logins | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.user_logins` AS
SELECT CAST(5200123 AS INT64) AS `user_id`, DATETIME '2022-02-22 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200112 AS INT64) AS `user_id`, DATETIME '2022-03-15 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200245 AS INT64) AS `user_id`, DATETIME '2022-03-28 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200123 AS INT64) AS `user_id`, DATETIME '2022-05-01 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200725 AS INT64) AS `user_id`, DATETIME '2022-05-25 12:00:00' AS `login_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_logins`) = 5 AS 'practice_v2_facebook.user_logins: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_logins' AND LOWER(column_name) IN ('user_id', 'login_date')) = 2 AS 'practice_v2_facebook.user_logins: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5200123 AS INT64) AS `user_id`, DATETIME '2022-02-22 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200112 AS INT64) AS `user_id`, DATETIME '2022-03-15 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200245 AS INT64) AS `user_id`, DATETIME '2022-03-28 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200123 AS INT64) AS `user_id`, DATETIME '2022-05-01 12:00:00' AS `login_date`
UNION ALL
SELECT CAST(5200725 AS INT64) AS `user_id`, DATETIME '2022-05-25 12:00:00' AS `login_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.user_logins` AS a GROUP BY 1
) AS 'practice_v2_facebook.user_logins: seed contents';

-- friendships | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.friendships` AS
SELECT CAST(5300001 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300002 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300002 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300003 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300003 AS INT64) AS `id`, CAST(5300002 AS INT64) AS `user_id`, CAST(5300004 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300004 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300004 AS INT64) AS `friend_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.friendships`) = 4 AS 'practice_v2_facebook.friendships: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'friendships' AND LOWER(column_name) IN ('id', 'user_id', 'friend_id')) = 3 AS 'practice_v2_facebook.friendships: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5300001 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300002 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300002 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300003 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300003 AS INT64) AS `id`, CAST(5300002 AS INT64) AS `user_id`, CAST(5300004 AS INT64) AS `friend_id`
UNION ALL
SELECT CAST(5300004 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300004 AS INT64) AS `friend_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.friendships` AS a GROUP BY 1
) AS 'practice_v2_facebook.friendships: seed contents';

-- page_following | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.page_following` AS
SELECT CAST(5300001 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300011 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300002 AS INT64) AS `id`, CAST(5300002 AS INT64) AS `user_id`, CAST(5300012 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300003 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300012 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300004 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300013 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300005 AS INT64) AS `id`, CAST(5300004 AS INT64) AS `user_id`, CAST(5300011 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300006 AS INT64) AS `id`, CAST(5300004 AS INT64) AS `user_id`, CAST(5300013 AS INT64) AS `page_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.page_following`) = 6 AS 'practice_v2_facebook.page_following: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'page_following' AND LOWER(column_name) IN ('id', 'user_id', 'page_id')) = 3 AS 'practice_v2_facebook.page_following: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5300001 AS INT64) AS `id`, CAST(5300001 AS INT64) AS `user_id`, CAST(5300011 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300002 AS INT64) AS `id`, CAST(5300002 AS INT64) AS `user_id`, CAST(5300012 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300003 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300012 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300004 AS INT64) AS `id`, CAST(5300003 AS INT64) AS `user_id`, CAST(5300013 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300005 AS INT64) AS `id`, CAST(5300004 AS INT64) AS `user_id`, CAST(5300011 AS INT64) AS `page_id`
UNION ALL
SELECT CAST(5300006 AS INT64) AS `id`, CAST(5300004 AS INT64) AS `user_id`, CAST(5300013 AS INT64) AS `page_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.page_following` AS a GROUP BY 1
) AS 'practice_v2_facebook.page_following: seed contents';

-- event_attendance | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.event_attendance` AS
SELECT CAST(5400001 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400001 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`
UNION ALL
SELECT CAST(5400003 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "public" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400004 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "not_going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.event_attendance`) = 6 AS 'practice_v2_facebook.event_attendance: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'event_attendance' AND LOWER(column_name) IN ('user_id', 'event_id', 'event_type', 'attendance_status', 'event_date')) = 5 AS 'practice_v2_facebook.event_attendance: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5400001 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400001 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`
UNION ALL
SELECT CAST(5400003 AS INT64) AS `user_id`, CAST(5400010 AS INT64) AS `event_id`, "public" AS `event_type`, "going" AS `attendance_status`, DATE '2022-01-01' AS `event_date`
UNION ALL
SELECT CAST(5400004 AS INT64) AS `user_id`, CAST(5400011 AS INT64) AS `event_id`, "private" AS `event_type`, "not_going" AS `attendance_status`, DATE '2022-01-02' AS `event_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.event_attendance` AS a GROUP BY 1
) AS 'practice_v2_facebook.event_attendance: seed contents';

-- friendship_status | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.friendship_status` AS
SELECT CAST(5400001 AS INT64) AS `user_a_id`, CAST(5400002 AS INT64) AS `user_b_id`, "not_friends" AS `status`
UNION ALL
SELECT CAST(5400001 AS INT64) AS `user_a_id`, CAST(5400003 AS INT64) AS `user_b_id`, "friends" AS `status`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_a_id`, CAST(5400003 AS INT64) AS `user_b_id`, "not_friends" AS `status`
UNION ALL
SELECT CAST(5400003 AS INT64) AS `user_a_id`, CAST(5400004 AS INT64) AS `user_b_id`, "not_friends" AS `status`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.friendship_status`) = 4 AS 'practice_v2_facebook.friendship_status: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'friendship_status' AND LOWER(column_name) IN ('user_a_id', 'user_b_id', 'status')) = 3 AS 'practice_v2_facebook.friendship_status: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5400001 AS INT64) AS `user_a_id`, CAST(5400002 AS INT64) AS `user_b_id`, "not_friends" AS `status`
UNION ALL
SELECT CAST(5400001 AS INT64) AS `user_a_id`, CAST(5400003 AS INT64) AS `user_b_id`, "friends" AS `status`
UNION ALL
SELECT CAST(5400002 AS INT64) AS `user_a_id`, CAST(5400003 AS INT64) AS `user_b_id`, "not_friends" AS `status`
UNION ALL
SELECT CAST(5400003 AS INT64) AS `user_a_id`, CAST(5400004 AS INT64) AS `user_b_id`, "not_friends" AS `status`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.friendship_status` AS a GROUP BY 1
) AS 'practice_v2_facebook.friendship_status: seed contents';

-- users | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_facebook.users` AS
SELECT CAST(5500001 AS INT64) AS `user_id`, DATE '2022-06-01' AS `signup_date`, DATE '2022-06-05' AS `last_login`
UNION ALL
SELECT CAST(5500002 AS INT64) AS `user_id`, DATE '2022-06-02' AS `signup_date`, DATE '2022-07-20' AS `last_login`
UNION ALL
SELECT CAST(5500003 AS INT64) AS `user_id`, DATE '2022-06-08' AS `signup_date`, DATE '2022-06-20' AS `last_login`
UNION ALL
SELECT CAST(5500004 AS INT64) AS `user_id`, DATE '2022-06-09' AS `signup_date`, DATE '2022-07-10' AS `last_login`
UNION ALL
SELECT CAST(5500005 AS INT64) AS `user_id`, DATE '2022-06-14' AS `signup_date`, DATE '2022-07-01' AS `last_login`
UNION ALL
SELECT CAST(5500006 AS INT64) AS `user_id`, DATE '2022-06-20' AS `signup_date`, DATE '2022-06-22' AS `last_login`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.users`) = 6 AS 'practice_v2_facebook.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'signup_date', 'last_login')) = 3 AS 'practice_v2_facebook.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5500001 AS INT64) AS `user_id`, DATE '2022-06-01' AS `signup_date`, DATE '2022-06-05' AS `last_login`
UNION ALL
SELECT CAST(5500002 AS INT64) AS `user_id`, DATE '2022-06-02' AS `signup_date`, DATE '2022-07-20' AS `last_login`
UNION ALL
SELECT CAST(5500003 AS INT64) AS `user_id`, DATE '2022-06-08' AS `signup_date`, DATE '2022-06-20' AS `last_login`
UNION ALL
SELECT CAST(5500004 AS INT64) AS `user_id`, DATE '2022-06-09' AS `signup_date`, DATE '2022-07-10' AS `last_login`
UNION ALL
SELECT CAST(5500005 AS INT64) AS `user_id`, DATE '2022-06-14' AS `signup_date`, DATE '2022-07-01' AS `last_login`
UNION ALL
SELECT CAST(5500006 AS INT64) AS `user_id`, DATE '2022-06-20' AS `signup_date`, DATE '2022-06-22' AS `last_login`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_facebook.users` AS a GROUP BY 1
) AS 'practice_v2_facebook.users: seed contents';

-- measurements | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.measurements` AS
SELECT CAST(5931233 AS INT64) AS `measurement_id`, CAST(1109.51 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 09:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(5935211 AS INT64) AS `measurement_id`, CAST(1662.74 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 11:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(6323542 AS INT64) AS `measurement_id`, CAST(1246.24 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 13:15:00' AS `measurement_time`
UNION ALL
SELECT CAST(5943562 AS INT64) AS `measurement_id`, CAST(1124.5 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-11 15:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(6146462 AS INT64) AS `measurement_id`, CAST(1234.14 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-11 16:45:00' AS `measurement_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.measurements`) = 5 AS 'practice_v2_google.measurements: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'measurements' AND LOWER(column_name) IN ('measurement_id', 'measurement_value', 'measurement_time')) = 3 AS 'practice_v2_google.measurements: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5931233 AS INT64) AS `measurement_id`, CAST(1109.51 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 09:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(5935211 AS INT64) AS `measurement_id`, CAST(1662.74 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 11:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(6323542 AS INT64) AS `measurement_id`, CAST(1246.24 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-10 13:15:00' AS `measurement_time`
UNION ALL
SELECT CAST(5943562 AS INT64) AS `measurement_id`, CAST(1124.5 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-11 15:00:00' AS `measurement_time`
UNION ALL
SELECT CAST(6146462 AS INT64) AS `measurement_id`, CAST(1234.14 AS NUMERIC) AS `measurement_value`, DATETIME '2022-07-11 16:45:00' AS `measurement_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.measurements` AS a GROUP BY 1
) AS 'practice_v2_google.measurements: seed contents';

-- ugc_flags | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.ugc_flags` AS
SELECT CAST(5900101 AS INT64) AS `content_id`, CAST(5900001 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`
UNION ALL
SELECT CAST(5900110 AS INT64) AS `content_id`, CAST(5900002 AS INT64) AS `place_id`, "Misinformation" AS `content_tag`
UNION ALL
SELECT CAST(5900153 AS INT64) AS `content_id`, CAST(5900002 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`
UNION ALL
SELECT CAST(5900176 AS INT64) AS `content_id`, CAST(5900003 AS INT64) AS `place_id`, "Harassment" AS `content_tag`
UNION ALL
SELECT CAST(5900190 AS INT64) AS `content_id`, CAST(5900003 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.ugc_flags`) = 5 AS 'practice_v2_google.ugc_flags: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ugc_flags' AND LOWER(column_name) IN ('content_id', 'place_id', 'content_tag')) = 3 AS 'practice_v2_google.ugc_flags: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(5900101 AS INT64) AS `content_id`, CAST(5900001 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`
UNION ALL
SELECT CAST(5900110 AS INT64) AS `content_id`, CAST(5900002 AS INT64) AS `place_id`, "Misinformation" AS `content_tag`
UNION ALL
SELECT CAST(5900153 AS INT64) AS `content_id`, CAST(5900002 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`
UNION ALL
SELECT CAST(5900176 AS INT64) AS `content_id`, CAST(5900003 AS INT64) AS `place_id`, "Harassment" AS `content_tag`
UNION ALL
SELECT CAST(5900190 AS INT64) AS `content_id`, CAST(5900003 AS INT64) AS `place_id`, "Off-topic" AS `content_tag`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.ugc_flags` AS a GROUP BY 1
) AS 'practice_v2_google.ugc_flags: seed contents';

-- searches | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.searches` AS
SELECT CAST(6001001 AS INT64) AS `search_id`, CAST(6007654 AS INT64) AS `user_id`, DATETIME '2024-06-01 00:00:00' AS `search_date`, CAST(6003001 AS INT64) AS `category_id`, "chicken recipe" AS `query`
UNION ALL
SELECT CAST(6001002 AS INT64) AS `search_id`, CAST(6002346 AS INT64) AS `user_id`, DATETIME '2024-06-02 00:00:00' AS `search_date`, CAST(6003001 AS INT64) AS `category_id`, "vegan meal prep" AS `query`
UNION ALL
SELECT CAST(6001003 AS INT64) AS `search_id`, CAST(6008765 AS INT64) AS `user_id`, DATETIME '2024-06-03 00:00:00' AS `search_date`, CAST(6002001 AS INT64) AS `category_id`, "google stocks" AS `query`
UNION ALL
SELECT CAST(6001004 AS INT64) AS `search_id`, CAST(6009871 AS INT64) AS `user_id`, DATETIME '2024-07-01 00:00:00' AS `search_date`, CAST(6001001 AS INT64) AS `category_id`, "python tutorial" AS `query`
UNION ALL
SELECT CAST(6001005 AS INT64) AS `search_id`, CAST(6008760 AS INT64) AS `user_id`, DATETIME '2024-07-02 00:00:00' AS `search_date`, CAST(6002001 AS INT64) AS `category_id`, "tesla stocks" AS `query`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.searches`) = 5 AS 'practice_v2_google.searches: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'searches' AND LOWER(column_name) IN ('search_id', 'user_id', 'search_date', 'category_id', 'query')) = 5 AS 'practice_v2_google.searches: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6001001 AS INT64) AS `search_id`, CAST(6007654 AS INT64) AS `user_id`, DATETIME '2024-06-01 00:00:00' AS `search_date`, CAST(6003001 AS INT64) AS `category_id`, "chicken recipe" AS `query`
UNION ALL
SELECT CAST(6001002 AS INT64) AS `search_id`, CAST(6002346 AS INT64) AS `user_id`, DATETIME '2024-06-02 00:00:00' AS `search_date`, CAST(6003001 AS INT64) AS `category_id`, "vegan meal prep" AS `query`
UNION ALL
SELECT CAST(6001003 AS INT64) AS `search_id`, CAST(6008765 AS INT64) AS `user_id`, DATETIME '2024-06-03 00:00:00' AS `search_date`, CAST(6002001 AS INT64) AS `category_id`, "google stocks" AS `query`
UNION ALL
SELECT CAST(6001004 AS INT64) AS `search_id`, CAST(6009871 AS INT64) AS `user_id`, DATETIME '2024-07-01 00:00:00' AS `search_date`, CAST(6001001 AS INT64) AS `category_id`, "python tutorial" AS `query`
UNION ALL
SELECT CAST(6001005 AS INT64) AS `search_id`, CAST(6008760 AS INT64) AS `user_id`, DATETIME '2024-07-02 00:00:00' AS `search_date`, CAST(6002001 AS INT64) AS `category_id`, "tesla stocks" AS `query`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.searches` AS a GROUP BY 1
) AS 'practice_v2_google.searches: seed contents';

-- search_categories | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.search_categories` AS
SELECT CAST(6001001 AS INT64) AS `category_id`, "Programming Tutorials" AS `category_name`
UNION ALL
SELECT CAST(6002001 AS INT64) AS `category_id`, "Stock Market" AS `category_name`
UNION ALL
SELECT CAST(6003001 AS INT64) AS `category_id`, "Recipes" AS `category_name`
UNION ALL
SELECT CAST(6004001 AS INT64) AS `category_id`, "Sports News" AS `category_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_categories`) = 4 AS 'practice_v2_google.search_categories: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'search_categories' AND LOWER(column_name) IN ('category_id', 'category_name')) = 2 AS 'practice_v2_google.search_categories: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6001001 AS INT64) AS `category_id`, "Programming Tutorials" AS `category_name`
UNION ALL
SELECT CAST(6002001 AS INT64) AS `category_id`, "Stock Market" AS `category_name`
UNION ALL
SELECT CAST(6003001 AS INT64) AS `category_id`, "Recipes" AS `category_name`
UNION ALL
SELECT CAST(6004001 AS INT64) AS `category_id`, "Sports News" AS `category_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_categories` AS a GROUP BY 1
) AS 'practice_v2_google.search_categories: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.ad_clicks` AS
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100123 AS INT64) AS `user_id`, DATE '2024-06-08' AS `click_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100265 AS INT64) AS `user_id`, DATE '2024-06-10' AS `click_date`
UNION ALL
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100362 AS INT64) AS `user_id`, DATE '2024-06-18' AS `click_date`
UNION ALL
SELECT CAST(6101003 AS INT64) AS `ad_id`, CAST(6100192 AS INT64) AS `user_id`, DATE '2024-07-26' AS `click_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100981 AS INT64) AS `user_id`, DATE '2024-07-05' AS `click_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_clicks`) = 5 AS 'practice_v2_google.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('ad_id', 'user_id', 'click_date')) = 3 AS 'practice_v2_google.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100123 AS INT64) AS `user_id`, DATE '2024-06-08' AS `click_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100265 AS INT64) AS `user_id`, DATE '2024-06-10' AS `click_date`
UNION ALL
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100362 AS INT64) AS `user_id`, DATE '2024-06-18' AS `click_date`
UNION ALL
SELECT CAST(6101003 AS INT64) AS `ad_id`, CAST(6100192 AS INT64) AS `user_id`, DATE '2024-07-26' AS `click_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100981 AS INT64) AS `user_id`, DATE '2024-07-05' AS `click_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_google.ad_clicks: seed contents';

-- cart_additions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.cart_additions` AS
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100123 AS INT64) AS `user_id`, DATE '2024-06-08' AS `cart_date`
UNION ALL
SELECT CAST(6101003 AS INT64) AS `ad_id`, CAST(6100192 AS INT64) AS `user_id`, DATE '2024-07-26' AS `cart_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100265 AS INT64) AS `user_id`, DATE '2024-06-11' AS `cart_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.cart_additions`) = 3 AS 'practice_v2_google.cart_additions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cart_additions' AND LOWER(column_name) IN ('ad_id', 'user_id', 'cart_date')) = 3 AS 'practice_v2_google.cart_additions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6101001 AS INT64) AS `ad_id`, CAST(6100123 AS INT64) AS `user_id`, DATE '2024-06-08' AS `cart_date`
UNION ALL
SELECT CAST(6101003 AS INT64) AS `ad_id`, CAST(6100192 AS INT64) AS `user_id`, DATE '2024-07-26' AS `cart_date`
UNION ALL
SELECT CAST(6101002 AS INT64) AS `ad_id`, CAST(6100265 AS INT64) AS `user_id`, DATE '2024-06-11' AS `cart_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.cart_additions` AS a GROUP BY 1
) AS 'practice_v2_google.cart_additions: seed contents';

-- ad_group_daily_stats | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.ad_group_daily_stats` AS
SELECT CAST(6204325 AS INT64) AS `click_id`, DATE '2024-06-08' AS `date`, CAST(6201302 AS INT64) AS `campaign_id`, CAST(6202001 AS INT64) AS `ad_group_id`, CAST(50 AS INT64) AS `clicks`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204637 AS INT64) AS `click_id`, DATE '2024-06-10' AS `date`, CAST(6201403 AS INT64) AS `campaign_id`, CAST(6202002 AS INT64) AS `ad_group_id`, CAST(65 AS INT64) AS `clicks`, CAST(130 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204876 AS INT64) AS `click_id`, DATE '2024-06-18' AS `date`, CAST(6201302 AS INT64) AS `campaign_id`, CAST(6202001 AS INT64) AS `ad_group_id`, CAST(70 AS INT64) AS `clicks`, CAST(140 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204531 AS INT64) AS `click_id`, DATE '2024-07-05' AS `date`, CAST(6201604 AS INT64) AS `campaign_id`, CAST(6203001 AS INT64) AS `ad_group_id`, CAST(80 AS INT64) AS `clicks`, CAST(200 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204749 AS INT64) AS `click_id`, DATE '2024-07-05' AS `date`, CAST(6201604 AS INT64) AS `campaign_id`, CAST(6202002 AS INT64) AS `ad_group_id`, CAST(75 AS INT64) AS `clicks`, CAST(180 AS NUMERIC) AS `cost`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_group_daily_stats`) = 5 AS 'practice_v2_google.ad_group_daily_stats: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_group_daily_stats' AND LOWER(column_name) IN ('click_id', 'date', 'campaign_id', 'ad_group_id', 'clicks', 'cost')) = 6 AS 'practice_v2_google.ad_group_daily_stats: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6204325 AS INT64) AS `click_id`, DATE '2024-06-08' AS `date`, CAST(6201302 AS INT64) AS `campaign_id`, CAST(6202001 AS INT64) AS `ad_group_id`, CAST(50 AS INT64) AS `clicks`, CAST(100 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204637 AS INT64) AS `click_id`, DATE '2024-06-10' AS `date`, CAST(6201403 AS INT64) AS `campaign_id`, CAST(6202002 AS INT64) AS `ad_group_id`, CAST(65 AS INT64) AS `clicks`, CAST(130 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204876 AS INT64) AS `click_id`, DATE '2024-06-18' AS `date`, CAST(6201302 AS INT64) AS `campaign_id`, CAST(6202001 AS INT64) AS `ad_group_id`, CAST(70 AS INT64) AS `clicks`, CAST(140 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204531 AS INT64) AS `click_id`, DATE '2024-07-05' AS `date`, CAST(6201604 AS INT64) AS `campaign_id`, CAST(6203001 AS INT64) AS `ad_group_id`, CAST(80 AS INT64) AS `clicks`, CAST(200 AS NUMERIC) AS `cost`
UNION ALL
SELECT CAST(6204749 AS INT64) AS `click_id`, DATE '2024-07-05' AS `date`, CAST(6201604 AS INT64) AS `campaign_id`, CAST(6202002 AS INT64) AS `ad_group_id`, CAST(75 AS INT64) AS `clicks`, CAST(180 AS NUMERIC) AS `cost`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.ad_group_daily_stats` AS a GROUP BY 1
) AS 'practice_v2_google.ad_group_daily_stats: seed contents';

-- app_customers | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.app_customers` AS
SELECT CAST(6300001 AS INT64) AS `customer_id`, "John" AS `first_name`, "Doe" AS `last_name`, "Tinder" AS `app`
UNION ALL
SELECT CAST(6300002 AS INT64) AS `customer_id`, "Jane" AS `first_name`, "Smith" AS `last_name`, "CandyCrush" AS `app`
UNION ALL
SELECT CAST(6300003 AS INT64) AS `customer_id`, "Jack" AS `first_name`, "Brown" AS `last_name`, "Fortnite" AS `app`
UNION ALL
SELECT CAST(6300004 AS INT64) AS `customer_id`, "Emily" AS `first_name`, "Johnson" AS `last_name`, "Uber" AS `app`
UNION ALL
SELECT CAST(6300005 AS INT64) AS `customer_id`, "Jake" AS `first_name`, "Kenny" AS `last_name`, "Google Music" AS `app`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.app_customers`) = 5 AS 'practice_v2_google.app_customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'app_customers' AND LOWER(column_name) IN ('customer_id', 'first_name', 'last_name', 'app')) = 4 AS 'practice_v2_google.app_customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6300001 AS INT64) AS `customer_id`, "John" AS `first_name`, "Doe" AS `last_name`, "Tinder" AS `app`
UNION ALL
SELECT CAST(6300002 AS INT64) AS `customer_id`, "Jane" AS `first_name`, "Smith" AS `last_name`, "CandyCrush" AS `app`
UNION ALL
SELECT CAST(6300003 AS INT64) AS `customer_id`, "Jack" AS `first_name`, "Brown" AS `last_name`, "Fortnite" AS `app`
UNION ALL
SELECT CAST(6300004 AS INT64) AS `customer_id`, "Emily" AS `first_name`, "Johnson" AS `last_name`, "Uber" AS `app`
UNION ALL
SELECT CAST(6300005 AS INT64) AS `customer_id`, "Jake" AS `first_name`, "Kenny" AS `last_name`, "Google Music" AS `app`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.app_customers` AS a GROUP BY 1
) AS 'practice_v2_google.app_customers: seed contents';

-- app_purchases | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.app_purchases` AS
SELECT CAST(6300101 AS INT64) AS `purchase_id`, CAST(6300001 AS INT64) AS `customer_id`, CAST(79.99 AS NUMERIC) AS `price`, DATE '2024-02-23' AS `date`
UNION ALL
SELECT CAST(6300102 AS INT64) AS `purchase_id`, CAST(6300002 AS INT64) AS `customer_id`, CAST(49.99 AS NUMERIC) AS `price`, DATE '2024-03-18' AS `date`
UNION ALL
SELECT CAST(6300103 AS INT64) AS `purchase_id`, CAST(6300003 AS INT64) AS `customer_id`, CAST(89.99 AS NUMERIC) AS `price`, DATE '2024-06-08' AS `date`
UNION ALL
SELECT CAST(6300104 AS INT64) AS `purchase_id`, CAST(6300004 AS INT64) AS `customer_id`, CAST(119.99 AS NUMERIC) AS `price`, DATE '2024-07-05' AS `date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.app_purchases`) = 4 AS 'practice_v2_google.app_purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'app_purchases' AND LOWER(column_name) IN ('purchase_id', 'customer_id', 'price', 'date')) = 4 AS 'practice_v2_google.app_purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6300101 AS INT64) AS `purchase_id`, CAST(6300001 AS INT64) AS `customer_id`, CAST(79.99 AS NUMERIC) AS `price`, DATE '2024-02-23' AS `date`
UNION ALL
SELECT CAST(6300102 AS INT64) AS `purchase_id`, CAST(6300002 AS INT64) AS `customer_id`, CAST(49.99 AS NUMERIC) AS `price`, DATE '2024-03-18' AS `date`
UNION ALL
SELECT CAST(6300103 AS INT64) AS `purchase_id`, CAST(6300003 AS INT64) AS `customer_id`, CAST(89.99 AS NUMERIC) AS `price`, DATE '2024-06-08' AS `date`
UNION ALL
SELECT CAST(6300104 AS INT64) AS `purchase_id`, CAST(6300004 AS INT64) AS `customer_id`, CAST(119.99 AS NUMERIC) AS `price`, DATE '2024-07-05' AS `date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.app_purchases` AS a GROUP BY 1
) AS 'practice_v2_google.app_purchases: seed contents';

-- search_quality | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.search_quality` AS
SELECT "US" AS `country`, CAST(1000 AS INT64) AS `num_search`, CAST(0.11 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "US" AS `country`, CAST(2000 AS INT64) AS `num_search`, CAST(0.04 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "UK" AS `country`, CAST(500 AS INT64) AS `num_search`, CAST(0.03 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "UK" AS `country`, CAST(100 AS INT64) AS `num_search`, CAST(0.2 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "CA" AS `country`, CAST(100 AS INT64) AS `num_search`, CAST(0.01 AS NUMERIC) AS `invalid_result_pct`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_quality`) = 5 AS 'practice_v2_google.search_quality: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'search_quality' AND LOWER(column_name) IN ('country', 'num_search', 'invalid_result_pct')) = 3 AS 'practice_v2_google.search_quality: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "US" AS `country`, CAST(1000 AS INT64) AS `num_search`, CAST(0.11 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "US" AS `country`, CAST(2000 AS INT64) AS `num_search`, CAST(0.04 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "UK" AS `country`, CAST(500 AS INT64) AS `num_search`, CAST(0.03 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "UK" AS `country`, CAST(100 AS INT64) AS `num_search`, CAST(0.2 AS NUMERIC) AS `invalid_result_pct`
UNION ALL
SELECT "CA" AS `country`, CAST(100 AS INT64) AS `num_search`, CAST(0.01 AS NUMERIC) AS `invalid_result_pct`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_quality` AS a GROUP BY 1
) AS 'practice_v2_google.search_quality: seed contents';

-- staffing | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.staffing` AS
SELECT CAST(6500001 AS INT64) AS `employee_id`, CAST(6500100 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500001 AS INT64) AS `employee_id`, CAST(6500101 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500002 AS INT64) AS `employee_id`, CAST(6500102 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500003 AS INT64) AS `employee_id`, CAST(6500103 AS INT64) AS `job_id`, FALSE AS `is_consultant`
UNION ALL
SELECT CAST(6500004 AS INT64) AS `employee_id`, CAST(6500104 AS INT64) AS `job_id`, TRUE AS `is_consultant`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.staffing`) = 5 AS 'practice_v2_google.staffing: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'staffing' AND LOWER(column_name) IN ('employee_id', 'job_id', 'is_consultant')) = 3 AS 'practice_v2_google.staffing: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6500001 AS INT64) AS `employee_id`, CAST(6500100 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500001 AS INT64) AS `employee_id`, CAST(6500101 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500002 AS INT64) AS `employee_id`, CAST(6500102 AS INT64) AS `job_id`, TRUE AS `is_consultant`
UNION ALL
SELECT CAST(6500003 AS INT64) AS `employee_id`, CAST(6500103 AS INT64) AS `job_id`, FALSE AS `is_consultant`
UNION ALL
SELECT CAST(6500004 AS INT64) AS `employee_id`, CAST(6500104 AS INT64) AS `job_id`, TRUE AS `is_consultant`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.staffing` AS a GROUP BY 1
) AS 'practice_v2_google.staffing: seed contents';

-- consulting_engagements | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.consulting_engagements` AS
SELECT CAST(6500100 AS INT64) AS `job_id`, DATE '2021-01-01' AS `start_date`, DATE '2021-02-01' AS `end_date`
UNION ALL
SELECT CAST(6500101 AS INT64) AS `job_id`, DATE '2021-04-01' AS `start_date`, DATE '2021-05-01' AS `end_date`
UNION ALL
SELECT CAST(6500102 AS INT64) AS `job_id`, DATE '2021-07-01' AS `start_date`, DATE '2021-09-01' AS `end_date`
UNION ALL
SELECT CAST(6500103 AS INT64) AS `job_id`, DATE '2021-01-01' AS `start_date`, DATE '2021-01-10' AS `end_date`
UNION ALL
SELECT CAST(6500104 AS INT64) AS `job_id`, DATE '2021-12-01' AS `start_date`, DATE '2021-12-31' AS `end_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.consulting_engagements`) = 5 AS 'practice_v2_google.consulting_engagements: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'consulting_engagements' AND LOWER(column_name) IN ('job_id', 'start_date', 'end_date')) = 3 AS 'practice_v2_google.consulting_engagements: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6500100 AS INT64) AS `job_id`, DATE '2021-01-01' AS `start_date`, DATE '2021-02-01' AS `end_date`
UNION ALL
SELECT CAST(6500101 AS INT64) AS `job_id`, DATE '2021-04-01' AS `start_date`, DATE '2021-05-01' AS `end_date`
UNION ALL
SELECT CAST(6500102 AS INT64) AS `job_id`, DATE '2021-07-01' AS `start_date`, DATE '2021-09-01' AS `end_date`
UNION ALL
SELECT CAST(6500103 AS INT64) AS `job_id`, DATE '2021-01-01' AS `start_date`, DATE '2021-01-10' AS `end_date`
UNION ALL
SELECT CAST(6500104 AS INT64) AS `job_id`, DATE '2021-12-01' AS `start_date`, DATE '2021-12-31' AS `end_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.consulting_engagements` AS a GROUP BY 1
) AS 'practice_v2_google.consulting_engagements: seed contents';

-- search_frequency | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.search_frequency` AS
SELECT CAST(1 AS INT64) AS `searches`, CAST(2 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(2 AS INT64) AS `searches`, CAST(2 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(3 AS INT64) AS `searches`, CAST(3 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(4 AS INT64) AS `searches`, CAST(1 AS INT64) AS `num_users`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_frequency`) = 4 AS 'practice_v2_google.search_frequency: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'search_frequency' AND LOWER(column_name) IN ('searches', 'num_users')) = 2 AS 'practice_v2_google.search_frequency: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `searches`, CAST(2 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(2 AS INT64) AS `searches`, CAST(2 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(3 AS INT64) AS `searches`, CAST(3 AS INT64) AS `num_users`
UNION ALL
SELECT CAST(4 AS INT64) AS `searches`, CAST(1 AS INT64) AS `num_users`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.search_frequency` AS a GROUP BY 1
) AS 'practice_v2_google.search_frequency: seed contents';

-- employee_reporting | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_google.employee_reporting` AS
SELECT CAST(6700001 AS INT64) AS `emp_id`, CAST(6700101 AS INT64) AS `manager_id`, "Duyen" AS `manager_name`
UNION ALL
SELECT CAST(6700101 AS INT64) AS `emp_id`, CAST(6701001 AS INT64) AS `manager_id`, "Rick" AS `manager_name`
UNION ALL
SELECT CAST(6700103 AS INT64) AS `emp_id`, CAST(6701001 AS INT64) AS `manager_id`, "Rick" AS `manager_name`
UNION ALL
SELECT CAST(6701001 AS INT64) AS `emp_id`, CAST(6701008 AS INT64) AS `manager_id`, "John" AS `manager_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.employee_reporting`) = 4 AS 'practice_v2_google.employee_reporting: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_google.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employee_reporting' AND LOWER(column_name) IN ('emp_id', 'manager_id', 'manager_name')) = 3 AS 'practice_v2_google.employee_reporting: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6700001 AS INT64) AS `emp_id`, CAST(6700101 AS INT64) AS `manager_id`, "Duyen" AS `manager_name`
UNION ALL
SELECT CAST(6700101 AS INT64) AS `emp_id`, CAST(6701001 AS INT64) AS `manager_id`, "Rick" AS `manager_name`
UNION ALL
SELECT CAST(6700103 AS INT64) AS `emp_id`, CAST(6701001 AS INT64) AS `manager_id`, "Rick" AS `manager_name`
UNION ALL
SELECT CAST(6701001 AS INT64) AS `emp_id`, CAST(6701008 AS INT64) AS `manager_id`, "John" AS `manager_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_google.employee_reporting` AS a GROUP BY 1
) AS 'practice_v2_google.employee_reporting: seed contents';

-- query_logs | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_ibm.query_logs` AS
SELECT CAST(6800226 AS INT64) AS `employee_id`, CAST(7656987 AS INT64) AS `query_id`, DATETIME '2023-07-01 01:04:43' AS `query_starttime`, CAST(2698 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800132 AS INT64) AS `employee_id`, CAST(7086115 AS INT64) AS `query_id`, DATETIME '2023-07-01 03:25:12' AS `query_starttime`, CAST(2705 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800221 AS INT64) AS `employee_id`, CAST(6833683 AS INT64) AS `query_id`, DATETIME '2023-07-01 04:34:38' AS `query_starttime`, CAST(91 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800240 AS INT64) AS `employee_id`, CAST(6817745 AS INT64) AS `query_id`, DATETIME '2023-07-01 14:33:47' AS `query_starttime`, CAST(2093 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800110 AS INT64) AS `employee_id`, CAST(7213477 AS INT64) AS `query_id`, DATETIME '2023-07-02 10:55:14' AS `query_starttime`, CAST(470 AS INT64) AS `execution_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.query_logs`) = 5 AS 'practice_v2_ibm.query_logs: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'query_logs' AND LOWER(column_name) IN ('employee_id', 'query_id', 'query_starttime', 'execution_time')) = 4 AS 'practice_v2_ibm.query_logs: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6800226 AS INT64) AS `employee_id`, CAST(7656987 AS INT64) AS `query_id`, DATETIME '2023-07-01 01:04:43' AS `query_starttime`, CAST(2698 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800132 AS INT64) AS `employee_id`, CAST(7086115 AS INT64) AS `query_id`, DATETIME '2023-07-01 03:25:12' AS `query_starttime`, CAST(2705 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800221 AS INT64) AS `employee_id`, CAST(6833683 AS INT64) AS `query_id`, DATETIME '2023-07-01 04:34:38' AS `query_starttime`, CAST(91 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800240 AS INT64) AS `employee_id`, CAST(6817745 AS INT64) AS `query_id`, DATETIME '2023-07-01 14:33:47' AS `query_starttime`, CAST(2093 AS INT64) AS `execution_time`
UNION ALL
SELECT CAST(6800110 AS INT64) AS `employee_id`, CAST(7213477 AS INT64) AS `query_id`, DATETIME '2023-07-02 10:55:14' AS `query_starttime`, CAST(470 AS INT64) AS `execution_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.query_logs` AS a GROUP BY 1
) AS 'practice_v2_ibm.query_logs: seed contents';

-- employees | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_ibm.employees` AS
SELECT CAST(6800001 AS INT64) AS `employee_id`, "Judas Beardon" AS `full_name`, "Male" AS `gender`
UNION ALL
SELECT CAST(6800002 AS INT64) AS `employee_id`, "Lainey Franciotti" AS `full_name`, "Female" AS `gender`
UNION ALL
SELECT CAST(6800003 AS INT64) AS `employee_id`, "Ashbey Strahan" AS `full_name`, "Male" AS `gender`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.employees`) = 3 AS 'practice_v2_ibm.employees: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employees' AND LOWER(column_name) IN ('employee_id', 'full_name', 'gender')) = 3 AS 'practice_v2_ibm.employees: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(6800001 AS INT64) AS `employee_id`, "Judas Beardon" AS `full_name`, "Male" AS `gender`
UNION ALL
SELECT CAST(6800002 AS INT64) AS `employee_id`, "Lainey Franciotti" AS `full_name`, "Female" AS `gender`
UNION ALL
SELECT CAST(6800003 AS INT64) AS `employee_id`, "Ashbey Strahan" AS `full_name`, "Male" AS `gender`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_ibm.employees` AS a GROUP BY 1
) AS 'practice_v2_ibm.employees: seed contents';

-- job_applications | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.job_applications` AS
SELECT CAST(7706871 AS INT64) AS `application_id`, CAST(7700876 AS INT64) AS `user_id`, CAST(7704051 AS INT64) AS `job_id`, DATE '2022-02-05' AS `apply_date`
UNION ALL
SELECT CAST(7709862 AS INT64) AS `application_id`, CAST(7700375 AS INT64) AS `user_id`, CAST(7709562 AS INT64) AS `job_id`, DATE '2022-02-11' AS `apply_date`
UNION ALL
SELECT CAST(7703793 AS INT64) AS `application_id`, CAST(7700962 AS INT64) AS `user_id`, CAST(7703861 AS INT64) AS `job_id`, DATE '2022-02-17' AS `apply_date`
UNION ALL
SELECT CAST(7708752 AS INT64) AS `application_id`, CAST(7700792 AS INT64) AS `user_id`, CAST(7704051 AS INT64) AS `job_id`, DATE '2022-03-26' AS `apply_date`
UNION ALL
SELECT CAST(7706217 AS INT64) AS `application_id`, CAST(7700481 AS INT64) AS `user_id`, CAST(7709562 AS INT64) AS `job_id`, DATE '2022-03-05' AS `apply_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.job_applications`) = 5 AS 'practice_v2_linkedin.job_applications: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'job_applications' AND LOWER(column_name) IN ('application_id', 'user_id', 'job_id', 'apply_date')) = 4 AS 'practice_v2_linkedin.job_applications: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(7706871 AS INT64) AS `application_id`, CAST(7700876 AS INT64) AS `user_id`, CAST(7704051 AS INT64) AS `job_id`, DATE '2022-02-05' AS `apply_date`
UNION ALL
SELECT CAST(7709862 AS INT64) AS `application_id`, CAST(7700375 AS INT64) AS `user_id`, CAST(7709562 AS INT64) AS `job_id`, DATE '2022-02-11' AS `apply_date`
UNION ALL
SELECT CAST(7703793 AS INT64) AS `application_id`, CAST(7700962 AS INT64) AS `user_id`, CAST(7703861 AS INT64) AS `job_id`, DATE '2022-02-17' AS `apply_date`
UNION ALL
SELECT CAST(7708752 AS INT64) AS `application_id`, CAST(7700792 AS INT64) AS `user_id`, CAST(7704051 AS INT64) AS `job_id`, DATE '2022-03-26' AS `apply_date`
UNION ALL
SELECT CAST(7706217 AS INT64) AS `application_id`, CAST(7700481 AS INT64) AS `user_id`, CAST(7709562 AS INT64) AS `job_id`, DATE '2022-03-05' AS `apply_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.job_applications` AS a GROUP BY 1
) AS 'practice_v2_linkedin.job_applications: seed contents';

-- network_users | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.network_users` AS
SELECT CAST(7800001 AS INT64) AS `user_id`, "John Smith" AS `name`
UNION ALL
SELECT CAST(7800002 AS INT64) AS `user_id`, "Jane Doe" AS `name`
UNION ALL
SELECT CAST(7800003 AS INT64) AS `user_id`, "Mark Johnson" AS `name`
UNION ALL
SELECT CAST(7800004 AS INT64) AS `user_id`, "Sarah Robinson" AS `name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.network_users`) = 4 AS 'practice_v2_linkedin.network_users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'network_users' AND LOWER(column_name) IN ('user_id', 'name')) = 2 AS 'practice_v2_linkedin.network_users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(7800001 AS INT64) AS `user_id`, "John Smith" AS `name`
UNION ALL
SELECT CAST(7800002 AS INT64) AS `user_id`, "Jane Doe" AS `name`
UNION ALL
SELECT CAST(7800003 AS INT64) AS `user_id`, "Mark Johnson" AS `name`
UNION ALL
SELECT CAST(7800004 AS INT64) AS `user_id`, "Sarah Robinson" AS `name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.network_users` AS a GROUP BY 1
) AS 'practice_v2_linkedin.network_users: seed contents';

-- connections | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.connections` AS
SELECT CAST(7800101 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800002 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800102 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800003 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800103 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800004 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800104 AS INT64) AS `connection_id`, CAST(7800002 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800105 AS INT64) AS `connection_id`, CAST(7800002 AS INT64) AS `user_id`, CAST(7800003 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800106 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800107 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800002 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800108 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800004 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800109 AS INT64) AS `connection_id`, CAST(7800004 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.connections`) = 9 AS 'practice_v2_linkedin.connections: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'connections' AND LOWER(column_name) IN ('connection_id', 'user_id', 'connected_user_id')) = 3 AS 'practice_v2_linkedin.connections: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(7800101 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800002 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800102 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800003 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800103 AS INT64) AS `connection_id`, CAST(7800001 AS INT64) AS `user_id`, CAST(7800004 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800104 AS INT64) AS `connection_id`, CAST(7800002 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800105 AS INT64) AS `connection_id`, CAST(7800002 AS INT64) AS `user_id`, CAST(7800003 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800106 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800107 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800002 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800108 AS INT64) AS `connection_id`, CAST(7800003 AS INT64) AS `user_id`, CAST(7800004 AS INT64) AS `connected_user_id`
UNION ALL
SELECT CAST(7800109 AS INT64) AS `connection_id`, CAST(7800004 AS INT64) AS `user_id`, CAST(7800001 AS INT64) AS `connected_user_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.connections` AS a GROUP BY 1
) AS 'practice_v2_linkedin.connections: seed contents';

-- employee_companies | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_linkedin.employee_companies` AS
SELECT CAST(10 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(10 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.employee_companies`) = 5 AS 'practice_v2_linkedin.employee_companies: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employee_companies' AND LOWER(column_name) IN ('company_id', 'followers')) = 2 AS 'practice_v2_linkedin.employee_companies: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(30 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(10 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
UNION ALL
SELECT CAST(20 AS INT64) AS `company_id`, CAST(NULL AS INT64) AS `followers`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_linkedin.employee_companies` AS a GROUP BY 1
) AS 'practice_v2_linkedin.employee_companies: seed contents';

-- rides | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_lyft.rides` AS
SELECT CAST(8000001 AS INT64) AS `id`, CAST(8000001 AS INT64) AS `user_id`, CAST(10 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000002 AS INT64) AS `id`, CAST(8000001 AS INT64) AS `user_id`, CAST(12 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000003 AS INT64) AS `id`, CAST(8000002 AS INT64) AS `user_id`, CAST(25 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000004 AS INT64) AS `id`, CAST(8000003 AS INT64) AS `user_id`, CAST(12 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000005 AS INT64) AS `id`, CAST(8000003 AS INT64) AS `user_id`, CAST(13 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000006 AS INT64) AS `id`, CAST(8000004 AS INT64) AS `user_id`, CAST(7 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000007 AS INT64) AS `id`, CAST(8000005 AS INT64) AS `user_id`, CAST(5 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000008 AS INT64) AS `id`, CAST(8000099 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000009 AS INT64) AS `id`, CAST(8000006 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000010 AS INT64) AS `id`, CAST(8000007 AS INT64) AS `user_id`, CAST(31 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000011 AS INT64) AS `id`, CAST(8000008 AS INT64) AS `user_id`, CAST(15 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000012 AS INT64) AS `id`, CAST(8000009 AS INT64) AS `user_id`, CAST(17 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000013 AS INT64) AS `id`, CAST(8000010 AS INT64) AS `user_id`, CAST(18 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000014 AS INT64) AS `id`, CAST(8000011 AS INT64) AS `user_id`, CAST(19 AS NUMERIC) AS `distance`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.rides`) = 14 AS 'practice_v2_lyft.rides: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'rides' AND LOWER(column_name) IN ('id', 'user_id', 'distance')) = 3 AS 'practice_v2_lyft.rides: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8000001 AS INT64) AS `id`, CAST(8000001 AS INT64) AS `user_id`, CAST(10 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000002 AS INT64) AS `id`, CAST(8000001 AS INT64) AS `user_id`, CAST(12 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000003 AS INT64) AS `id`, CAST(8000002 AS INT64) AS `user_id`, CAST(25 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000004 AS INT64) AS `id`, CAST(8000003 AS INT64) AS `user_id`, CAST(12 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000005 AS INT64) AS `id`, CAST(8000003 AS INT64) AS `user_id`, CAST(13 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000006 AS INT64) AS `id`, CAST(8000004 AS INT64) AS `user_id`, CAST(7 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000007 AS INT64) AS `id`, CAST(8000005 AS INT64) AS `user_id`, CAST(5 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000008 AS INT64) AS `id`, CAST(8000099 AS INT64) AS `user_id`, CAST(20 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000009 AS INT64) AS `id`, CAST(8000006 AS INT64) AS `user_id`, CAST(30 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000010 AS INT64) AS `id`, CAST(8000007 AS INT64) AS `user_id`, CAST(31 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000011 AS INT64) AS `id`, CAST(8000008 AS INT64) AS `user_id`, CAST(15 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000012 AS INT64) AS `id`, CAST(8000009 AS INT64) AS `user_id`, CAST(17 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000013 AS INT64) AS `id`, CAST(8000010 AS INT64) AS `user_id`, CAST(18 AS NUMERIC) AS `distance`
UNION ALL
SELECT CAST(8000014 AS INT64) AS `id`, CAST(8000011 AS INT64) AS `user_id`, CAST(19 AS NUMERIC) AS `distance`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.rides` AS a GROUP BY 1
) AS 'practice_v2_lyft.rides: seed contents';

-- users | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_lyft.users` AS
SELECT CAST(8000001 AS INT64) AS `id`, "Ada" AS `name`
UNION ALL
SELECT CAST(8000002 AS INT64) AS `id`, "Ben" AS `name`
UNION ALL
SELECT CAST(8000003 AS INT64) AS `id`, "Cia" AS `name`
UNION ALL
SELECT CAST(8000004 AS INT64) AS `id`, "Dan" AS `name`
UNION ALL
SELECT CAST(8000005 AS INT64) AS `id`, "Eli" AS `name`
UNION ALL
SELECT CAST(8000006 AS INT64) AS `id`, "Fay" AS `name`
UNION ALL
SELECT CAST(8000007 AS INT64) AS `id`, "Gus" AS `name`
UNION ALL
SELECT CAST(8000008 AS INT64) AS `id`, "Hana" AS `name`
UNION ALL
SELECT CAST(8000009 AS INT64) AS `id`, "Ira" AS `name`
UNION ALL
SELECT CAST(8000010 AS INT64) AS `id`, "Jen" AS `name`
UNION ALL
SELECT CAST(8000011 AS INT64) AS `id`, "Kai" AS `name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.users`) = 11 AS 'practice_v2_lyft.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('id', 'name')) = 2 AS 'practice_v2_lyft.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8000001 AS INT64) AS `id`, "Ada" AS `name`
UNION ALL
SELECT CAST(8000002 AS INT64) AS `id`, "Ben" AS `name`
UNION ALL
SELECT CAST(8000003 AS INT64) AS `id`, "Cia" AS `name`
UNION ALL
SELECT CAST(8000004 AS INT64) AS `id`, "Dan" AS `name`
UNION ALL
SELECT CAST(8000005 AS INT64) AS `id`, "Eli" AS `name`
UNION ALL
SELECT CAST(8000006 AS INT64) AS `id`, "Fay" AS `name`
UNION ALL
SELECT CAST(8000007 AS INT64) AS `id`, "Gus" AS `name`
UNION ALL
SELECT CAST(8000008 AS INT64) AS `id`, "Hana" AS `name`
UNION ALL
SELECT CAST(8000009 AS INT64) AS `id`, "Ira" AS `name`
UNION ALL
SELECT CAST(8000010 AS INT64) AS `id`, "Jen" AS `name`
UNION ALL
SELECT CAST(8000011 AS INT64) AS `id`, "Kai" AS `name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_lyft.users` AS a GROUP BY 1
) AS 'practice_v2_lyft.users: seed contents';

-- pizza_toppings | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_mckinsey.pizza_toppings` AS
SELECT "Pepperoni" AS `topping_name`, CAST(1.5 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Mushrooms" AS `topping_name`, CAST(0.8 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Sausage" AS `topping_name`, CAST(1.2 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Onions" AS `topping_name`, CAST(0.4 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Olives" AS `topping_name`, CAST(0.7 AS NUMERIC) AS `ingredient_cost`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_mckinsey.pizza_toppings`) = 5 AS 'practice_v2_mckinsey.pizza_toppings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_mckinsey.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'pizza_toppings' AND LOWER(column_name) IN ('topping_name', 'ingredient_cost')) = 2 AS 'practice_v2_mckinsey.pizza_toppings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "Pepperoni" AS `topping_name`, CAST(1.5 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Mushrooms" AS `topping_name`, CAST(0.8 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Sausage" AS `topping_name`, CAST(1.2 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Onions" AS `topping_name`, CAST(0.4 AS NUMERIC) AS `ingredient_cost`
UNION ALL
SELECT "Olives" AS `topping_name`, CAST(0.7 AS NUMERIC) AS `ingredient_cost`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_mckinsey.pizza_toppings` AS a GROUP BY 1
) AS 'practice_v2_mckinsey.pizza_toppings: seed contents';

-- cloud_purchases | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.cloud_purchases` AS
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500001 AS INT64) AS `product_id`, CAST(1000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500003 AS INT64) AS `product_id`, CAST(2000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500005 AS INT64) AS `product_id`, CAST(1500 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `customer_id`, CAST(8500002 AS INT64) AS `product_id`, CAST(3000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `customer_id`, CAST(8500006 AS INT64) AS `product_id`, CAST(2000 AS INT64) AS `amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.cloud_purchases`) = 5 AS 'practice_v2_microsoft.cloud_purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cloud_purchases' AND LOWER(column_name) IN ('customer_id', 'product_id', 'amount')) = 3 AS 'practice_v2_microsoft.cloud_purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500001 AS INT64) AS `product_id`, CAST(1000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500003 AS INT64) AS `product_id`, CAST(2000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500001 AS INT64) AS `customer_id`, CAST(8500005 AS INT64) AS `product_id`, CAST(1500 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `customer_id`, CAST(8500002 AS INT64) AS `product_id`, CAST(3000 AS INT64) AS `amount`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `customer_id`, CAST(8500006 AS INT64) AS `product_id`, CAST(2000 AS INT64) AS `amount`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.cloud_purchases` AS a GROUP BY 1
) AS 'practice_v2_microsoft.cloud_purchases: seed contents';

-- cloud_products | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.cloud_products` AS
SELECT CAST(8500001 AS INT64) AS `product_id`, "Analytics" AS `product_category`, "Azure Databricks" AS `product_name`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `product_id`, "Analytics" AS `product_category`, "Azure Stream Analytics" AS `product_name`
UNION ALL
SELECT CAST(8500004 AS INT64) AS `product_id`, "Containers" AS `product_category`, "Azure Kubernetes Service" AS `product_name`
UNION ALL
SELECT CAST(8500005 AS INT64) AS `product_id`, "Containers" AS `product_category`, "Azure Service Fabric" AS `product_name`
UNION ALL
SELECT CAST(8500006 AS INT64) AS `product_id`, "Compute" AS `product_category`, "Virtual Machines" AS `product_name`
UNION ALL
SELECT CAST(8500007 AS INT64) AS `product_id`, "Compute" AS `product_category`, "Azure Functions" AS `product_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.cloud_products`) = 6 AS 'practice_v2_microsoft.cloud_products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cloud_products' AND LOWER(column_name) IN ('product_id', 'product_category', 'product_name')) = 3 AS 'practice_v2_microsoft.cloud_products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8500001 AS INT64) AS `product_id`, "Analytics" AS `product_category`, "Azure Databricks" AS `product_name`
UNION ALL
SELECT CAST(8500002 AS INT64) AS `product_id`, "Analytics" AS `product_category`, "Azure Stream Analytics" AS `product_name`
UNION ALL
SELECT CAST(8500004 AS INT64) AS `product_id`, "Containers" AS `product_category`, "Azure Kubernetes Service" AS `product_name`
UNION ALL
SELECT CAST(8500005 AS INT64) AS `product_id`, "Containers" AS `product_category`, "Azure Service Fabric" AS `product_name`
UNION ALL
SELECT CAST(8500006 AS INT64) AS `product_id`, "Compute" AS `product_category`, "Virtual Machines" AS `product_name`
UNION ALL
SELECT CAST(8500007 AS INT64) AS `product_id`, "Compute" AS `product_category`, "Azure Functions" AS `product_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.cloud_products` AS a GROUP BY 1
) AS 'practice_v2_microsoft.cloud_products: seed contents';

-- software_purchases | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.software_purchases` AS
SELECT CAST(8608731 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-02 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8607865 AS INT64) AS `purchase_id`, CAST(8600265 AS INT64) AS `user_id`, DATETIME '2022-08-04 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8607254 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-08 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608274 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609381 AS INT64) AS `purchase_id`, CAST(8600451 AS INT64) AS `user_id`, DATETIME '2022-08-14 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608303 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-20 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609382 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-22 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609303 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-25 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608844 AS INT64) AS `purchase_id`, CAST(8600451 AS INT64) AS `user_id`, DATETIME '2022-08-27 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609754 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-30 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609881 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-31 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.software_purchases`) = 11 AS 'practice_v2_microsoft.software_purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'software_purchases' AND LOWER(column_name) IN ('purchase_id', 'user_id', 'purchase_date', 'product_name', 'product_price')) = 5 AS 'practice_v2_microsoft.software_purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8608731 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-02 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8607865 AS INT64) AS `purchase_id`, CAST(8600265 AS INT64) AS `user_id`, DATETIME '2022-08-04 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8607254 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-08 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608274 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609381 AS INT64) AS `purchase_id`, CAST(8600451 AS INT64) AS `user_id`, DATETIME '2022-08-14 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608303 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-20 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609382 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-22 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609303 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-25 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8608844 AS INT64) AS `purchase_id`, CAST(8600451 AS INT64) AS `user_id`, DATETIME '2022-08-27 00:00:00' AS `purchase_date`, "Office 365" AS `product_name`, CAST(79.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609754 AS INT64) AS `purchase_id`, CAST(8600678 AS INT64) AS `user_id`, DATETIME '2022-08-30 00:00:00' AS `purchase_date`, "Visual Studio" AS `product_name`, CAST(199.99 AS NUMERIC) AS `product_price`
UNION ALL
SELECT CAST(8609881 AS INT64) AS `purchase_id`, CAST(8600105 AS INT64) AS `user_id`, DATETIME '2022-08-31 00:00:00' AS `purchase_date`, "Windows 11" AS `product_name`, CAST(100 AS NUMERIC) AS `product_price`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.software_purchases` AS a GROUP BY 1
) AS 'practice_v2_microsoft.software_purchases: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.ad_clicks` AS
SELECT CAST(8700001 AS INT64) AS `click_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `click_date`, CAST(8700001 AS INT64) AS `product_id`, "Software" AS `product_category`
UNION ALL
SELECT CAST(8700002 AS INT64) AS `click_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-02 00:00:00' AS `click_date`, CAST(8700002 AS INT64) AS `product_id`, "Games" AS `product_category`
UNION ALL
SELECT CAST(8700003 AS INT64) AS `click_id`, CAST(8700103 AS INT64) AS `user_id`, DATETIME '2022-06-03 00:00:00' AS `click_date`, CAST(8700003 AS INT64) AS `product_id`, "Hardware" AS `product_category`
UNION ALL
SELECT CAST(8700004 AS INT64) AS `click_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-04 00:00:00' AS `click_date`, CAST(8700004 AS INT64) AS `product_id`, "Services" AS `product_category`
UNION ALL
SELECT CAST(8700005 AS INT64) AS `click_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-05 00:00:00' AS `click_date`, CAST(8700005 AS INT64) AS `product_id`, "Services" AS `product_category`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.ad_clicks`) = 5 AS 'practice_v2_microsoft.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('click_id', 'user_id', 'click_date', 'product_id', 'product_category')) = 5 AS 'practice_v2_microsoft.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8700001 AS INT64) AS `click_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `click_date`, CAST(8700001 AS INT64) AS `product_id`, "Software" AS `product_category`
UNION ALL
SELECT CAST(8700002 AS INT64) AS `click_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-02 00:00:00' AS `click_date`, CAST(8700002 AS INT64) AS `product_id`, "Games" AS `product_category`
UNION ALL
SELECT CAST(8700003 AS INT64) AS `click_id`, CAST(8700103 AS INT64) AS `user_id`, DATETIME '2022-06-03 00:00:00' AS `click_date`, CAST(8700003 AS INT64) AS `product_id`, "Hardware" AS `product_category`
UNION ALL
SELECT CAST(8700004 AS INT64) AS `click_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-04 00:00:00' AS `click_date`, CAST(8700004 AS INT64) AS `product_id`, "Services" AS `product_category`
UNION ALL
SELECT CAST(8700005 AS INT64) AS `click_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-05 00:00:00' AS `click_date`, CAST(8700005 AS INT64) AS `product_id`, "Services" AS `product_category`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_microsoft.ad_clicks: seed contents';

-- ad_conversions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.ad_conversions` AS
SELECT CAST(8700901 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `conversion_date`, CAST(8700001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700902 AS INT64) AS `conversion_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-02 00:00:00' AS `conversion_date`, CAST(8700002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700903 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `conversion_date`, CAST(8700001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700904 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-04 00:00:00' AS `conversion_date`, CAST(8700004 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.ad_conversions`) = 4 AS 'practice_v2_microsoft.ad_conversions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_conversions' AND LOWER(column_name) IN ('conversion_id', 'user_id', 'conversion_date', 'product_id')) = 4 AS 'practice_v2_microsoft.ad_conversions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8700901 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `conversion_date`, CAST(8700001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700902 AS INT64) AS `conversion_id`, CAST(8700102 AS INT64) AS `user_id`, DATETIME '2022-06-02 00:00:00' AS `conversion_date`, CAST(8700002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700903 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-01 00:00:00' AS `conversion_date`, CAST(8700001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(8700904 AS INT64) AS `conversion_id`, CAST(8700101 AS INT64) AS `user_id`, DATETIME '2022-06-04 00:00:00' AS `conversion_date`, CAST(8700004 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.ad_conversions` AS a GROUP BY 1
) AS 'practice_v2_microsoft.ad_conversions: seed contents';

-- forecasted_demand | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.forecasted_demand` AS
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, CAST(40 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, CAST(45 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, CAST(120 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, CAST(20 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800003 AS INT64) AS `datacenter_id`, CAST(10 AS INT64) AS `monthly_demand`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.forecasted_demand`) = 5 AS 'practice_v2_microsoft.forecasted_demand: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'forecasted_demand' AND LOWER(column_name) IN ('datacenter_id', 'monthly_demand')) = 2 AS 'practice_v2_microsoft.forecasted_demand: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, CAST(40 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, CAST(45 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, CAST(120 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, CAST(20 AS INT64) AS `monthly_demand`
UNION ALL
SELECT CAST(8800003 AS INT64) AS `datacenter_id`, CAST(10 AS INT64) AS `monthly_demand`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.forecasted_demand` AS a GROUP BY 1
) AS 'practice_v2_microsoft.forecasted_demand: seed contents';

-- datacenters | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.datacenters` AS
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, "North" AS `name`, CAST(100 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, "South" AS `name`, CAST(100 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800003 AS INT64) AS `datacenter_id`, "East" AS `name`, CAST(80 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800004 AS INT64) AS `datacenter_id`, "West" AS `name`, CAST(50 AS INT64) AS `monthly_capacity`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.datacenters`) = 4 AS 'practice_v2_microsoft.datacenters: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'datacenters' AND LOWER(column_name) IN ('datacenter_id', 'name', 'monthly_capacity')) = 3 AS 'practice_v2_microsoft.datacenters: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8800001 AS INT64) AS `datacenter_id`, "North" AS `name`, CAST(100 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800002 AS INT64) AS `datacenter_id`, "South" AS `name`, CAST(100 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800003 AS INT64) AS `datacenter_id`, "East" AS `name`, CAST(80 AS INT64) AS `monthly_capacity`
UNION ALL
SELECT CAST(8800004 AS INT64) AS `datacenter_id`, "West" AS `name`, CAST(50 AS INT64) AS `monthly_capacity`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.datacenters` AS a GROUP BY 1
) AS 'practice_v2_microsoft.datacenters: seed contents';

-- user_email_counts | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.user_email_counts` AS
SELECT CAST(8900123 AS INT64) AS `user_id`, CAST(100 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900234 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900345 AS INT64) AS `user_id`, CAST(300 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900456 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900567 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.user_email_counts`) = 5 AS 'practice_v2_microsoft.user_email_counts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_email_counts' AND LOWER(column_name) IN ('user_id', 'email_count')) = 2 AS 'practice_v2_microsoft.user_email_counts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(8900123 AS INT64) AS `user_id`, CAST(100 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900234 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900345 AS INT64) AS `user_id`, CAST(300 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900456 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`
UNION ALL
SELECT CAST(8900567 AS INT64) AS `user_id`, CAST(200 AS INT64) AS `email_count`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.user_email_counts` AS a GROUP BY 1
) AS 'practice_v2_microsoft.user_email_counts: seed contents';

-- hardware_products | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.hardware_products` AS
SELECT CAST(9001001 AS INT64) AS `hardware_id`, "Surface Laptop" AS `type`, CAST(1000 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001002 AS INT64) AS `hardware_id`, "Surface Pro" AS `type`, CAST(1500 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001003 AS INT64) AS `hardware_id`, "Surface Studio" AS `type`, CAST(2500 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001004 AS INT64) AS `hardware_id`, "Surface Mouse" AS `type`, CAST(50 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001005 AS INT64) AS `hardware_id`, "Surface Keyboard" AS `type`, CAST(75 AS NUMERIC) AS `unit_cost`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.hardware_products`) = 5 AS 'practice_v2_microsoft.hardware_products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'hardware_products' AND LOWER(column_name) IN ('hardware_id', 'type', 'unit_cost')) = 3 AS 'practice_v2_microsoft.hardware_products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(9001001 AS INT64) AS `hardware_id`, "Surface Laptop" AS `type`, CAST(1000 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001002 AS INT64) AS `hardware_id`, "Surface Pro" AS `type`, CAST(1500 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001003 AS INT64) AS `hardware_id`, "Surface Studio" AS `type`, CAST(2500 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001004 AS INT64) AS `hardware_id`, "Surface Mouse" AS `type`, CAST(50 AS NUMERIC) AS `unit_cost`
UNION ALL
SELECT CAST(9001005 AS INT64) AS `hardware_id`, "Surface Keyboard" AS `type`, CAST(75 AS NUMERIC) AS `unit_cost`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.hardware_products` AS a GROUP BY 1
) AS 'practice_v2_microsoft.hardware_products: seed contents';

-- production_runs | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.production_runs` AS
SELECT CAST(9002001 AS INT64) AS `production_id`, CAST(9001001 AS INT64) AS `hardware_id`, DATETIME '2022-06-08 00:00:00' AS `production_date`, CAST(200 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002002 AS INT64) AS `production_id`, CAST(9001002 AS INT64) AS `hardware_id`, DATETIME '2022-06-10 00:00:00' AS `production_date`, CAST(150 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002003 AS INT64) AS `production_id`, CAST(9001003 AS INT64) AS `hardware_id`, DATETIME '2022-06-14 00:00:00' AS `production_date`, CAST(100 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002004 AS INT64) AS `production_id`, CAST(9001004 AS INT64) AS `hardware_id`, DATETIME '2022-06-12 00:00:00' AS `production_date`, CAST(500 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002005 AS INT64) AS `production_id`, CAST(9001005 AS INT64) AS `hardware_id`, DATETIME '2022-06-20 00:00:00' AS `production_date`, CAST(400 AS INT64) AS `quantity`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.production_runs`) = 5 AS 'practice_v2_microsoft.production_runs: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'production_runs' AND LOWER(column_name) IN ('production_id', 'hardware_id', 'production_date', 'quantity')) = 4 AS 'practice_v2_microsoft.production_runs: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(9002001 AS INT64) AS `production_id`, CAST(9001001 AS INT64) AS `hardware_id`, DATETIME '2022-06-08 00:00:00' AS `production_date`, CAST(200 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002002 AS INT64) AS `production_id`, CAST(9001002 AS INT64) AS `hardware_id`, DATETIME '2022-06-10 00:00:00' AS `production_date`, CAST(150 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002003 AS INT64) AS `production_id`, CAST(9001003 AS INT64) AS `hardware_id`, DATETIME '2022-06-14 00:00:00' AS `production_date`, CAST(100 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002004 AS INT64) AS `production_id`, CAST(9001004 AS INT64) AS `hardware_id`, DATETIME '2022-06-12 00:00:00' AS `production_date`, CAST(500 AS INT64) AS `quantity`
UNION ALL
SELECT CAST(9002005 AS INT64) AS `production_id`, CAST(9001005 AS INT64) AS `hardware_id`, DATETIME '2022-06-20 00:00:00' AS `production_date`, CAST(400 AS INT64) AS `quantity`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.production_runs` AS a GROUP BY 1
) AS 'practice_v2_microsoft.production_runs: seed contents';

-- production_regions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_microsoft.production_regions` AS
SELECT CAST(9003001 AS INT64) AS `region_id`, CAST(9002001 AS INT64) AS `production_id`, "United States" AS `region_name`
UNION ALL
SELECT CAST(9003002 AS INT64) AS `region_id`, CAST(9002002 AS INT64) AS `production_id`, "China" AS `region_name`
UNION ALL
SELECT CAST(9003003 AS INT64) AS `region_id`, CAST(9002003 AS INT64) AS `production_id`, "Germany" AS `region_name`
UNION ALL
SELECT CAST(9003004 AS INT64) AS `region_id`, CAST(9002004 AS INT64) AS `production_id`, "India" AS `region_name`
UNION ALL
SELECT CAST(9003005 AS INT64) AS `region_id`, CAST(9002005 AS INT64) AS `production_id`, "Brazil" AS `region_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.production_regions`) = 5 AS 'practice_v2_microsoft.production_regions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'production_regions' AND LOWER(column_name) IN ('region_id', 'production_id', 'region_name')) = 3 AS 'practice_v2_microsoft.production_regions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(9003001 AS INT64) AS `region_id`, CAST(9002001 AS INT64) AS `production_id`, "United States" AS `region_name`
UNION ALL
SELECT CAST(9003002 AS INT64) AS `region_id`, CAST(9002002 AS INT64) AS `production_id`, "China" AS `region_name`
UNION ALL
SELECT CAST(9003003 AS INT64) AS `region_id`, CAST(9002003 AS INT64) AS `production_id`, "Germany" AS `region_name`
UNION ALL
SELECT CAST(9003004 AS INT64) AS `region_id`, CAST(9002004 AS INT64) AS `production_id`, "India" AS `region_name`
UNION ALL
SELECT CAST(9003005 AS INT64) AS `region_id`, CAST(9002005 AS INT64) AS `production_id`, "Brazil" AS `region_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_microsoft.production_regions` AS a GROUP BY 1
) AS 'practice_v2_microsoft.production_regions: seed contents';

-- oscar_nominees | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_netflix.oscar_nominees` AS
SELECT "A" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "A" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "A" AS `nominee`, FALSE AS `winner`
UNION ALL
SELECT "B" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "B" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "C" AS `nominee`, FALSE AS `winner`
UNION ALL
SELECT "D" AS `nominee`, TRUE AS `winner`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_netflix.oscar_nominees`) = 7 AS 'practice_v2_netflix.oscar_nominees: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_netflix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'oscar_nominees' AND LOWER(column_name) IN ('nominee', 'winner')) = 2 AS 'practice_v2_netflix.oscar_nominees: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT "A" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "A" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "A" AS `nominee`, FALSE AS `winner`
UNION ALL
SELECT "B" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "B" AS `nominee`, TRUE AS `winner`
UNION ALL
SELECT "C" AS `nominee`, FALSE AS `winner`
UNION ALL
SELECT "D" AS `nominee`, TRUE AS `winner`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_netflix.oscar_nominees` AS a GROUP BY 1
) AS 'practice_v2_netflix.oscar_nominees: seed contents';

-- employee_contracts | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_oracle.employee_contracts` AS
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(50000 AS INT64) AS `base`, CAST(0.05 AS NUMERIC) AS `commission`, CAST(100000 AS NUMERIC) AS `quota`, CAST(1.5 AS NUMERIC) AS `accelerator`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(60000 AS INT64) AS `base`, CAST(0.08 AS NUMERIC) AS `commission`, CAST(75000 AS NUMERIC) AS `quota`, CAST(2 AS NUMERIC) AS `accelerator`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(55000 AS INT64) AS `base`, CAST(0.06 AS NUMERIC) AS `commission`, CAST(120000 AS NUMERIC) AS `quota`, CAST(1.5 AS NUMERIC) AS `accelerator`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.employee_contracts`) = 3 AS 'practice_v2_oracle.employee_contracts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'employee_contracts' AND LOWER(column_name) IN ('employee_id', 'base', 'commission', 'quota', 'accelerator')) = 5 AS 'practice_v2_oracle.employee_contracts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(1 AS INT64) AS `employee_id`, CAST(50000 AS INT64) AS `base`, CAST(0.05 AS NUMERIC) AS `commission`, CAST(100000 AS NUMERIC) AS `quota`, CAST(1.5 AS NUMERIC) AS `accelerator`
UNION ALL
SELECT CAST(2 AS INT64) AS `employee_id`, CAST(60000 AS INT64) AS `base`, CAST(0.08 AS NUMERIC) AS `commission`, CAST(75000 AS NUMERIC) AS `quota`, CAST(2 AS NUMERIC) AS `accelerator`
UNION ALL
SELECT CAST(3 AS INT64) AS `employee_id`, CAST(55000 AS INT64) AS `base`, CAST(0.06 AS NUMERIC) AS `commission`, CAST(120000 AS NUMERIC) AS `quota`, CAST(1.5 AS NUMERIC) AS `accelerator`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_oracle.employee_contracts` AS a GROUP BY 1
) AS 'practice_v2_oracle.employee_contracts: seed contents';

-- payments | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_paypal.payments` AS
SELECT CAST(9700001 AS INT64) AS `payer_id`, CAST(9700002 AS INT64) AS `recipient_id`, CAST(50 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700002 AS INT64) AS `payer_id`, CAST(9700001 AS INT64) AS `recipient_id`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700001 AS INT64) AS `payer_id`, CAST(9700002 AS INT64) AS `recipient_id`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700002 AS INT64) AS `payer_id`, CAST(9700003 AS INT64) AS `recipient_id`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700003 AS INT64) AS `payer_id`, CAST(9700004 AS INT64) AS `recipient_id`, CAST(60 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700004 AS INT64) AS `payer_id`, CAST(9700003 AS INT64) AS `recipient_id`, CAST(40 AS NUMERIC) AS `amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.payments`) = 6 AS 'practice_v2_paypal.payments: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'payments' AND LOWER(column_name) IN ('payer_id', 'recipient_id', 'amount')) = 3 AS 'practice_v2_paypal.payments: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(9700001 AS INT64) AS `payer_id`, CAST(9700002 AS INT64) AS `recipient_id`, CAST(50 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700002 AS INT64) AS `payer_id`, CAST(9700001 AS INT64) AS `recipient_id`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700001 AS INT64) AS `payer_id`, CAST(9700002 AS INT64) AS `recipient_id`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700002 AS INT64) AS `payer_id`, CAST(9700003 AS INT64) AS `recipient_id`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700003 AS INT64) AS `payer_id`, CAST(9700004 AS INT64) AS `recipient_id`, CAST(60 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(9700004 AS INT64) AS `payer_id`, CAST(9700003 AS INT64) AS `recipient_id`, CAST(40 AS NUMERIC) AS `amount`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_paypal.payments` AS a GROUP BY 1
) AS 'practice_v2_paypal.payments: seed contents';

-- page_loads | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_payoneer.page_loads` AS
SELECT DATE '2022-08-01' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(3.5 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-01' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(2.3 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901002 AS INT64) AS `customer_id`, CAST(4.7 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(3.2 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(2.4 AS NUMERIC) AS `load_time_seconds`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.page_loads`) = 5 AS 'practice_v2_payoneer.page_loads: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'page_loads' AND LOWER(column_name) IN ('date', 'customer_id', 'load_time_seconds')) = 3 AS 'practice_v2_payoneer.page_loads: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT DATE '2022-08-01' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(3.5 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-01' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(2.3 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901002 AS INT64) AS `customer_id`, CAST(4.7 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(3.2 AS NUMERIC) AS `load_time_seconds`
UNION ALL
SELECT DATE '2022-08-02' AS `date`, CAST(9901001 AS INT64) AS `customer_id`, CAST(2.4 AS NUMERIC) AS `load_time_seconds`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.page_loads` AS a GROUP BY 1
) AS 'practice_v2_payoneer.page_loads: seed contents';

-- transactions | 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_payoneer.transactions` AS
SELECT CAST(10000001 AS INT64) AS `transaction_id`, CAST(10000101 AS INT64) AS `customer_id`, DATETIME '2022-08-01 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000002 AS INT64) AS `transaction_id`, CAST(10000102 AS INT64) AS `customer_id`, DATETIME '2022-08-15 00:00:00' AS `transaction_date`, CAST(200 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000003 AS INT64) AS `transaction_id`, CAST(10000103 AS INT64) AS `customer_id`, DATETIME '2022-08-10 00:00:00' AS `transaction_date`, CAST(1000 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000004 AS INT64) AS `transaction_id`, CAST(10000101 AS INT64) AS `customer_id`, DATETIME '2022-08-20 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000005 AS INT64) AS `transaction_id`, CAST(10000104 AS INT64) AS `customer_id`, DATETIME '2022-08-25 00:00:00' AS `transaction_date`, CAST(400 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100101 AS INT64) AS `transaction_id`, CAST(10100001 AS INT64) AS `customer_id`, DATETIME '2022-01-07 00:00:00' AS `transaction_date`, CAST(100 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100102 AS INT64) AS `transaction_id`, CAST(10100002 AS INT64) AS `customer_id`, DATETIME '2022-03-07 00:00:00' AS `transaction_date`, CAST(78.56 AS NUMERIC) AS `amount`, "CARD_PAYMENT" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100103 AS INT64) AS `transaction_id`, CAST(10100001 AS INT64) AS `customer_id`, DATETIME '2022-07-08 00:00:00' AS `transaction_date`, CAST(55.4 AS NUMERIC) AS `amount`, "CARD_PAYMENT" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100104 AS INT64) AS `transaction_id`, CAST(10100003 AS INT64) AS `customer_id`, DATETIME '2022-05-09 00:00:00' AS `transaction_date`, CAST(75 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "PENDING" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100105 AS INT64) AS `transaction_id`, CAST(10100002 AS INT64) AS `customer_id`, DATETIME '2022-02-10 00:00:00' AS `transaction_date`, CAST(210.75 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300001 AS INT64) AS `transaction_id`, CAST(10300123 AS INT64) AS `customer_id`, DATETIME '2021-08-10 00:00:00' AS `transaction_date`, CAST(200 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300101 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300002 AS INT64) AS `transaction_id`, CAST(10300123 AS INT64) AS `customer_id`, DATETIME '2021-08-11 00:00:00' AS `transaction_date`, CAST(250 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300102 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300003 AS INT64) AS `transaction_id`, CAST(10300124 AS INT64) AS `customer_id`, DATETIME '2021-08-12 00:00:00' AS `transaction_date`, CAST(300 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300101 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300004 AS INT64) AS `transaction_id`, CAST(10300125 AS INT64) AS `customer_id`, DATETIME '2021-08-12 00:00:00' AS `transaction_date`, CAST(400 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300103 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300005 AS INT64) AS `transaction_id`, CAST(10300125 AS INT64) AS `customer_id`, DATETIME '2021-08-13 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300103 AS INT64) AS `team_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.transactions`) = 15 AS 'practice_v2_payoneer.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'customer_id', 'transaction_date', 'amount', 'product_type', 'status', 'team_id')) = 7 AS 'practice_v2_payoneer.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10000001 AS INT64) AS `transaction_id`, CAST(10000101 AS INT64) AS `customer_id`, DATETIME '2022-08-01 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000002 AS INT64) AS `transaction_id`, CAST(10000102 AS INT64) AS `customer_id`, DATETIME '2022-08-15 00:00:00' AS `transaction_date`, CAST(200 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000003 AS INT64) AS `transaction_id`, CAST(10000103 AS INT64) AS `customer_id`, DATETIME '2022-08-10 00:00:00' AS `transaction_date`, CAST(1000 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000004 AS INT64) AS `transaction_id`, CAST(10000101 AS INT64) AS `customer_id`, DATETIME '2022-08-20 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10000005 AS INT64) AS `transaction_id`, CAST(10000104 AS INT64) AS `customer_id`, DATETIME '2022-08-25 00:00:00' AS `transaction_date`, CAST(400 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100101 AS INT64) AS `transaction_id`, CAST(10100001 AS INT64) AS `customer_id`, DATETIME '2022-01-07 00:00:00' AS `transaction_date`, CAST(100 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100102 AS INT64) AS `transaction_id`, CAST(10100002 AS INT64) AS `customer_id`, DATETIME '2022-03-07 00:00:00' AS `transaction_date`, CAST(78.56 AS NUMERIC) AS `amount`, "CARD_PAYMENT" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100103 AS INT64) AS `transaction_id`, CAST(10100001 AS INT64) AS `customer_id`, DATETIME '2022-07-08 00:00:00' AS `transaction_date`, CAST(55.4 AS NUMERIC) AS `amount`, "CARD_PAYMENT" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100104 AS INT64) AS `transaction_id`, CAST(10100003 AS INT64) AS `customer_id`, DATETIME '2022-05-09 00:00:00' AS `transaction_date`, CAST(75 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "PENDING" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10100105 AS INT64) AS `transaction_id`, CAST(10100002 AS INT64) AS `customer_id`, DATETIME '2022-02-10 00:00:00' AS `transaction_date`, CAST(210.75 AS NUMERIC) AS `amount`, "CASH_TRANSFER" AS `product_type`, "SUCCESS" AS `status`, CAST(NULL AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300001 AS INT64) AS `transaction_id`, CAST(10300123 AS INT64) AS `customer_id`, DATETIME '2021-08-10 00:00:00' AS `transaction_date`, CAST(200 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300101 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300002 AS INT64) AS `transaction_id`, CAST(10300123 AS INT64) AS `customer_id`, DATETIME '2021-08-11 00:00:00' AS `transaction_date`, CAST(250 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300102 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300003 AS INT64) AS `transaction_id`, CAST(10300124 AS INT64) AS `customer_id`, DATETIME '2021-08-12 00:00:00' AS `transaction_date`, CAST(300 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300101 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300004 AS INT64) AS `transaction_id`, CAST(10300125 AS INT64) AS `customer_id`, DATETIME '2021-08-12 00:00:00' AS `transaction_date`, CAST(400 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300103 AS INT64) AS `team_id`
UNION ALL
SELECT CAST(10300005 AS INT64) AS `transaction_id`, CAST(10300125 AS INT64) AS `customer_id`, DATETIME '2021-08-13 00:00:00' AS `transaction_date`, CAST(500 AS NUMERIC) AS `amount`, CAST(NULL AS STRING) AS `product_type`, CAST(NULL AS STRING) AS `status`, CAST(10300103 AS INT64) AS `team_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_payoneer.transactions` AS a GROUP BY 1
) AS 'practice_v2_payoneer.transactions: seed contents';

-- sessions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_pinterest.sessions` AS
SELECT CAST(10400001 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:00:00' AS `start_time`, DATETIME '2022-01-01 10:00:00' AS `end_time`
UNION ALL
SELECT CAST(10400002 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:30:00' AS `start_time`, DATETIME '2022-01-01 10:30:00' AS `end_time`
UNION ALL
SELECT CAST(10400003 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:45:00' AS `start_time`, DATETIME '2022-01-01 09:50:00' AS `end_time`
UNION ALL
SELECT CAST(10400004 AS INT64) AS `session_id`, DATETIME '2022-01-01 11:00:00' AS `start_time`, DATETIME '2022-01-01 12:00:00' AS `end_time`
UNION ALL
SELECT CAST(10400005 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:00:00' AS `start_time`, DATETIME '2022-01-01 10:00:00' AS `end_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_pinterest.sessions`) = 5 AS 'practice_v2_pinterest.sessions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_pinterest.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'sessions' AND LOWER(column_name) IN ('session_id', 'start_time', 'end_time')) = 3 AS 'practice_v2_pinterest.sessions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10400001 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:00:00' AS `start_time`, DATETIME '2022-01-01 10:00:00' AS `end_time`
UNION ALL
SELECT CAST(10400002 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:30:00' AS `start_time`, DATETIME '2022-01-01 10:30:00' AS `end_time`
UNION ALL
SELECT CAST(10400003 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:45:00' AS `start_time`, DATETIME '2022-01-01 09:50:00' AS `end_time`
UNION ALL
SELECT CAST(10400004 AS INT64) AS `session_id`, DATETIME '2022-01-01 11:00:00' AS `start_time`, DATETIME '2022-01-01 12:00:00' AS `end_time`
UNION ALL
SELECT CAST(10400005 AS INT64) AS `session_id`, DATETIME '2022-01-01 09:00:00' AS `start_time`, DATETIME '2022-01-01 10:00:00' AS `end_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_pinterest.sessions` AS a GROUP BY 1
) AS 'practice_v2_pinterest.sessions: seed contents';

-- games | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.games` AS
SELECT CAST(10600101 AS INT64) AS `game_id`, "Slotomania" AS `game_name`
UNION ALL
SELECT CAST(10600102 AS INT64) AS `game_id`, "World Series of Poker" AS `game_name`
UNION ALL
SELECT CAST(10600103 AS INT64) AS `game_id`, "Bingo Blitz" AS `game_name`
UNION ALL
SELECT CAST(10600104 AS INT64) AS `game_id`, "House of Fun" AS `game_name`
UNION ALL
SELECT CAST(10900101 AS INT64) AS `game_id`, "Slotomania" AS `game_name`
UNION ALL
SELECT CAST(10900102 AS INT64) AS `game_id`, "World Series of Poker" AS `game_name`
UNION ALL
SELECT CAST(10900103 AS INT64) AS `game_id`, "Bingo Blitz" AS `game_name`
UNION ALL
SELECT CAST(10900104 AS INT64) AS `game_id`, "House of Fun" AS `game_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.games`) = 8 AS 'practice_v2_playtika.games: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'games' AND LOWER(column_name) IN ('game_id', 'game_name')) = 2 AS 'practice_v2_playtika.games: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10600101 AS INT64) AS `game_id`, "Slotomania" AS `game_name`
UNION ALL
SELECT CAST(10600102 AS INT64) AS `game_id`, "World Series of Poker" AS `game_name`
UNION ALL
SELECT CAST(10600103 AS INT64) AS `game_id`, "Bingo Blitz" AS `game_name`
UNION ALL
SELECT CAST(10600104 AS INT64) AS `game_id`, "House of Fun" AS `game_name`
UNION ALL
SELECT CAST(10900101 AS INT64) AS `game_id`, "Slotomania" AS `game_name`
UNION ALL
SELECT CAST(10900102 AS INT64) AS `game_id`, "World Series of Poker" AS `game_name`
UNION ALL
SELECT CAST(10900103 AS INT64) AS `game_id`, "Bingo Blitz" AS `game_name`
UNION ALL
SELECT CAST(10900104 AS INT64) AS `game_id`, "House of Fun" AS `game_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.games` AS a GROUP BY 1
) AS 'practice_v2_playtika.games: seed contents';

-- game_purchases | 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.game_purchases` AS
SELECT CAST(10600201 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600101 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600202 AS INT64) AS `transaction_id`, CAST(10600123 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600203 AS INT64) AS `transaction_id`, CAST(10600265 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600204 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600104 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600205 AS INT64) AS `transaction_id`, CAST(10600362 AS INT64) AS `user_id`, CAST(10600101 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600206 AS INT64) AS `transaction_id`, CAST(10600192 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600207 AS INT64) AS `transaction_id`, CAST(10600981 AS INT64) AS `user_id`, CAST(10600103 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600208 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600104 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800100 AS INT64) AS `transaction_id`, CAST(10800134 AS INT64) AS `user_id`, CAST(10800101 AS INT64) AS `game_id`, DATETIME '2023-01-02 14:10:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800200 AS INT64) AS `transaction_id`, CAST(10800287 AS INT64) AS `user_id`, CAST(10800103 AS INT64) AS `game_id`, DATETIME '2023-01-02 17:00:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800300 AS INT64) AS `transaction_id`, CAST(10800134 AS INT64) AS `user_id`, CAST(10800105 AS INT64) AS `game_id`, DATETIME '2023-01-03 10:35:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000200 AS INT64) AS `transaction_id`, CAST(11000100 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-04-01 00:00:00' AS `transaction_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000201 AS INT64) AS `transaction_id`, CAST(11000100 AS INT64) AS `user_id`, CAST(11000501 AS INT64) AS `game_id`, DATETIME '2022-09-01 00:00:00' AS `transaction_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000202 AS INT64) AS `transaction_id`, CAST(11000101 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-07-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000203 AS INT64) AS `transaction_id`, CAST(11000102 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-06-30 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000204 AS INT64) AS `transaction_id`, CAST(11000103 AS INT64) AS `user_id`, CAST(11000501 AS INT64) AS `game_id`, DATETIME '2022-05-05 00:00:00' AS `transaction_date`, CAST(25 AS NUMERIC) AS `amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_purchases`) = 16 AS 'practice_v2_playtika.game_purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'game_purchases' AND LOWER(column_name) IN ('transaction_id', 'user_id', 'game_id', 'transaction_date', 'amount')) = 5 AS 'practice_v2_playtika.game_purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10600201 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600101 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600202 AS INT64) AS `transaction_id`, CAST(10600123 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600203 AS INT64) AS `transaction_id`, CAST(10600265 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600204 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600104 AS INT64) AS `game_id`, DATETIME '2022-06-01 00:00:00' AS `transaction_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600205 AS INT64) AS `transaction_id`, CAST(10600362 AS INT64) AS `user_id`, CAST(10600101 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600206 AS INT64) AS `transaction_id`, CAST(10600192 AS INT64) AS `user_id`, CAST(10600102 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600207 AS INT64) AS `transaction_id`, CAST(10600981 AS INT64) AS `user_id`, CAST(10600103 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10600208 AS INT64) AS `transaction_id`, CAST(10600654 AS INT64) AS `user_id`, CAST(10600104 AS INT64) AS `game_id`, DATETIME '2022-06-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800100 AS INT64) AS `transaction_id`, CAST(10800134 AS INT64) AS `user_id`, CAST(10800101 AS INT64) AS `game_id`, DATETIME '2023-01-02 14:10:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800200 AS INT64) AS `transaction_id`, CAST(10800287 AS INT64) AS `user_id`, CAST(10800103 AS INT64) AS `game_id`, DATETIME '2023-01-02 17:00:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(10800300 AS INT64) AS `transaction_id`, CAST(10800134 AS INT64) AS `user_id`, CAST(10800105 AS INT64) AS `game_id`, DATETIME '2023-01-03 10:35:00' AS `transaction_date`, CAST(NULL AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000200 AS INT64) AS `transaction_id`, CAST(11000100 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-04-01 00:00:00' AS `transaction_date`, CAST(20 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000201 AS INT64) AS `transaction_id`, CAST(11000100 AS INT64) AS `user_id`, CAST(11000501 AS INT64) AS `game_id`, DATETIME '2022-09-01 00:00:00' AS `transaction_date`, CAST(30 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000202 AS INT64) AS `transaction_id`, CAST(11000101 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-07-02 00:00:00' AS `transaction_date`, CAST(10 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000203 AS INT64) AS `transaction_id`, CAST(11000102 AS INT64) AS `user_id`, CAST(11000500 AS INT64) AS `game_id`, DATETIME '2022-06-30 00:00:00' AS `transaction_date`, CAST(15 AS NUMERIC) AS `amount`
UNION ALL
SELECT CAST(11000204 AS INT64) AS `transaction_id`, CAST(11000103 AS INT64) AS `user_id`, CAST(11000501 AS INT64) AS `game_id`, DATETIME '2022-05-05 00:00:00' AS `transaction_date`, CAST(25 AS NUMERIC) AS `amount`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_purchases` AS a GROUP BY 1
) AS 'practice_v2_playtika.game_purchases: seed contents';

-- users | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.users` AS
SELECT CAST(10700012 AS INT64) AS `user_id`, DATE '2020-09-12' AS `signup_date`, "USA" AS `location`
UNION ALL
SELECT CAST(10700022 AS INT64) AS `user_id`, DATE '2021-03-27' AS `signup_date`, "Spain" AS `location`
UNION ALL
SELECT CAST(10700033 AS INT64) AS `user_id`, DATE '2019-12-06' AS `signup_date`, "Italy" AS `location`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.users`) = 3 AS 'practice_v2_playtika.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'signup_date', 'location')) = 3 AS 'practice_v2_playtika.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10700012 AS INT64) AS `user_id`, DATE '2020-09-12' AS `signup_date`, "USA" AS `location`
UNION ALL
SELECT CAST(10700022 AS INT64) AS `user_id`, DATE '2021-03-27' AS `signup_date`, "Spain" AS `location`
UNION ALL
SELECT CAST(10700033 AS INT64) AS `user_id`, DATE '2019-12-06' AS `signup_date`, "Italy" AS `location`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.users` AS a GROUP BY 1
) AS 'practice_v2_playtika.users: seed contents';

-- game_sessions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.game_sessions` AS
SELECT CAST(10700101 AS INT64) AS `session_id`, CAST(10700012 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(45 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700102 AS INT64) AS `session_id`, CAST(10700012 AS INT64) AS `user_id`, CAST(10700088 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(60 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700103 AS INT64) AS `session_id`, CAST(10700022 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(30 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700104 AS INT64) AS `session_id`, CAST(10700033 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(45 AS INT64) AS `session_duration`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_sessions`) = 4 AS 'practice_v2_playtika.game_sessions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'game_sessions' AND LOWER(column_name) IN ('session_id', 'user_id', 'game_id', 'session_date', 'session_duration')) = 5 AS 'practice_v2_playtika.game_sessions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10700101 AS INT64) AS `session_id`, CAST(10700012 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(45 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700102 AS INT64) AS `session_id`, CAST(10700012 AS INT64) AS `user_id`, CAST(10700088 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(60 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700103 AS INT64) AS `session_id`, CAST(10700022 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(30 AS INT64) AS `session_duration`
UNION ALL
SELECT CAST(10700104 AS INT64) AS `session_id`, CAST(10700033 AS INT64) AS `user_id`, CAST(10700099 AS INT64) AS `game_id`, DATETIME '2023-01-01 00:00:00' AS `session_date`, CAST(45 AS INT64) AS `session_duration`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_sessions` AS a GROUP BY 1
) AS 'practice_v2_playtika.game_sessions: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.ad_clicks` AS
SELECT CAST(10800001 AS INT64) AS `ad_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:32:00' AS `clicked_timestamp`, CAST(10800101 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800002 AS INT64) AS `ad_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:45:00' AS `clicked_timestamp`, CAST(10800102 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800003 AS INT64) AS `ad_id`, CAST(10800287 AS INT64) AS `user_id`, DATETIME '2023-01-01 16:20:00' AS `clicked_timestamp`, CAST(10800103 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800004 AS INT64) AS `ad_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 17:25:00' AS `clicked_timestamp`, CAST(10800104 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800005 AS INT64) AS `ad_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-02 09:10:00' AS `clicked_timestamp`, CAST(10800105 AS INT64) AS `game_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.ad_clicks`) = 5 AS 'practice_v2_playtika.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('ad_id', 'user_id', 'clicked_timestamp', 'game_id')) = 4 AS 'practice_v2_playtika.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10800001 AS INT64) AS `ad_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:32:00' AS `clicked_timestamp`, CAST(10800101 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800002 AS INT64) AS `ad_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:45:00' AS `clicked_timestamp`, CAST(10800102 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800003 AS INT64) AS `ad_id`, CAST(10800287 AS INT64) AS `user_id`, DATETIME '2023-01-01 16:20:00' AS `clicked_timestamp`, CAST(10800103 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800004 AS INT64) AS `ad_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 17:25:00' AS `clicked_timestamp`, CAST(10800104 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800005 AS INT64) AS `ad_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-02 09:10:00' AS `clicked_timestamp`, CAST(10800105 AS INT64) AS `game_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_playtika.ad_clicks: seed contents';

-- cart_additions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.cart_additions` AS
SELECT CAST(10800010 AS INT64) AS `action_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:40:00' AS `added_timestamp`, CAST(10800101 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800020 AS INT64) AS `action_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-01 15:00:00' AS `added_timestamp`, CAST(10800102 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800030 AS INT64) AS `action_id`, CAST(10800287 AS INT64) AS `user_id`, DATETIME '2023-01-01 16:40:00' AS `added_timestamp`, CAST(10800103 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800040 AS INT64) AS `action_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-02 09:30:00' AS `added_timestamp`, CAST(10800105 AS INT64) AS `game_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.cart_additions`) = 4 AS 'practice_v2_playtika.cart_additions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cart_additions' AND LOWER(column_name) IN ('action_id', 'user_id', 'added_timestamp', 'game_id')) = 4 AS 'practice_v2_playtika.cart_additions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(10800010 AS INT64) AS `action_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-01 14:40:00' AS `added_timestamp`, CAST(10800101 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800020 AS INT64) AS `action_id`, CAST(10800592 AS INT64) AS `user_id`, DATETIME '2023-01-01 15:00:00' AS `added_timestamp`, CAST(10800102 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800030 AS INT64) AS `action_id`, CAST(10800287 AS INT64) AS `user_id`, DATETIME '2023-01-01 16:40:00' AS `added_timestamp`, CAST(10800103 AS INT64) AS `game_id`
UNION ALL
SELECT CAST(10800040 AS INT64) AS `action_id`, CAST(10800134 AS INT64) AS `user_id`, DATETIME '2023-01-02 09:30:00' AS `added_timestamp`, CAST(10800105 AS INT64) AS `game_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.cart_additions` AS a GROUP BY 1
) AS 'practice_v2_playtika.cart_additions: seed contents';

-- game_daily_activity | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.game_daily_activity` AS
SELECT DATE '2022-07-01' AS `date`, CAST(10901001 AS INT64) AS `game_id`, CAST(50000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-01' AS `date`, CAST(10901002 AS INT64) AS `game_id`, CAST(30000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-01' AS `date`, CAST(10901003 AS INT64) AS `game_id`, CAST(40000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901001 AS INT64) AS `game_id`, CAST(55000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901002 AS INT64) AS `game_id`, CAST(35000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901003 AS INT64) AS `game_id`, CAST(42000 AS INT64) AS `active_users`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_daily_activity`) = 6 AS 'practice_v2_playtika.game_daily_activity: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'game_daily_activity' AND LOWER(column_name) IN ('date', 'game_id', 'active_users')) = 3 AS 'practice_v2_playtika.game_daily_activity: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT DATE '2022-07-01' AS `date`, CAST(10901001 AS INT64) AS `game_id`, CAST(50000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-01' AS `date`, CAST(10901002 AS INT64) AS `game_id`, CAST(30000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-01' AS `date`, CAST(10901003 AS INT64) AS `game_id`, CAST(40000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901001 AS INT64) AS `game_id`, CAST(55000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901002 AS INT64) AS `game_id`, CAST(35000 AS INT64) AS `active_users`
UNION ALL
SELECT DATE '2022-07-02' AS `date`, CAST(10901003 AS INT64) AS `game_id`, CAST(42000 AS INT64) AS `active_users`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.game_daily_activity` AS a GROUP BY 1
) AS 'practice_v2_playtika.game_daily_activity: seed contents';

-- customers | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_playtika.customers` AS
SELECT CAST(11000100 AS INT64) AS `customer_id`, "John" AS `first_name`, "Doe" AS `last_name`, DATE '2020-01-01' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(11000101 AS INT64) AS `customer_id`, "Jane" AS `first_name`, "Doe" AS `last_name`, DATE '2021-02-01' AS `signup_date`, "Canada" AS `country`
UNION ALL
SELECT CAST(11000102 AS INT64) AS `customer_id`, "Bob" AS `first_name`, "Smith" AS `last_name`, DATE '2020-07-10' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(11000103 AS INT64) AS `customer_id`, "Alice" AS `first_name`, "Johnson" AS `last_name`, DATE '2019-05-05' AS `signup_date`, "UK" AS `country`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.customers`) = 4 AS 'practice_v2_playtika.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'first_name', 'last_name', 'signup_date', 'country')) = 5 AS 'practice_v2_playtika.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11000100 AS INT64) AS `customer_id`, "John" AS `first_name`, "Doe" AS `last_name`, DATE '2020-01-01' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(11000101 AS INT64) AS `customer_id`, "Jane" AS `first_name`, "Doe" AS `last_name`, DATE '2021-02-01' AS `signup_date`, "Canada" AS `country`
UNION ALL
SELECT CAST(11000102 AS INT64) AS `customer_id`, "Bob" AS `first_name`, "Smith" AS `last_name`, DATE '2020-07-10' AS `signup_date`, "USA" AS `country`
UNION ALL
SELECT CAST(11000103 AS INT64) AS `customer_id`, "Alice" AS `first_name`, "Johnson" AS `last_name`, DATE '2019-05-05' AS `signup_date`, "UK" AS `country`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_playtika.customers` AS a GROUP BY 1
) AS 'practice_v2_playtika.customers: seed contents';

-- contracts | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_salesforce.contracts` AS
SELECT CAST(11300001 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `num_seats`, CAST(1000 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300002 AS INT64) AS `customer_id`, CAST(15 AS INT64) AS `num_seats`, CAST(700 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300003 AS INT64) AS `customer_id`, CAST(25 AS INT64) AS `num_seats`, CAST(800 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300004 AS INT64) AS `customer_id`, CAST(5 AS INT64) AS `num_seats`, CAST(600 AS NUMERIC) AS `yearly_seat_cost`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.contracts`) = 4 AS 'practice_v2_salesforce.contracts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'contracts' AND LOWER(column_name) IN ('customer_id', 'num_seats', 'yearly_seat_cost')) = 3 AS 'practice_v2_salesforce.contracts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11300001 AS INT64) AS `customer_id`, CAST(10 AS INT64) AS `num_seats`, CAST(1000 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300002 AS INT64) AS `customer_id`, CAST(15 AS INT64) AS `num_seats`, CAST(700 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300003 AS INT64) AS `customer_id`, CAST(25 AS INT64) AS `num_seats`, CAST(800 AS NUMERIC) AS `yearly_seat_cost`
UNION ALL
SELECT CAST(11300004 AS INT64) AS `customer_id`, CAST(5 AS INT64) AS `num_seats`, CAST(600 AS NUMERIC) AS `yearly_seat_cost`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.contracts` AS a GROUP BY 1
) AS 'practice_v2_salesforce.contracts: seed contents';

-- customers | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_salesforce.customers` AS
SELECT CAST(11300001 AS INT64) AS `customer_id`, "Aster" AS `name`, CAST(100 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300002 AS INT64) AS `customer_id`, "Beryl" AS `name`, CAST(20 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300003 AS INT64) AS `customer_id`, "Cedar" AS `name`, CAST(1000 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300004 AS INT64) AS `customer_id`, "Dahlia" AS `name`, CAST(50 AS INT64) AS `employee_count`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.customers`) = 4 AS 'practice_v2_salesforce.customers: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'customers' AND LOWER(column_name) IN ('customer_id', 'name', 'employee_count')) = 3 AS 'practice_v2_salesforce.customers: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11300001 AS INT64) AS `customer_id`, "Aster" AS `name`, CAST(100 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300002 AS INT64) AS `customer_id`, "Beryl" AS `name`, CAST(20 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300003 AS INT64) AS `customer_id`, "Cedar" AS `name`, CAST(1000 AS INT64) AS `employee_count`
UNION ALL
SELECT CAST(11300004 AS INT64) AS `customer_id`, "Dahlia" AS `name`, CAST(50 AS INT64) AS `employee_count`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_salesforce.customers` AS a GROUP BY 1
) AS 'practice_v2_salesforce.customers: seed contents';

-- orders | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_shopify.orders` AS
SELECT CAST(11500001 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `order_date`
UNION ALL
SELECT CAST(11500002 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`
UNION ALL
SELECT CAST(11500003 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`
UNION ALL
SELECT CAST(11500004 AS INT64) AS `order_id`, CAST(11500002 AS INT64) AS `customer_id`, DATE '2024-01-02' AS `order_date`
UNION ALL
SELECT CAST(11500005 AS INT64) AS `order_id`, CAST(11500002 AS INT64) AS `customer_id`, DATE '2024-01-09' AS `order_date`
UNION ALL
SELECT CAST(11500006 AS INT64) AS `order_id`, CAST(11500003 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.orders`) = 6 AS 'practice_v2_shopify.orders: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'orders' AND LOWER(column_name) IN ('order_id', 'customer_id', 'order_date')) = 3 AS 'practice_v2_shopify.orders: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11500001 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-01' AS `order_date`
UNION ALL
SELECT CAST(11500002 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`
UNION ALL
SELECT CAST(11500003 AS INT64) AS `order_id`, CAST(11500001 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`
UNION ALL
SELECT CAST(11500004 AS INT64) AS `order_id`, CAST(11500002 AS INT64) AS `customer_id`, DATE '2024-01-02' AS `order_date`
UNION ALL
SELECT CAST(11500005 AS INT64) AS `order_id`, CAST(11500002 AS INT64) AS `customer_id`, DATE '2024-01-09' AS `order_date`
UNION ALL
SELECT CAST(11500006 AS INT64) AS `order_id`, CAST(11500003 AS INT64) AS `customer_id`, DATE '2024-01-04' AS `order_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.orders` AS a GROUP BY 1
) AS 'practice_v2_shopify.orders: seed contents';

-- web_events | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_shopify.web_events` AS
SELECT CAST(11600001 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600002 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 09:05:00' AS `event_time`
UNION ALL
SELECT CAST(11600003 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "purchase" AS `event_name`, DATETIME '2024-01-01 09:10:00' AS `event_time`
UNION ALL
SELECT CAST(11600004 AS INT64) AS `event_id`, CAST(11600002 AS INT64) AS `user_id`, "purchase" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600005 AS INT64) AS `event_id`, CAST(11600003 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600006 AS INT64) AS `event_id`, CAST(11600003 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 09:10:00' AS `event_time`
UNION ALL
SELECT CAST(11600007 AS INT64) AS `event_id`, CAST(11600004 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 08:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600008 AS INT64) AS `event_id`, CAST(11600004 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.web_events`) = 8 AS 'practice_v2_shopify.web_events: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'web_events' AND LOWER(column_name) IN ('event_id', 'user_id', 'event_name', 'event_time')) = 4 AS 'practice_v2_shopify.web_events: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11600001 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600002 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 09:05:00' AS `event_time`
UNION ALL
SELECT CAST(11600003 AS INT64) AS `event_id`, CAST(11600001 AS INT64) AS `user_id`, "purchase" AS `event_name`, DATETIME '2024-01-01 09:10:00' AS `event_time`
UNION ALL
SELECT CAST(11600004 AS INT64) AS `event_id`, CAST(11600002 AS INT64) AS `user_id`, "purchase" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600005 AS INT64) AS `event_id`, CAST(11600003 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600006 AS INT64) AS `event_id`, CAST(11600003 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 09:10:00' AS `event_time`
UNION ALL
SELECT CAST(11600007 AS INT64) AS `event_id`, CAST(11600004 AS INT64) AS `user_id`, "add_to_cart" AS `event_name`, DATETIME '2024-01-01 08:00:00' AS `event_time`
UNION ALL
SELECT CAST(11600008 AS INT64) AS `event_id`, CAST(11600004 AS INT64) AS `user_id`, "view" AS `event_name`, DATETIME '2024-01-01 09:00:00' AS `event_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.web_events` AS a GROUP BY 1
) AS 'practice_v2_shopify.web_events: seed contents';

-- sales | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_shopify.sales` AS
SELECT CAST(11700001 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-01-01' AS `sale_date`, CAST(100 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700002 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-04-01' AS `sale_date`, CAST(40 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700003 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-10-01' AS `sale_date`, CAST(80 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700004 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2024-07-01' AS `sale_date`, CAST(120 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700005 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2024-10-01' AS `sale_date`, CAST(50 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700006 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2023-12-31' AS `sale_date`, CAST(30 AS NUMERIC) AS `sale_amount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.sales`) = 6 AS 'practice_v2_shopify.sales: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'sales' AND LOWER(column_name) IN ('sale_id', 'category', 'sale_date', 'sale_amount')) = 4 AS 'practice_v2_shopify.sales: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11700001 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-01-01' AS `sale_date`, CAST(100 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700002 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-04-01' AS `sale_date`, CAST(40 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700003 AS INT64) AS `sale_id`, "Home" AS `category`, DATE '2024-10-01' AS `sale_date`, CAST(80 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700004 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2024-07-01' AS `sale_date`, CAST(120 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700005 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2024-10-01' AS `sale_date`, CAST(50 AS NUMERIC) AS `sale_amount`
UNION ALL
SELECT CAST(11700006 AS INT64) AS `sale_id`, "Tech" AS `category`, DATE '2023-12-31' AS `sale_date`, CAST(30 AS NUMERIC) AS `sale_amount`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_shopify.sales` AS a GROUP BY 1
) AS 'practice_v2_shopify.sales: seed contents';

-- activities | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_snapchat.activities` AS
SELECT CAST(11807274 AS INT64) AS `activity_id`, CAST(11800123 AS INT64) AS `user_id`, "open" AS `activity_type`, CAST(4.5 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-22 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11802425 AS INT64) AS `activity_id`, CAST(11800123 AS INT64) AS `user_id`, "send" AS `activity_type`, CAST(3.5 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-22 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11801413 AS INT64) AS `activity_id`, CAST(11800456 AS INT64) AS `user_id`, "send" AS `activity_type`, CAST(5.67 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-23 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11801414 AS INT64) AS `activity_id`, CAST(11800789 AS INT64) AS `user_id`, "chat" AS `activity_type`, CAST(11 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-25 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11802536 AS INT64) AS `activity_id`, CAST(11800456 AS INT64) AS `user_id`, "open" AS `activity_type`, CAST(3 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-25 12:00:00' AS `activity_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.activities`) = 5 AS 'practice_v2_snapchat.activities: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'activities' AND LOWER(column_name) IN ('activity_id', 'user_id', 'activity_type', 'time_spent', 'activity_date')) = 5 AS 'practice_v2_snapchat.activities: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11807274 AS INT64) AS `activity_id`, CAST(11800123 AS INT64) AS `user_id`, "open" AS `activity_type`, CAST(4.5 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-22 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11802425 AS INT64) AS `activity_id`, CAST(11800123 AS INT64) AS `user_id`, "send" AS `activity_type`, CAST(3.5 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-22 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11801413 AS INT64) AS `activity_id`, CAST(11800456 AS INT64) AS `user_id`, "send" AS `activity_type`, CAST(5.67 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-23 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11801414 AS INT64) AS `activity_id`, CAST(11800789 AS INT64) AS `user_id`, "chat" AS `activity_type`, CAST(11 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-25 12:00:00' AS `activity_date`
UNION ALL
SELECT CAST(11802536 AS INT64) AS `activity_id`, CAST(11800456 AS INT64) AS `user_id`, "open" AS `activity_type`, CAST(3 AS FLOAT64) AS `time_spent`, DATETIME '2022-06-25 12:00:00' AS `activity_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.activities` AS a GROUP BY 1
) AS 'practice_v2_snapchat.activities: seed contents';

-- age_breakdown | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_snapchat.age_breakdown` AS
SELECT CAST(11800123 AS INT64) AS `user_id`, "31-35" AS `age_bucket`
UNION ALL
SELECT CAST(11800456 AS INT64) AS `user_id`, "26-30" AS `age_bucket`
UNION ALL
SELECT CAST(11800789 AS INT64) AS `user_id`, "21-25" AS `age_bucket`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.age_breakdown`) = 3 AS 'practice_v2_snapchat.age_breakdown: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'age_breakdown' AND LOWER(column_name) IN ('user_id', 'age_bucket')) = 2 AS 'practice_v2_snapchat.age_breakdown: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(11800123 AS INT64) AS `user_id`, "31-35" AS `age_bucket`
UNION ALL
SELECT CAST(11800456 AS INT64) AS `user_id`, "26-30" AS `age_bucket`
UNION ALL
SELECT CAST(11800789 AS INT64) AS `user_id`, "21-25" AS `age_bucket`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_snapchat.age_breakdown` AS a GROUP BY 1
) AS 'practice_v2_snapchat.age_breakdown: seed contents';

-- contacts | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_snowflake.contacts` AS
SELECT CAST(12000001 AS INT64) AS `contact_id`, "andy.markus@att.net" AS `email`
UNION ALL
SELECT CAST(12000002 AS INT64) AS `contact_id`, "rajan.bhatt@capitalone.com" AS `email`
UNION ALL
SELECT CAST(12000003 AS INT64) AS `contact_id`, "lissa_rogers@jetblue.com" AS `email`
UNION ALL
SELECT CAST(12000004 AS INT64) AS `contact_id`, "kevinliu@square.com" AS `email`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.contacts`) = 4 AS 'practice_v2_snowflake.contacts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'contacts' AND LOWER(column_name) IN ('contact_id', 'email')) = 2 AS 'practice_v2_snowflake.contacts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12000001 AS INT64) AS `contact_id`, "andy.markus@att.net" AS `email`
UNION ALL
SELECT CAST(12000002 AS INT64) AS `contact_id`, "rajan.bhatt@capitalone.com" AS `email`
UNION ALL
SELECT CAST(12000003 AS INT64) AS `contact_id`, "lissa_rogers@jetblue.com" AS `email`
UNION ALL
SELECT CAST(12000004 AS INT64) AS `contact_id`, "kevinliu@square.com" AS `email`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_snowflake.contacts` AS a GROUP BY 1
) AS 'practice_v2_snowflake.contacts: seed contents';

-- streaming_history | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_spotify.streaming_history` AS
SELECT CAST(12110011 AS INT64) AS `history_id`, CAST(12100777 AS INT64) AS `user_id`, CAST(12101238 AS INT64) AS `song_id`, CAST(11 AS INT64) AS `song_plays`
UNION ALL
SELECT CAST(12112452 AS INT64) AS `history_id`, CAST(12100695 AS INT64) AS `user_id`, CAST(12104520 AS INT64) AS `song_id`, CAST(1 AS INT64) AS `song_plays`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.streaming_history`) = 2 AS 'practice_v2_spotify.streaming_history: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'streaming_history' AND LOWER(column_name) IN ('history_id', 'user_id', 'song_id', 'song_plays')) = 4 AS 'practice_v2_spotify.streaming_history: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12110011 AS INT64) AS `history_id`, CAST(12100777 AS INT64) AS `user_id`, CAST(12101238 AS INT64) AS `song_id`, CAST(11 AS INT64) AS `song_plays`
UNION ALL
SELECT CAST(12112452 AS INT64) AS `history_id`, CAST(12100695 AS INT64) AS `user_id`, CAST(12104520 AS INT64) AS `song_id`, CAST(1 AS INT64) AS `song_plays`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.streaming_history` AS a GROUP BY 1
) AS 'practice_v2_spotify.streaming_history: seed contents';

-- streaming_events | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_spotify.streaming_events` AS
SELECT CAST(12100777 AS INT64) AS `user_id`, CAST(12101238 AS INT64) AS `song_id`, DATETIME '2022-08-01 12:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100695 AS INT64) AS `user_id`, CAST(12104520 AS INT64) AS `song_id`, DATETIME '2022-08-04 08:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100125 AS INT64) AS `user_id`, CAST(12109630 AS INT64) AS `song_id`, DATETIME '2022-08-04 16:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100695 AS INT64) AS `user_id`, CAST(12109852 AS INT64) AS `song_id`, DATETIME '2022-08-07 12:00:00' AS `listen_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.streaming_events`) = 4 AS 'practice_v2_spotify.streaming_events: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'streaming_events' AND LOWER(column_name) IN ('user_id', 'song_id', 'listen_time')) = 3 AS 'practice_v2_spotify.streaming_events: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12100777 AS INT64) AS `user_id`, CAST(12101238 AS INT64) AS `song_id`, DATETIME '2022-08-01 12:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100695 AS INT64) AS `user_id`, CAST(12104520 AS INT64) AS `song_id`, DATETIME '2022-08-04 08:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100125 AS INT64) AS `user_id`, CAST(12109630 AS INT64) AS `song_id`, DATETIME '2022-08-04 16:00:00' AS `listen_time`
UNION ALL
SELECT CAST(12100695 AS INT64) AS `user_id`, CAST(12109852 AS INT64) AS `song_id`, DATETIME '2022-08-07 12:00:00' AS `listen_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_spotify.streaming_events` AS a GROUP BY 1
) AS 'practice_v2_spotify.streaming_events: seed contents';

-- transactions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_stripe.transactions` AS
SELECT CAST(12200001 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200002 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:08:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200003 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:28:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200004 AS INT64) AS `transaction_id`, CAST(12200102 AS INT64) AS `merchant_id`, CAST(12200002 AS INT64) AS `credit_card_id`, CAST(300 AS INT64) AS `amount`, DATETIME '2022-09-25 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200006 AS INT64) AS `transaction_id`, CAST(12200102 AS INT64) AS `merchant_id`, CAST(12200002 AS INT64) AS `credit_card_id`, CAST(400 AS INT64) AS `amount`, DATETIME '2022-09-25 14:00:00' AS `transaction_timestamp`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_stripe.transactions`) = 5 AS 'practice_v2_stripe.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_stripe.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'merchant_id', 'credit_card_id', 'amount', 'transaction_timestamp')) = 5 AS 'practice_v2_stripe.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12200001 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200002 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:08:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200003 AS INT64) AS `transaction_id`, CAST(12200101 AS INT64) AS `merchant_id`, CAST(12200001 AS INT64) AS `credit_card_id`, CAST(100 AS INT64) AS `amount`, DATETIME '2022-09-25 12:28:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200004 AS INT64) AS `transaction_id`, CAST(12200102 AS INT64) AS `merchant_id`, CAST(12200002 AS INT64) AS `credit_card_id`, CAST(300 AS INT64) AS `amount`, DATETIME '2022-09-25 12:00:00' AS `transaction_timestamp`
UNION ALL
SELECT CAST(12200006 AS INT64) AS `transaction_id`, CAST(12200102 AS INT64) AS `merchant_id`, CAST(12200002 AS INT64) AS `credit_card_id`, CAST(400 AS INT64) AS `amount`, DATETIME '2022-09-25 14:00:00' AS `transaction_timestamp`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_stripe.transactions` AS a GROUP BY 1
) AS 'practice_v2_stripe.transactions: seed contents';

-- supplier_inventory | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_swiggy.supplier_inventory` AS
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`
UNION ALL
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `stock_quantity`, DATE '2022-01-02' AS `record_date`
UNION ALL
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(0 AS INT64) AS `stock_quantity`, DATE '2022-01-03' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(8 AS INT64) AS `stock_quantity`, DATE '2022-01-02' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300002 AS INT64) AS `product_id`, CAST(12 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_swiggy.supplier_inventory`) = 6 AS 'practice_v2_swiggy.supplier_inventory: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_swiggy.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'supplier_inventory' AND LOWER(column_name) IN ('supplier_id', 'product_id', 'stock_quantity', 'record_date')) = 4 AS 'practice_v2_swiggy.supplier_inventory: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(20 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`
UNION ALL
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(10 AS INT64) AS `stock_quantity`, DATE '2022-01-02' AS `record_date`
UNION ALL
SELECT CAST(12300001 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(0 AS INT64) AS `stock_quantity`, DATE '2022-01-03' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(5 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300001 AS INT64) AS `product_id`, CAST(8 AS INT64) AS `stock_quantity`, DATE '2022-01-02' AS `record_date`
UNION ALL
SELECT CAST(12300002 AS INT64) AS `supplier_id`, CAST(12300002 AS INT64) AS `product_id`, CAST(12 AS INT64) AS `stock_quantity`, DATE '2022-01-01' AS `record_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_swiggy.supplier_inventory` AS a GROUP BY 1
) AS 'practice_v2_swiggy.supplier_inventory: seed contents';

-- publisher_daily_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_taboola.publisher_daily_clicks` AS
SELECT DATE '2022-01-01' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(5000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-02' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(7000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-03' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(12000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-04' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(6000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-05' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(8000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-06' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(15000 AS INT64) AS `clicks`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.publisher_daily_clicks`) = 6 AS 'practice_v2_taboola.publisher_daily_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'publisher_daily_clicks' AND LOWER(column_name) IN ('date', 'publisher_id', 'clicks')) = 3 AS 'practice_v2_taboola.publisher_daily_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT DATE '2022-01-01' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(5000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-02' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(7000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-03' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(12000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-04' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(6000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-05' AS `date`, CAST(12600001 AS INT64) AS `publisher_id`, CAST(8000 AS INT64) AS `clicks`
UNION ALL
SELECT DATE '2022-01-06' AS `date`, CAST(12600002 AS INT64) AS `publisher_id`, CAST(15000 AS INT64) AS `clicks`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.publisher_daily_clicks` AS a GROUP BY 1
) AS 'practice_v2_taboola.publisher_daily_clicks: seed contents';

-- campaign_daily_stats | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_taboola.campaign_daily_stats` AS
SELECT CAST(12701001 AS INT64) AS `campaign_id`, DATE '2022-01-01' AS `date`, CAST(5000 AS INT64) AS `impressions`, CAST(50 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701002 AS INT64) AS `campaign_id`, DATE '2022-01-02' AS `date`, CAST(8000 AS INT64) AS `impressions`, CAST(160 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701001 AS INT64) AS `campaign_id`, DATE '2022-01-03' AS `date`, CAST(4500 AS INT64) AS `impressions`, CAST(45 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701003 AS INT64) AS `campaign_id`, DATE '2022-01-04' AS `date`, CAST(7000 AS INT64) AS `impressions`, CAST(140 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701002 AS INT64) AS `campaign_id`, DATE '2022-01-05' AS `date`, CAST(6000 AS INT64) AS `impressions`, CAST(120 AS INT64) AS `clicks`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.campaign_daily_stats`) = 5 AS 'practice_v2_taboola.campaign_daily_stats: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'campaign_daily_stats' AND LOWER(column_name) IN ('campaign_id', 'date', 'impressions', 'clicks')) = 4 AS 'practice_v2_taboola.campaign_daily_stats: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(12701001 AS INT64) AS `campaign_id`, DATE '2022-01-01' AS `date`, CAST(5000 AS INT64) AS `impressions`, CAST(50 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701002 AS INT64) AS `campaign_id`, DATE '2022-01-02' AS `date`, CAST(8000 AS INT64) AS `impressions`, CAST(160 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701001 AS INT64) AS `campaign_id`, DATE '2022-01-03' AS `date`, CAST(4500 AS INT64) AS `impressions`, CAST(45 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701003 AS INT64) AS `campaign_id`, DATE '2022-01-04' AS `date`, CAST(7000 AS INT64) AS `impressions`, CAST(140 AS INT64) AS `clicks`
UNION ALL
SELECT CAST(12701002 AS INT64) AS `campaign_id`, DATE '2022-01-05' AS `date`, CAST(6000 AS INT64) AS `impressions`, CAST(120 AS INT64) AS `clicks`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_taboola.campaign_daily_stats` AS a GROUP BY 1
) AS 'practice_v2_taboola.campaign_daily_stats: seed contents';

-- video_views | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.video_views` AS
SELECT CAST(13300123 AS INT64) AS `user_id`, CAST(13300001 AS INT64) AS `video_id`, CAST(60 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300265 AS INT64) AS `user_id`, CAST(13300002 AS INT64) AS `video_id`, CAST(30 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300362 AS INT64) AS `user_id`, CAST(13300003 AS INT64) AS `video_id`, CAST(55 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300192 AS INT64) AS `user_id`, CAST(13300004 AS INT64) AS `video_id`, CAST(120 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300981 AS INT64) AS `user_id`, CAST(13300005 AS INT64) AS `video_id`, CAST(25 AS INT64) AS `watched_duration_secs`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.video_views`) = 5 AS 'practice_v2_tiktok.video_views: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'video_views' AND LOWER(column_name) IN ('user_id', 'video_id', 'watched_duration_secs')) = 3 AS 'practice_v2_tiktok.video_views: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(13300123 AS INT64) AS `user_id`, CAST(13300001 AS INT64) AS `video_id`, CAST(60 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300265 AS INT64) AS `user_id`, CAST(13300002 AS INT64) AS `video_id`, CAST(30 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300362 AS INT64) AS `user_id`, CAST(13300003 AS INT64) AS `video_id`, CAST(55 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300192 AS INT64) AS `user_id`, CAST(13300004 AS INT64) AS `video_id`, CAST(120 AS INT64) AS `watched_duration_secs`
UNION ALL
SELECT CAST(13300981 AS INT64) AS `user_id`, CAST(13300005 AS INT64) AS `video_id`, CAST(25 AS INT64) AS `watched_duration_secs`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.video_views` AS a GROUP BY 1
) AS 'practice_v2_tiktok.video_views: seed contents';

-- video_likes | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.video_likes` AS
SELECT CAST(13300123 AS INT64) AS `user_id`, CAST(13300001 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300265 AS INT64) AS `user_id`, CAST(13300002 AS INT64) AS `video_id`, FALSE AS `liked`
UNION ALL
SELECT CAST(13300362 AS INT64) AS `user_id`, CAST(13300003 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300192 AS INT64) AS `user_id`, CAST(13300004 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300981 AS INT64) AS `user_id`, CAST(13300005 AS INT64) AS `video_id`, TRUE AS `liked`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.video_likes`) = 5 AS 'practice_v2_tiktok.video_likes: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'video_likes' AND LOWER(column_name) IN ('user_id', 'video_id', 'liked')) = 3 AS 'practice_v2_tiktok.video_likes: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(13300123 AS INT64) AS `user_id`, CAST(13300001 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300265 AS INT64) AS `user_id`, CAST(13300002 AS INT64) AS `video_id`, FALSE AS `liked`
UNION ALL
SELECT CAST(13300362 AS INT64) AS `user_id`, CAST(13300003 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300192 AS INT64) AS `user_id`, CAST(13300004 AS INT64) AS `video_id`, TRUE AS `liked`
UNION ALL
SELECT CAST(13300981 AS INT64) AS `user_id`, CAST(13300005 AS INT64) AS `video_id`, TRUE AS `liked`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.video_likes` AS a GROUP BY 1
) AS 'practice_v2_tiktok.video_likes: seed contents';

-- user_video_daily_metrics | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_tiktok.user_video_daily_metrics` AS
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV567" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(150 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV234" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(80 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV890" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(150 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV101" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(300 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV111" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(200 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV123" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(100 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV456" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(120 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV789" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(500 AS INT64) AS `likes`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.user_video_daily_metrics`) = 8 AS 'practice_v2_tiktok.user_video_daily_metrics: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_video_daily_metrics' AND LOWER(column_name) IN ('user_id', 'video_id', 'date', 'likes')) = 4 AS 'practice_v2_tiktok.user_video_daily_metrics: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV567" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(150 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV234" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(80 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV890" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(150 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV101" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(300 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV111" AS `video_id`, DATE '2022-10-01' AS `date`, CAST(200 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV123" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(100 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400101 AS INT64) AS `user_id`, "VV456" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(120 AS INT64) AS `likes`
UNION ALL
SELECT CAST(13400102 AS INT64) AS `user_id`, "VV789" AS `video_id`, DATE '2022-10-02' AS `date`, CAST(500 AS INT64) AS `likes`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_tiktok.user_video_daily_metrics` AS a GROUP BY 1
) AS 'practice_v2_tiktok.user_video_daily_metrics: seed contents';

-- daily_tweet_counts | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_twitter.daily_tweet_counts` AS
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `tweet_date`, CAST(2 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-02 00:00:00' AS `tweet_date`, CAST(1 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-03 00:00:00' AS `tweet_date`, CAST(3 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-04 00:00:00' AS `tweet_date`, CAST(4 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-05 00:00:00' AS `tweet_date`, CAST(5 AS INT64) AS `tweet_count`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.daily_tweet_counts`) = 5 AS 'practice_v2_twitter.daily_tweet_counts: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'daily_tweet_counts' AND LOWER(column_name) IN ('user_id', 'tweet_date', 'tweet_count')) = 3 AS 'practice_v2_twitter.daily_tweet_counts: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-01 00:00:00' AS `tweet_date`, CAST(2 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-02 00:00:00' AS `tweet_date`, CAST(1 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-03 00:00:00' AS `tweet_date`, CAST(3 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-04 00:00:00' AS `tweet_date`, CAST(4 AS INT64) AS `tweet_count`
UNION ALL
SELECT CAST(13700111 AS INT64) AS `user_id`, TIMESTAMP '2022-06-05 00:00:00' AS `tweet_date`, CAST(5 AS INT64) AS `tweet_count`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.daily_tweet_counts` AS a GROUP BY 1
) AS 'practice_v2_twitter.daily_tweet_counts: seed contents';

-- user_sessions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_twitter.user_sessions` AS
SELECT CAST(13800001 AS INT64) AS `session_id`, CAST(13800001 AS INT64) AS `user_id`, "web" AS `session_type`, CAST(10 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`
UNION ALL
SELECT CAST(13800002 AS INT64) AS `session_id`, CAST(13800001 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(20 AS INT64) AS `duration`, DATE '2022-01-02' AS `start_date`
UNION ALL
SELECT CAST(13800003 AS INT64) AS `session_id`, CAST(13800002 AS INT64) AS `user_id`, "web" AS `session_type`, CAST(5 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`
UNION ALL
SELECT CAST(13800004 AS INT64) AS `session_id`, CAST(13800002 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(30 AS INT64) AS `duration`, DATE '2022-01-03' AS `start_date`
UNION ALL
SELECT CAST(13800005 AS INT64) AS `session_id`, CAST(13800003 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(2 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.user_sessions`) = 5 AS 'practice_v2_twitter.user_sessions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'user_sessions' AND LOWER(column_name) IN ('session_id', 'user_id', 'session_type', 'duration', 'start_date')) = 5 AS 'practice_v2_twitter.user_sessions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(13800001 AS INT64) AS `session_id`, CAST(13800001 AS INT64) AS `user_id`, "web" AS `session_type`, CAST(10 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`
UNION ALL
SELECT CAST(13800002 AS INT64) AS `session_id`, CAST(13800001 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(20 AS INT64) AS `duration`, DATE '2022-01-02' AS `start_date`
UNION ALL
SELECT CAST(13800003 AS INT64) AS `session_id`, CAST(13800002 AS INT64) AS `user_id`, "web" AS `session_type`, CAST(5 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`
UNION ALL
SELECT CAST(13800004 AS INT64) AS `session_id`, CAST(13800002 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(30 AS INT64) AS `duration`, DATE '2022-01-03' AS `start_date`
UNION ALL
SELECT CAST(13800005 AS INT64) AS `session_id`, CAST(13800003 AS INT64) AS `user_id`, "app" AS `session_type`, CAST(2 AS INT64) AS `duration`, DATE '2022-01-01' AS `start_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_twitter.user_sessions` AS a GROUP BY 1
) AS 'practice_v2_twitter.user_sessions: seed contents';

-- transactions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.transactions` AS
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(100.5 AS NUMERIC) AS `spend`, DATETIME '2022-01-08 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(55 AS NUMERIC) AS `spend`, DATETIME '2022-01-10 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000121 AS INT64) AS `user_id`, CAST(36 AS NUMERIC) AS `spend`, DATETIME '2022-01-18 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000145 AS INT64) AS `user_id`, CAST(24.99 AS NUMERIC) AS `spend`, DATETIME '2022-01-26 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(89.6 AS NUMERIC) AS `spend`, DATETIME '2022-02-05 12:00:00' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.transactions`) = 5 AS 'practice_v2_uber.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('user_id', 'spend', 'transaction_date')) = 3 AS 'practice_v2_uber.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(100.5 AS NUMERIC) AS `spend`, DATETIME '2022-01-08 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(55 AS NUMERIC) AS `spend`, DATETIME '2022-01-10 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000121 AS INT64) AS `user_id`, CAST(36 AS NUMERIC) AS `spend`, DATETIME '2022-01-18 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000145 AS INT64) AS `user_id`, CAST(24.99 AS NUMERIC) AS `spend`, DATETIME '2022-01-26 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(14000111 AS INT64) AS `user_id`, CAST(89.6 AS NUMERIC) AS `spend`, DATETIME '2022-02-05 12:00:00' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.transactions` AS a GROUP BY 1
) AS 'practice_v2_uber.transactions: seed contents';

-- rides | 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.rides` AS
SELECT CAST(14188031 AS INT64) AS `ride_id`, CAST(14161023 AS INT64) AS `user_id`, CAST(14100005 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 08:15:00' AS `start_time`, DATETIME '2021-07-01 08:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188032 AS INT64) AS `ride_id`, CAST(14161024 AS INT64) AS `user_id`, CAST(14100001 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 09:15:00' AS `start_time`, DATETIME '2021-07-01 09:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188033 AS INT64) AS `ride_id`, CAST(14161025 AS INT64) AS `user_id`, CAST(14100002 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 10:15:00' AS `start_time`, DATETIME '2021-07-01 10:45:00' AS `end_time`, TRUE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188034 AS INT64) AS `ride_id`, CAST(14161026 AS INT64) AS `user_id`, CAST(14100005 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 11:15:00' AS `start_time`, DATETIME '2021-07-01 11:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188035 AS INT64) AS `ride_id`, CAST(14161027 AS INT64) AS `user_id`, CAST(14100003 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 12:15:00' AS `start_time`, DATETIME '2021-07-01 12:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300101 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300201 AS INT64) AS `driver_id`, "New York" AS `city`, CAST(25.5 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300102 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300202 AS INT64) AS `driver_id`, "San Francisco" AS `city`, CAST(18 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300103 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300203 AS INT64) AS `driver_id`, "Chicago" AS `city`, CAST(22.75 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300104 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300201 AS INT64) AS `driver_id`, "San Francisco" AS `city`, CAST(30 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300105 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300202 AS INT64) AS `driver_id`, "New York" AS `city`, CAST(20 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14400001 AS INT64) AS `ride_id`, CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-08-15' AS `ride_date`
UNION ALL
SELECT CAST(14400002 AS INT64) AS `ride_id`, CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-08-16' AS `ride_date`
UNION ALL
SELECT CAST(14400003 AS INT64) AS `ride_id`, CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-09-20' AS `ride_date`
UNION ALL
SELECT CAST(14400004 AS INT64) AS `ride_id`, CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-09-23' AS `ride_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.rides`) = 14 AS 'practice_v2_uber.rides: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'rides' AND LOWER(column_name) IN ('ride_id', 'user_id', 'vehicle_type_id', 'start_time', 'end_time', 'cancelled', 'driver_id', 'city', 'fare_amount', 'ride_date')) = 10 AS 'practice_v2_uber.rides: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14188031 AS INT64) AS `ride_id`, CAST(14161023 AS INT64) AS `user_id`, CAST(14100005 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 08:15:00' AS `start_time`, DATETIME '2021-07-01 08:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188032 AS INT64) AS `ride_id`, CAST(14161024 AS INT64) AS `user_id`, CAST(14100001 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 09:15:00' AS `start_time`, DATETIME '2021-07-01 09:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188033 AS INT64) AS `ride_id`, CAST(14161025 AS INT64) AS `user_id`, CAST(14100002 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 10:15:00' AS `start_time`, DATETIME '2021-07-01 10:45:00' AS `end_time`, TRUE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188034 AS INT64) AS `ride_id`, CAST(14161026 AS INT64) AS `user_id`, CAST(14100005 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 11:15:00' AS `start_time`, DATETIME '2021-07-01 11:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14188035 AS INT64) AS `ride_id`, CAST(14161027 AS INT64) AS `user_id`, CAST(14100003 AS INT64) AS `vehicle_type_id`, DATETIME '2021-07-01 12:15:00' AS `start_time`, DATETIME '2021-07-01 12:45:00' AS `end_time`, FALSE AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300101 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300201 AS INT64) AS `driver_id`, "New York" AS `city`, CAST(25.5 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300102 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300202 AS INT64) AS `driver_id`, "San Francisco" AS `city`, CAST(18 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300103 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300203 AS INT64) AS `driver_id`, "Chicago" AS `city`, CAST(22.75 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300104 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300201 AS INT64) AS `driver_id`, "San Francisco" AS `city`, CAST(30 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14300105 AS INT64) AS `ride_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(14300202 AS INT64) AS `driver_id`, "New York" AS `city`, CAST(20 AS NUMERIC) AS `fare_amount`, CAST(NULL AS DATE) AS `ride_date`
UNION ALL
SELECT CAST(14400001 AS INT64) AS `ride_id`, CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-08-15' AS `ride_date`
UNION ALL
SELECT CAST(14400002 AS INT64) AS `ride_id`, CAST(14400001 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-08-16' AS `ride_date`
UNION ALL
SELECT CAST(14400003 AS INT64) AS `ride_id`, CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-09-20' AS `ride_date`
UNION ALL
SELECT CAST(14400004 AS INT64) AS `ride_id`, CAST(14400002 AS INT64) AS `user_id`, CAST(NULL AS INT64) AS `vehicle_type_id`, CAST(NULL AS DATETIME) AS `start_time`, CAST(NULL AS DATETIME) AS `end_time`, CAST(NULL AS BOOL) AS `cancelled`, CAST(NULL AS INT64) AS `driver_id`, CAST(NULL AS STRING) AS `city`, CAST(NULL AS NUMERIC) AS `fare_amount`, DATE '2022-09-23' AS `ride_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.rides` AS a GROUP BY 1
) AS 'practice_v2_uber.rides: seed contents';

-- vehicles | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.vehicles` AS
SELECT CAST(14100001 AS INT64) AS `vehicle_type_id`, "Bike" AS `vehicle_type`
UNION ALL
SELECT CAST(14100002 AS INT64) AS `vehicle_type_id`, "Car" AS `vehicle_type`
UNION ALL
SELECT CAST(14100003 AS INT64) AS `vehicle_type_id`, "SUV" AS `vehicle_type`
UNION ALL
SELECT CAST(14100004 AS INT64) AS `vehicle_type_id`, "Luxury Car" AS `vehicle_type`
UNION ALL
SELECT CAST(14100005 AS INT64) AS `vehicle_type_id`, "Scooter" AS `vehicle_type`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.vehicles`) = 5 AS 'practice_v2_uber.vehicles: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'vehicles' AND LOWER(column_name) IN ('vehicle_type_id', 'vehicle_type')) = 2 AS 'practice_v2_uber.vehicles: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14100001 AS INT64) AS `vehicle_type_id`, "Bike" AS `vehicle_type`
UNION ALL
SELECT CAST(14100002 AS INT64) AS `vehicle_type_id`, "Car" AS `vehicle_type`
UNION ALL
SELECT CAST(14100003 AS INT64) AS `vehicle_type_id`, "SUV" AS `vehicle_type`
UNION ALL
SELECT CAST(14100004 AS INT64) AS `vehicle_type_id`, "Luxury Car" AS `vehicle_type`
UNION ALL
SELECT CAST(14100005 AS INT64) AS `vehicle_type_id`, "Scooter" AS `vehicle_type`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.vehicles` AS a GROUP BY 1
) AS 'practice_v2_uber.vehicles: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.ad_clicks` AS
SELECT CAST(14200101 AS INT64) AS `click_id`, CAST(14200007 AS INT64) AS `user_id`, CAST(14200500 AS INT64) AS `ad_id`, DATETIME '2022-07-01 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200102 AS INT64) AS `click_id`, CAST(14200008 AS INT64) AS `user_id`, CAST(14200600 AS INT64) AS `ad_id`, DATETIME '2022-07-02 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200103 AS INT64) AS `click_id`, CAST(14200007 AS INT64) AS `user_id`, CAST(14200500 AS INT64) AS `ad_id`, DATETIME '2022-07-03 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200104 AS INT64) AS `click_id`, CAST(14200008 AS INT64) AS `user_id`, CAST(14200600 AS INT64) AS `ad_id`, DATETIME '2022-07-04 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200105 AS INT64) AS `click_id`, CAST(14200009 AS INT64) AS `user_id`, CAST(14200700 AS INT64) AS `ad_id`, DATETIME '2022-07-05 00:00:00' AS `click_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ad_clicks`) = 5 AS 'practice_v2_uber.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('click_id', 'user_id', 'ad_id', 'click_date')) = 4 AS 'practice_v2_uber.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14200101 AS INT64) AS `click_id`, CAST(14200007 AS INT64) AS `user_id`, CAST(14200500 AS INT64) AS `ad_id`, DATETIME '2022-07-01 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200102 AS INT64) AS `click_id`, CAST(14200008 AS INT64) AS `user_id`, CAST(14200600 AS INT64) AS `ad_id`, DATETIME '2022-07-02 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200103 AS INT64) AS `click_id`, CAST(14200007 AS INT64) AS `user_id`, CAST(14200500 AS INT64) AS `ad_id`, DATETIME '2022-07-03 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200104 AS INT64) AS `click_id`, CAST(14200008 AS INT64) AS `user_id`, CAST(14200600 AS INT64) AS `ad_id`, DATETIME '2022-07-04 00:00:00' AS `click_date`
UNION ALL
SELECT CAST(14200105 AS INT64) AS `click_id`, CAST(14200009 AS INT64) AS `user_id`, CAST(14200700 AS INT64) AS `ad_id`, DATETIME '2022-07-05 00:00:00' AS `click_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_uber.ad_clicks: seed contents';

-- ride_bookings | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.ride_bookings` AS
SELECT CAST(14200201 AS INT64) AS `booking_id`, CAST(14200007 AS INT64) AS `user_id`, DATETIME '2022-07-01 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200202 AS INT64) AS `booking_id`, CAST(14200007 AS INT64) AS `user_id`, DATETIME '2022-07-03 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200203 AS INT64) AS `booking_id`, CAST(14200009 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200204 AS INT64) AS `booking_id`, CAST(14200010 AS INT64) AS `user_id`, DATETIME '2022-07-06 00:00:00' AS `booking_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ride_bookings`) = 4 AS 'practice_v2_uber.ride_bookings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ride_bookings' AND LOWER(column_name) IN ('booking_id', 'user_id', 'booking_date')) = 3 AS 'practice_v2_uber.ride_bookings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14200201 AS INT64) AS `booking_id`, CAST(14200007 AS INT64) AS `user_id`, DATETIME '2022-07-01 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200202 AS INT64) AS `booking_id`, CAST(14200007 AS INT64) AS `user_id`, DATETIME '2022-07-03 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200203 AS INT64) AS `booking_id`, CAST(14200009 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `booking_date`
UNION ALL
SELECT CAST(14200204 AS INT64) AS `booking_id`, CAST(14200010 AS INT64) AS `user_id`, DATETIME '2022-07-06 00:00:00' AS `booking_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ride_bookings` AS a GROUP BY 1
) AS 'practice_v2_uber.ride_bookings: seed contents';

-- ride_ratings | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_uber.ride_ratings` AS
SELECT CAST(14300101 AS INT64) AS `ride_id`, CAST(4.3 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300102 AS INT64) AS `ride_id`, CAST(4.1 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300103 AS INT64) AS `ride_id`, CAST(4.8 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300104 AS INT64) AS `ride_id`, CAST(4.7 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300105 AS INT64) AS `ride_id`, CAST(3.9 AS NUMERIC) AS `rating`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ride_ratings`) = 5 AS 'practice_v2_uber.ride_ratings: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_uber.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ride_ratings' AND LOWER(column_name) IN ('ride_id', 'rating')) = 2 AS 'practice_v2_uber.ride_ratings: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(14300101 AS INT64) AS `ride_id`, CAST(4.3 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300102 AS INT64) AS `ride_id`, CAST(4.1 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300103 AS INT64) AS `ride_id`, CAST(4.8 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300104 AS INT64) AS `ride_id`, CAST(4.7 AS NUMERIC) AS `rating`
UNION ALL
SELECT CAST(14300105 AS INT64) AS `ride_id`, CAST(3.9 AS NUMERIC) AS `rating`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_uber.ride_ratings` AS a GROUP BY 1
) AS 'practice_v2_uber.ride_ratings: seed contents';

-- phone_calls | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_verizon.phone_calls` AS
SELECT CAST(15000001 AS INT64) AS `caller_id`, CAST(15000002 AS INT64) AS `receiver_id`, TIMESTAMP '2022-07-04 10:13:49' AS `call_time`
UNION ALL
SELECT CAST(15000001 AS INT64) AS `caller_id`, CAST(15000005 AS INT64) AS `receiver_id`, TIMESTAMP '2022-08-21 23:54:56' AS `call_time`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, CAST(15000001 AS INT64) AS `receiver_id`, TIMESTAMP '2022-05-13 17:24:06' AS `call_time`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, CAST(15000006 AS INT64) AS `receiver_id`, TIMESTAMP '2022-03-18 12:11:49' AS `call_time`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.phone_calls`) = 4 AS 'practice_v2_verizon.phone_calls: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'phone_calls' AND LOWER(column_name) IN ('caller_id', 'receiver_id', 'call_time')) = 3 AS 'practice_v2_verizon.phone_calls: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15000001 AS INT64) AS `caller_id`, CAST(15000002 AS INT64) AS `receiver_id`, TIMESTAMP '2022-07-04 10:13:49' AS `call_time`
UNION ALL
SELECT CAST(15000001 AS INT64) AS `caller_id`, CAST(15000005 AS INT64) AS `receiver_id`, TIMESTAMP '2022-08-21 23:54:56' AS `call_time`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, CAST(15000001 AS INT64) AS `receiver_id`, TIMESTAMP '2022-05-13 17:24:06' AS `call_time`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, CAST(15000006 AS INT64) AS `receiver_id`, TIMESTAMP '2022-03-18 12:11:49' AS `call_time`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.phone_calls` AS a GROUP BY 1
) AS 'practice_v2_verizon.phone_calls: seed contents';

-- phone_info | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_verizon.phone_info` AS
SELECT CAST(15000001 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-212-897-1964" AS `phone_number`
UNION ALL
SELECT CAST(15000002 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-703-346-9529" AS `phone_number`
UNION ALL
SELECT CAST(15000003 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-650-828-4774" AS `phone_number`
UNION ALL
SELECT CAST(15000004 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-415-224-6663" AS `phone_number`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, "IN" AS `country_id`, "Vodafone" AS `network`, "+91 7503-907302" AS `phone_number`
UNION ALL
SELECT CAST(15000006 AS INT64) AS `caller_id`, "IN" AS `country_id`, "Vodafone" AS `network`, "+91 2287-664895" AS `phone_number`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.phone_info`) = 6 AS 'practice_v2_verizon.phone_info: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'phone_info' AND LOWER(column_name) IN ('caller_id', 'country_id', 'network', 'phone_number')) = 4 AS 'practice_v2_verizon.phone_info: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15000001 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-212-897-1964" AS `phone_number`
UNION ALL
SELECT CAST(15000002 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-703-346-9529" AS `phone_number`
UNION ALL
SELECT CAST(15000003 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-650-828-4774" AS `phone_number`
UNION ALL
SELECT CAST(15000004 AS INT64) AS `caller_id`, "US" AS `country_id`, "Verizon" AS `network`, "+1-415-224-6663" AS `phone_number`
UNION ALL
SELECT CAST(15000005 AS INT64) AS `caller_id`, "IN" AS `country_id`, "Vodafone" AS `network`, "+91 7503-907302" AS `phone_number`
UNION ALL
SELECT CAST(15000006 AS INT64) AS `caller_id`, "IN" AS `country_id`, "Vodafone" AS `network`, "+91 2287-664895" AS `phone_number`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_verizon.phone_info` AS a GROUP BY 1
) AS 'practice_v2_verizon.phone_info: seed contents';

-- merchant_transactions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_visa.merchant_transactions` AS
SELECT CAST(15200001 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(100 AS NUMERIC) AS `amount`, DATETIME '2022-07-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200002 AS INT64) AS `transaction_id`, "withdrawal" AS `type`, CAST(25 AS NUMERIC) AS `amount`, DATETIME '2022-07-01 11:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200003 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(60 AS NUMERIC) AS `amount`, DATETIME '2022-07-02 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200004 AS INT64) AS `transaction_id`, "withdrawal" AS `type`, CAST(30 AS NUMERIC) AS `amount`, DATETIME '2022-08-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200005 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(100 AS NUMERIC) AS `amount`, DATETIME '2022-08-02 10:00:00' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_visa.merchant_transactions`) = 5 AS 'practice_v2_visa.merchant_transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_visa.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'merchant_transactions' AND LOWER(column_name) IN ('transaction_id', 'type', 'amount', 'transaction_date')) = 4 AS 'practice_v2_visa.merchant_transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15200001 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(100 AS NUMERIC) AS `amount`, DATETIME '2022-07-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200002 AS INT64) AS `transaction_id`, "withdrawal" AS `type`, CAST(25 AS NUMERIC) AS `amount`, DATETIME '2022-07-01 11:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200003 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(60 AS NUMERIC) AS `amount`, DATETIME '2022-07-02 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200004 AS INT64) AS `transaction_id`, "withdrawal" AS `type`, CAST(30 AS NUMERIC) AS `amount`, DATETIME '2022-08-01 10:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15200005 AS INT64) AS `transaction_id`, "deposit" AS `type`, CAST(100 AS NUMERIC) AS `amount`, DATETIME '2022-08-02 10:00:00' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_visa.merchant_transactions` AS a GROUP BY 1
) AS 'practice_v2_visa.merchant_transactions: seed contents';

-- purchases | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_walmart.purchases` AS
SELECT CAST(15303673 AS INT64) AS `product_id`, CAST(15300123 AS INT64) AS `user_id`, CAST(68.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15309623 AS INT64) AS `product_id`, CAST(15300123 AS INT64) AS `user_id`, CAST(274.1 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15301467 AS INT64) AS `product_id`, CAST(15300115 AS INT64) AS `user_id`, CAST(19.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15302513 AS INT64) AS `product_id`, CAST(15300159 AS INT64) AS `user_id`, CAST(25 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15301452 AS INT64) AS `product_id`, CAST(15300159 AS INT64) AS `user_id`, CAST(74.5 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-10 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400001 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400001 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400002 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400002 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400003 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400003 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400004 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.purchases`) = 15 AS 'practice_v2_walmart.purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchases' AND LOWER(column_name) IN ('product_id', 'user_id', 'spend', 'transaction_date', 'transaction_id')) = 5 AS 'practice_v2_walmart.purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15303673 AS INT64) AS `product_id`, CAST(15300123 AS INT64) AS `user_id`, CAST(68.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15309623 AS INT64) AS `product_id`, CAST(15300123 AS INT64) AS `user_id`, CAST(274.1 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15301467 AS INT64) AS `product_id`, CAST(15300115 AS INT64) AS `user_id`, CAST(19.9 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15302513 AS INT64) AS `product_id`, CAST(15300159 AS INT64) AS `user_id`, CAST(25 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-08 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15301452 AS INT64) AS `product_id`, CAST(15300159 AS INT64) AS `user_id`, CAST(74.5 AS NUMERIC) AS `spend`, TIMESTAMP '2022-07-10 12:00:00' AS `transaction_date`, CAST(NULL AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400001 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400001 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400002 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400002 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400003 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400003 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400004 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400101 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`, CAST(NULL AS INT64) AS `user_id`, CAST(NULL AS NUMERIC) AS `spend`, CAST(NULL AS TIMESTAMP) AS `transaction_date`, CAST(15400005 AS INT64) AS `transaction_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.purchases` AS a GROUP BY 1
) AS 'practice_v2_walmart.purchases: seed contents';

-- products | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_walmart.products` AS
SELECT CAST(15400101 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400104 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.products`) = 4 AS 'practice_v2_walmart.products: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'products' AND LOWER(column_name) IN ('product_id')) = 1 AS 'practice_v2_walmart.products: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15400101 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400102 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400103 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15400104 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_walmart.products` AS a GROUP BY 1
) AS 'practice_v2_walmart.products: seed contents';

-- transactions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wayfair.transactions` AS
SELECT CAST(15501341 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1500.6 AS NUMERIC) AS `spend`, DATETIME '2019-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501423 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1000.2 AS NUMERIC) AS `spend`, DATETIME '2020-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501623 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1246.44 AS NUMERIC) AS `spend`, DATETIME '2021-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501322 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(2145.32 AS NUMERIC) AS `spend`, DATETIME '2022-12-31 12:00:00' AS `transaction_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wayfair.transactions`) = 4 AS 'practice_v2_wayfair.transactions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wayfair.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'transactions' AND LOWER(column_name) IN ('transaction_id', 'product_id', 'spend', 'transaction_date')) = 4 AS 'practice_v2_wayfair.transactions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15501341 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1500.6 AS NUMERIC) AS `spend`, DATETIME '2019-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501423 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1000.2 AS NUMERIC) AS `spend`, DATETIME '2020-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501623 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(1246.44 AS NUMERIC) AS `spend`, DATETIME '2021-12-31 12:00:00' AS `transaction_date`
UNION ALL
SELECT CAST(15501322 AS INT64) AS `transaction_id`, CAST(15623424 AS INT64) AS `product_id`, CAST(2145.32 AS NUMERIC) AS `spend`, DATETIME '2022-12-31 12:00:00' AS `transaction_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wayfair.transactions` AS a GROUP BY 1
) AS 'practice_v2_wayfair.transactions: seed contents';

-- ad_clicks | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.ad_clicks` AS
SELECT CAST(15806572 AS INT64) AS `click_id`, CAST(15800153 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15804512 AS INT64) AS `click_id`, CAST(15800321 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(15806502 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15803534 AS INT64) AS `click_id`, CAST(15800265 AS INT64) AS `user_id`, DATETIME '2022-07-24 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15808251 AS INT64) AS `click_id`, CAST(15800884 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `click_date`, CAST(15806502 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15807892 AS INT64) AS `click_id`, CAST(15800765 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.ad_clicks`) = 5 AS 'practice_v2_wix.ad_clicks: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'ad_clicks' AND LOWER(column_name) IN ('click_id', 'user_id', 'click_date', 'ad_id')) = 4 AS 'practice_v2_wix.ad_clicks: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15806572 AS INT64) AS `click_id`, CAST(15800153 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15804512 AS INT64) AS `click_id`, CAST(15800321 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `click_date`, CAST(15806502 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15803534 AS INT64) AS `click_id`, CAST(15800265 AS INT64) AS `user_id`, DATETIME '2022-07-24 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15808251 AS INT64) AS `click_id`, CAST(15800884 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `click_date`, CAST(15806502 AS INT64) AS `ad_id`
UNION ALL
SELECT CAST(15807892 AS INT64) AS `click_id`, CAST(15800765 AS INT64) AS `user_id`, DATETIME '2022-08-12 00:00:00' AS `click_date`, CAST(15803201 AS INT64) AS `ad_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.ad_clicks` AS a GROUP BY 1
) AS 'practice_v2_wix.ad_clicks: seed contents';

-- cart_additions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.cart_additions` AS
SELECT CAST(15809762 AS INT64) AS `addition_id`, CAST(15800153 AS INT64) AS `user_id`, DATETIME '2022-06-18 01:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15802592 AS INT64) AS `addition_id`, CAST(15800321 AS INT64) AS `user_id`, DATETIME '2022-06-18 02:30:00' AS `addition_date`, CAST(15869852 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15805431 AS INT64) AS `addition_id`, CAST(15800112 AS INT64) AS `user_id`, DATETIME '2022-07-24 15:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15802876 AS INT64) AS `addition_id`, CAST(15800765 AS INT64) AS `user_id`, DATETIME '2022-08-12 12:45:00' AS `addition_date`, CAST(15869852 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15806281 AS INT64) AS `addition_id`, CAST(15800884 AS INT64) AS `user_id`, DATETIME '2022-08-12 16:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.cart_additions`) = 5 AS 'practice_v2_wix.cart_additions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cart_additions' AND LOWER(column_name) IN ('addition_id', 'user_id', 'addition_date', 'product_id')) = 4 AS 'practice_v2_wix.cart_additions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15809762 AS INT64) AS `addition_id`, CAST(15800153 AS INT64) AS `user_id`, DATETIME '2022-06-18 01:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15802592 AS INT64) AS `addition_id`, CAST(15800321 AS INT64) AS `user_id`, DATETIME '2022-06-18 02:30:00' AS `addition_date`, CAST(15869852 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15805431 AS INT64) AS `addition_id`, CAST(15800112 AS INT64) AS `user_id`, DATETIME '2022-07-24 15:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15802876 AS INT64) AS `addition_id`, CAST(15800765 AS INT64) AS `user_id`, DATETIME '2022-08-12 12:45:00' AS `addition_date`, CAST(15869852 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(15806281 AS INT64) AS `addition_id`, CAST(15800884 AS INT64) AS `user_id`, DATETIME '2022-08-12 16:00:00' AS `addition_date`, CAST(15850001 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.cart_additions` AS a GROUP BY 1
) AS 'practice_v2_wix.cart_additions: seed contents';

-- template_visits | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.template_visits` AS
SELECT CAST(15906191 AS INT64) AS `visit_id`, CAST(15900143 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `visit_date`, CAST(15940001 AS INT64) AS `template_id`, CAST(46 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15907882 AS INT64) AS `visit_id`, CAST(15900285 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(58 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15905363 AS INT64) AS `visit_id`, CAST(15900372 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `visit_date`, CAST(15940001 AS INT64) AS `template_id`, CAST(35 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15906422 AS INT64) AS `visit_id`, CAST(15900292 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(33 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15904587 AS INT64) AS `visit_id`, CAST(15901861 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(27 AS INT64) AS `visits`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.template_visits`) = 5 AS 'practice_v2_wix.template_visits: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'template_visits' AND LOWER(column_name) IN ('visit_id', 'user_id', 'visit_date', 'template_id', 'visits')) = 5 AS 'practice_v2_wix.template_visits: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15906191 AS INT64) AS `visit_id`, CAST(15900143 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `visit_date`, CAST(15940001 AS INT64) AS `template_id`, CAST(46 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15907882 AS INT64) AS `visit_id`, CAST(15900285 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(58 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15905363 AS INT64) AS `visit_id`, CAST(15900372 AS INT64) AS `user_id`, DATETIME '2022-06-18 00:00:00' AS `visit_date`, CAST(15940001 AS INT64) AS `template_id`, CAST(35 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15906422 AS INT64) AS `visit_id`, CAST(15900292 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(33 AS INT64) AS `visits`
UNION ALL
SELECT CAST(15904587 AS INT64) AS `visit_id`, CAST(15901861 AS INT64) AS `user_id`, DATETIME '2022-07-05 00:00:00' AS `visit_date`, CAST(15979852 AS INT64) AS `template_id`, CAST(27 AS INT64) AS `visits`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.template_visits` AS a GROUP BY 1
) AS 'practice_v2_wix.template_visits: seed contents';

-- templates | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.templates` AS
SELECT CAST(15940001 AS INT64) AS `template_id`, "Ecommerce Magic" AS `template_name`
UNION ALL
SELECT CAST(15979852 AS INT64) AS `template_id`, "Photography Pro" AS `template_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.templates`) = 2 AS 'practice_v2_wix.templates: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'templates' AND LOWER(column_name) IN ('template_id', 'template_name')) = 2 AS 'practice_v2_wix.templates: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(15940001 AS INT64) AS `template_id`, "Ecommerce Magic" AS `template_name`
UNION ALL
SELECT CAST(15979852 AS INT64) AS `template_id`, "Photography Pro" AS `template_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.templates` AS a GROUP BY 1
) AS 'practice_v2_wix.templates: seed contents';

-- purchases | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.purchases` AS
SELECT CAST(16005001 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(10 AS NUMERIC) AS `amount`, DATE '2022-06-08' AS `purchase_date`
UNION ALL
SELECT CAST(16005002 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(12 AS NUMERIC) AS `amount`, DATE '2022-06-10' AS `purchase_date`
UNION ALL
SELECT CAST(16005003 AS INT64) AS `purchase_id`, CAST(16001002 AS INT64) AS `customer_id`, CAST(8.5 AS NUMERIC) AS `amount`, DATE '2022-06-18' AS `purchase_date`
UNION ALL
SELECT CAST(16005004 AS INT64) AS `purchase_id`, CAST(16001003 AS INT64) AS `customer_id`, CAST(30 AS NUMERIC) AS `amount`, DATE '2022-07-26' AS `purchase_date`
UNION ALL
SELECT CAST(16005005 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(20 AS NUMERIC) AS `amount`, DATE '2022-07-05' AS `purchase_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.purchases`) = 5 AS 'practice_v2_wix.purchases: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchases' AND LOWER(column_name) IN ('purchase_id', 'customer_id', 'amount', 'purchase_date')) = 4 AS 'practice_v2_wix.purchases: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16005001 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(10 AS NUMERIC) AS `amount`, DATE '2022-06-08' AS `purchase_date`
UNION ALL
SELECT CAST(16005002 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(12 AS NUMERIC) AS `amount`, DATE '2022-06-10' AS `purchase_date`
UNION ALL
SELECT CAST(16005003 AS INT64) AS `purchase_id`, CAST(16001002 AS INT64) AS `customer_id`, CAST(8.5 AS NUMERIC) AS `amount`, DATE '2022-06-18' AS `purchase_date`
UNION ALL
SELECT CAST(16005004 AS INT64) AS `purchase_id`, CAST(16001003 AS INT64) AS `customer_id`, CAST(30 AS NUMERIC) AS `amount`, DATE '2022-07-26' AS `purchase_date`
UNION ALL
SELECT CAST(16005005 AS INT64) AS `purchase_id`, CAST(16001001 AS INT64) AS `customer_id`, CAST(20 AS NUMERIC) AS `amount`, DATE '2022-07-05' AS `purchase_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.purchases` AS a GROUP BY 1
) AS 'practice_v2_wix.purchases: seed contents';

-- purchase_items | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_wix.purchase_items` AS
SELECT CAST(16100001 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(20 AS INT64) AS `fixed_discount`, CAST(0.05 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100002 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(10 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100003 AS INT64) AS `purchase_id`, CAST(16169852 AS INT64) AS `product_id`, CAST(200 AS NUMERIC) AS `price`, CAST(0 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100004 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(30 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100005 AS INT64) AS `purchase_id`, CAST(16169852 AS INT64) AS `product_id`, CAST(200 AS NUMERIC) AS `price`, CAST(50 AS INT64) AS `fixed_discount`, CAST(0.05 AS NUMERIC) AS `percentage_discount`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.purchase_items`) = 5 AS 'practice_v2_wix.purchase_items: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_wix.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'purchase_items' AND LOWER(column_name) IN ('purchase_id', 'product_id', 'price', 'fixed_discount', 'percentage_discount')) = 5 AS 'practice_v2_wix.purchase_items: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16100001 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(20 AS INT64) AS `fixed_discount`, CAST(0.05 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100002 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(10 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100003 AS INT64) AS `purchase_id`, CAST(16169852 AS INT64) AS `product_id`, CAST(200 AS NUMERIC) AS `price`, CAST(0 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100004 AS INT64) AS `purchase_id`, CAST(16150001 AS INT64) AS `product_id`, CAST(100 AS NUMERIC) AS `price`, CAST(30 AS INT64) AS `fixed_discount`, CAST(0.1 AS NUMERIC) AS `percentage_discount`
UNION ALL
SELECT CAST(16100005 AS INT64) AS `purchase_id`, CAST(16169852 AS INT64) AS `product_id`, CAST(200 AS NUMERIC) AS `price`, CAST(50 AS INT64) AS `fixed_discount`, CAST(0.05 AS NUMERIC) AS `percentage_discount`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_wix.purchase_items` AS a GROUP BY 1
) AS 'practice_v2_wix.purchase_items: seed contents';

-- homes | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_zillow.homes` AS
SELECT CAST(16300001 AS INT64) AS `id`, "CA" AS `state`, "Oakland" AS `city`, "1 Oak St" AS `street_address`, CAST(900000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300002 AS INT64) AS `id`, "CA" AS `state`, "Oakland" AS `city`, "2 Oak St" AS `street_address`, CAST(800000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300003 AS INT64) AS `id`, "TX" AS `state`, "Austin" AS `city`, "3 Elm St" AS `street_address`, CAST(400000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300004 AS INT64) AS `id`, "TX" AS `state`, "Austin" AS `city`, "4 Elm St" AS `street_address`, CAST(300000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300005 AS INT64) AS `id`, "NY" AS `state`, "Albany" AS `city`, "5 Pine St" AS `street_address`, CAST(250000 AS INT64) AS `mkt_price`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_zillow.homes`) = 5 AS 'practice_v2_zillow.homes: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_zillow.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'homes' AND LOWER(column_name) IN ('id', 'state', 'city', 'street_address', 'mkt_price')) = 5 AS 'practice_v2_zillow.homes: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16300001 AS INT64) AS `id`, "CA" AS `state`, "Oakland" AS `city`, "1 Oak St" AS `street_address`, CAST(900000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300002 AS INT64) AS `id`, "CA" AS `state`, "Oakland" AS `city`, "2 Oak St" AS `street_address`, CAST(800000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300003 AS INT64) AS `id`, "TX" AS `state`, "Austin" AS `city`, "3 Elm St" AS `street_address`, CAST(400000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300004 AS INT64) AS `id`, "TX" AS `state`, "Austin" AS `city`, "4 Elm St" AS `street_address`, CAST(300000 AS INT64) AS `mkt_price`
UNION ALL
SELECT CAST(16300005 AS INT64) AS `id`, "NY" AS `state`, "Albany" AS `city`, "5 Pine St" AS `street_address`, CAST(250000 AS INT64) AS `mkt_price`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_zillow.homes` AS a GROUP BY 1
) AS 'practice_v2_zillow.homes: seed contents';

-- orders | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_zomato.orders` AS
SELECT CAST(16400001 AS INT64) AS `order_id`, "Chow Mein" AS `item`
UNION ALL
SELECT CAST(16400002 AS INT64) AS `order_id`, "Pizza" AS `item`
UNION ALL
SELECT CAST(16400003 AS INT64) AS `order_id`, "Pad Thai" AS `item`
UNION ALL
SELECT CAST(16400004 AS INT64) AS `order_id`, "Butter Chicken" AS `item`
UNION ALL
SELECT CAST(16400005 AS INT64) AS `order_id`, "Eggrolls" AS `item`
UNION ALL
SELECT CAST(16400006 AS INT64) AS `order_id`, "Burger" AS `item`
UNION ALL
SELECT CAST(16400007 AS INT64) AS `order_id`, "Tandoori Chicken" AS `item`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_zomato.orders`) = 7 AS 'practice_v2_zomato.orders: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_zomato.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'orders' AND LOWER(column_name) IN ('order_id', 'item')) = 2 AS 'practice_v2_zomato.orders: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16400001 AS INT64) AS `order_id`, "Chow Mein" AS `item`
UNION ALL
SELECT CAST(16400002 AS INT64) AS `order_id`, "Pizza" AS `item`
UNION ALL
SELECT CAST(16400003 AS INT64) AS `order_id`, "Pad Thai" AS `item`
UNION ALL
SELECT CAST(16400004 AS INT64) AS `order_id`, "Butter Chicken" AS `item`
UNION ALL
SELECT CAST(16400005 AS INT64) AS `order_id`, "Eggrolls" AS `item`
UNION ALL
SELECT CAST(16400006 AS INT64) AS `order_id`, "Burger" AS `item`
UNION ALL
SELECT CAST(16400007 AS INT64) AS `order_id`, "Tandoori Chicken" AS `item`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_zomato.orders` AS a GROUP BY 1
) AS 'practice_v2_zomato.orders: seed contents';

-- workspaces | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.workspaces` AS
SELECT CAST(16700101 AS INT64) AS `workspace_id`, "Marketing" AS `workspace_name`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, "Product" AS `workspace_name`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, "Engineering" AS `workspace_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.workspaces`) = 3 AS 'practice_v2_monday_com.workspaces: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'workspaces' AND LOWER(column_name) IN ('workspace_id', 'workspace_name')) = 2 AS 'practice_v2_monday_com.workspaces: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16700101 AS INT64) AS `workspace_id`, "Marketing" AS `workspace_name`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, "Product" AS `workspace_name`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, "Engineering" AS `workspace_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.workspaces` AS a GROUP BY 1
) AS 'practice_v2_monday_com.workspaces: seed contents';

-- users | 2 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.users` AS
SELECT CAST(16702001 AS INT64) AS `user_id`, "Alice" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(16702002 AS INT64) AS `user_id`, "Bob" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(16702003 AS INT64) AS `user_id`, "Charlie" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(17200001 AS INT64) AS `user_id`, "Ada" AS `user_name`, DATE '2025-01-01' AS `sign_up_date`, "London" AS `location`
UNION ALL
SELECT CAST(17200002 AS INT64) AS `user_id`, "Ben" AS `user_name`, DATE '2025-01-02' AS `sign_up_date`, "Paris" AS `location`
UNION ALL
SELECT CAST(17200003 AS INT64) AS `user_id`, "Cia" AS `user_name`, DATE '2025-01-03' AS `sign_up_date`, "Tel Aviv" AS `location`
UNION ALL
SELECT CAST(17200004 AS INT64) AS `user_id`, "Dan" AS `user_name`, DATE '2025-01-04' AS `sign_up_date`, "Berlin" AS `location`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.users`) = 7 AS 'practice_v2_monday_com.users: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'users' AND LOWER(column_name) IN ('user_id', 'user_name', 'sign_up_date', 'location')) = 4 AS 'practice_v2_monday_com.users: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16702001 AS INT64) AS `user_id`, "Alice" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(16702002 AS INT64) AS `user_id`, "Bob" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(16702003 AS INT64) AS `user_id`, "Charlie" AS `user_name`, CAST(NULL AS DATE) AS `sign_up_date`, CAST(NULL AS STRING) AS `location`
UNION ALL
SELECT CAST(17200001 AS INT64) AS `user_id`, "Ada" AS `user_name`, DATE '2025-01-01' AS `sign_up_date`, "London" AS `location`
UNION ALL
SELECT CAST(17200002 AS INT64) AS `user_id`, "Ben" AS `user_name`, DATE '2025-01-02' AS `sign_up_date`, "Paris" AS `location`
UNION ALL
SELECT CAST(17200003 AS INT64) AS `user_id`, "Cia" AS `user_name`, DATE '2025-01-03' AS `sign_up_date`, "Tel Aviv" AS `location`
UNION ALL
SELECT CAST(17200004 AS INT64) AS `user_id`, "Dan" AS `user_name`, DATE '2025-01-04' AS `sign_up_date`, "Berlin" AS `location`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.users` AS a GROUP BY 1
) AS 'practice_v2_monday_com.users: seed contents';

-- workspace_memberships | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.workspace_memberships` AS
SELECT CAST(16700101 AS INT64) AS `workspace_id`, CAST(16702001 AS INT64) AS `user_id`, DATE '2023-01-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700101 AS INT64) AS `workspace_id`, CAST(16702002 AS INT64) AS `user_id`, DATE '2023-03-15' AS `last_action_date`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, CAST(16702001 AS INT64) AS `user_id`, DATE '2022-12-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, CAST(16702003 AS INT64) AS `user_id`, DATE '2023-02-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, CAST(16702003 AS INT64) AS `user_id`, DATE '2022-08-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, CAST(16702002 AS INT64) AS `user_id`, DATE '2023-02-10' AS `last_action_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.workspace_memberships`) = 6 AS 'practice_v2_monday_com.workspace_memberships: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'workspace_memberships' AND LOWER(column_name) IN ('workspace_id', 'user_id', 'last_action_date')) = 3 AS 'practice_v2_monday_com.workspace_memberships: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16700101 AS INT64) AS `workspace_id`, CAST(16702001 AS INT64) AS `user_id`, DATE '2023-01-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700101 AS INT64) AS `workspace_id`, CAST(16702002 AS INT64) AS `user_id`, DATE '2023-03-15' AS `last_action_date`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, CAST(16702001 AS INT64) AS `user_id`, DATE '2022-12-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700102 AS INT64) AS `workspace_id`, CAST(16702003 AS INT64) AS `user_id`, DATE '2023-02-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, CAST(16702003 AS INT64) AS `user_id`, DATE '2022-08-01' AS `last_action_date`
UNION ALL
SELECT CAST(16700103 AS INT64) AS `workspace_id`, CAST(16702002 AS INT64) AS `user_id`, DATE '2023-02-10' AS `last_action_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.workspace_memberships` AS a GROUP BY 1
) AS 'practice_v2_monday_com.workspace_memberships: seed contents';

-- product_views | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.product_views` AS
SELECT CAST(16803051 AS INT64) AS `view_id`, CAST(16800107 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16802362 AS INT64) AS `view_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16806293 AS INT64) AS `view_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-11 00:00:00' AS `view_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16807012 AS INT64) AS `view_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16809281 AS INT64) AS `view_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.product_views`) = 5 AS 'practice_v2_monday_com.product_views: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'product_views' AND LOWER(column_name) IN ('view_id', 'user_id', 'view_date', 'product_id')) = 4 AS 'practice_v2_monday_com.product_views: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16803051 AS INT64) AS `view_id`, CAST(16800107 AS INT64) AS `user_id`, DATETIME '2022-06-08 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16802362 AS INT64) AS `view_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-10 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16806293 AS INT64) AS `view_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-11 00:00:00' AS `view_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16807012 AS INT64) AS `view_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16809281 AS INT64) AS `view_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-26 00:00:00' AS `view_date`, CAST(16810001 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.product_views` AS a GROUP BY 1
) AS 'practice_v2_monday_com.product_views: seed contents';

-- cart_additions | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.cart_additions` AS
SELECT CAST(16809871 AS INT64) AS `cart_id`, CAST(16800107 AS INT64) AS `user_id`, DATETIME '2022-06-11 00:00:00' AS `add_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16802468 AS INT64) AS `cart_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-12 00:00:00' AS `add_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16807567 AS INT64) AS `cart_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-13 00:00:00' AS `add_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16801902 AS INT64) AS `cart_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-30 00:00:00' AS `add_date`, CAST(16810002 AS INT64) AS `product_id`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.cart_additions`) = 4 AS 'practice_v2_monday_com.cart_additions: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'cart_additions' AND LOWER(column_name) IN ('cart_id', 'user_id', 'add_date', 'product_id')) = 4 AS 'practice_v2_monday_com.cart_additions: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16809871 AS INT64) AS `cart_id`, CAST(16800107 AS INT64) AS `user_id`, DATETIME '2022-06-11 00:00:00' AS `add_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16802468 AS INT64) AS `cart_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-12 00:00:00' AS `add_date`, CAST(16810001 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16807567 AS INT64) AS `cart_id`, CAST(16800148 AS INT64) AS `user_id`, DATETIME '2022-06-13 00:00:00' AS `add_date`, CAST(16810002 AS INT64) AS `product_id`
UNION ALL
SELECT CAST(16801902 AS INT64) AS `cart_id`, CAST(16800225 AS INT64) AS `user_id`, DATETIME '2022-07-30 00:00:00' AS `add_date`, CAST(16810002 AS INT64) AS `product_id`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.cart_additions` AS a GROUP BY 1
) AS 'practice_v2_monday_com.cart_additions: seed contents';

-- projects | 3 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.projects` AS
SELECT CAST(16900101 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(100 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900102 AS INT64) AS `project_id`, CAST(16900002 AS INT64) AS `team_id`, CAST(150 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900103 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(200 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900104 AS INT64) AS `project_id`, CAST(16900003 AS INT64) AS `team_id`, CAST(120 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900105 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(180 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002001 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001001 AS INT64) AS `customer_id`, "Website Redevelopment" AS `project_name`, CAST(5000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002002 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001001 AS INT64) AS `customer_id`, "SEO Campaign" AS `project_name`, CAST(3000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002003 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001002 AS INT64) AS `customer_id`, "Brand Consultation" AS `project_name`, CAST(7000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002004 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001003 AS INT64) AS `customer_id`, "Product Launch" AS `project_name`, CAST(10000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002005 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001003 AS INT64) AS `customer_id`, "Market Research" AS `project_name`, CAST(5000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17200001 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Alpha" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-01' AS `creation_date`
UNION ALL
SELECT CAST(17200002 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Beta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-02' AS `creation_date`
UNION ALL
SELECT CAST(17200003 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Gamma" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-03' AS `creation_date`
UNION ALL
SELECT CAST(17200004 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Delta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200002 AS INT64) AS `creator_id`, DATE '2026-09-01' AS `creation_date`
UNION ALL
SELECT CAST(17200005 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Epsilon" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200003 AS INT64) AS `creator_id`, DATE '2026-11-01' AS `creation_date`
UNION ALL
SELECT CAST(17200006 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Zeta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200004 AS INT64) AS `creator_id`, DATE '2025-01-01' AS `creation_date`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.projects`) = 16 AS 'practice_v2_monday_com.projects: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'projects' AND LOWER(column_name) IN ('project_id', 'team_id', 'time_spent_hours', 'customer_id', 'project_name', 'money_spent', 'creator_id', 'creation_date')) = 8 AS 'practice_v2_monday_com.projects: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16900101 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(100 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900102 AS INT64) AS `project_id`, CAST(16900002 AS INT64) AS `team_id`, CAST(150 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900103 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(200 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900104 AS INT64) AS `project_id`, CAST(16900003 AS INT64) AS `team_id`, CAST(120 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(16900105 AS INT64) AS `project_id`, CAST(16900001 AS INT64) AS `team_id`, CAST(180 AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, CAST(NULL AS STRING) AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002001 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001001 AS INT64) AS `customer_id`, "Website Redevelopment" AS `project_name`, CAST(5000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002002 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001001 AS INT64) AS `customer_id`, "SEO Campaign" AS `project_name`, CAST(3000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002003 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001002 AS INT64) AS `customer_id`, "Brand Consultation" AS `project_name`, CAST(7000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002004 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001003 AS INT64) AS `customer_id`, "Product Launch" AS `project_name`, CAST(10000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17002005 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(17001003 AS INT64) AS `customer_id`, "Market Research" AS `project_name`, CAST(5000 AS INT64) AS `money_spent`, CAST(NULL AS INT64) AS `creator_id`, CAST(NULL AS DATE) AS `creation_date`
UNION ALL
SELECT CAST(17200001 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Alpha" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-01' AS `creation_date`
UNION ALL
SELECT CAST(17200002 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Beta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-02' AS `creation_date`
UNION ALL
SELECT CAST(17200003 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Gamma" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200001 AS INT64) AS `creator_id`, DATE '2026-10-03' AS `creation_date`
UNION ALL
SELECT CAST(17200004 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Delta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200002 AS INT64) AS `creator_id`, DATE '2026-09-01' AS `creation_date`
UNION ALL
SELECT CAST(17200005 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Epsilon" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200003 AS INT64) AS `creator_id`, DATE '2026-11-01' AS `creation_date`
UNION ALL
SELECT CAST(17200006 AS INT64) AS `project_id`, CAST(NULL AS INT64) AS `team_id`, CAST(NULL AS NUMERIC) AS `time_spent_hours`, CAST(NULL AS INT64) AS `customer_id`, "Zeta" AS `project_name`, CAST(NULL AS INT64) AS `money_spent`, CAST(17200004 AS INT64) AS `creator_id`, DATE '2025-01-01' AS `creation_date`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.projects` AS a GROUP BY 1
) AS 'practice_v2_monday_com.projects: seed contents';

-- teams | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.teams` AS
SELECT CAST(16900001 AS INT64) AS `team_id`, "TeamAlpha" AS `team_name`
UNION ALL
SELECT CAST(16900002 AS INT64) AS `team_id`, "TeamBeta" AS `team_name`
UNION ALL
SELECT CAST(16900003 AS INT64) AS `team_id`, "TeamGamma" AS `team_name`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.teams`) = 3 AS 'practice_v2_monday_com.teams: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'teams' AND LOWER(column_name) IN ('team_id', 'team_name')) = 2 AS 'practice_v2_monday_com.teams: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(16900001 AS INT64) AS `team_id`, "TeamAlpha" AS `team_name`
UNION ALL
SELECT CAST(16900002 AS INT64) AS `team_id`, "TeamBeta" AS `team_name`
UNION ALL
SELECT CAST(16900003 AS INT64) AS `team_id`, "TeamGamma" AS `team_name`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.teams` AS a GROUP BY 1
) AS 'practice_v2_monday_com.teams: seed contents';

-- project_time_logs | 1 source/independent seed groups
CREATE TABLE IF NOT EXISTS `sql-interview-518218.practice_v2_monday_com.project_time_logs` AS
SELECT CAST(17101001 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(3 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101002 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(5 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101003 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103003 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(4 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101004 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(8 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101005 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(6 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101006 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-16' AS `log_date`, CAST(6 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101007 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-16' AS `log_date`, CAST(7 AS NUMERIC) AS `hours_worked`;
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.project_time_logs`) = 7 AS 'practice_v2_monday_com.project_time_logs: seed row count';
ASSERT (SELECT COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.INFORMATION_SCHEMA.COLUMNS` WHERE table_name = 'project_time_logs' AND LOWER(column_name) IN ('log_id', 'project_id', 'user_id', 'log_date', 'hours_worked')) = 5 AS 'practice_v2_monday_com.project_time_logs: required columns';
ASSERT NOT EXISTS (
 SELECT TO_JSON_STRING(e), COUNT(*) FROM (
SELECT CAST(17101001 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(3 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101002 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(5 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101003 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103003 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(4 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101004 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(8 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101005 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-15' AS `log_date`, CAST(6 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101006 AS INT64) AS `log_id`, CAST(17102005 AS INT64) AS `project_id`, CAST(17103001 AS INT64) AS `user_id`, DATE '2022-06-16' AS `log_date`, CAST(6 AS NUMERIC) AS `hours_worked`
UNION ALL
SELECT CAST(17101007 AS INT64) AS `log_id`, CAST(17102006 AS INT64) AS `project_id`, CAST(17103002 AS INT64) AS `user_id`, DATE '2022-06-16' AS `log_date`, CAST(7 AS NUMERIC) AS `hours_worked`
 ) AS e GROUP BY 1
 EXCEPT DISTINCT
 SELECT TO_JSON_STRING(a), COUNT(*) FROM `sql-interview-518218.practice_v2_monday_com.project_time_logs` AS a GROUP BY 1
) AS 'practice_v2_monday_com.project_time_logs: seed contents';
