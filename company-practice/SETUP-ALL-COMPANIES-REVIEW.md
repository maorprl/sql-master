# סקריפט הקמה משותף רב־רמתי — מועמד לבדיקה

[SQL יחיד](SETUP-ALL-COMPANIES-CANDIDATE.sql) · [מפת מקורות](COMPANY-SCHEMA-MAP.md) · [סביבת Easy הפעילה](easy/README.md)

תאריך 2027-01-01. ההתקנה היא **מועמדת מבודדת** ב־`practice_v2_<company>`, בתוך הפרויקט sql-interview-518218, מיקום US. אין להחליף את הסביבה הפעילה או לשנות את תור התרגול. לא הורצה ב־BigQuery. אין פתרונות במסמך או בסקריפט.

## מה כלול

- 172 רשומות קטלוג: 169 שאלות קוד ממופות לטבלאות, 2 שאלות Medium הושארו בצד בהתאם להחלטת הלומד (Bloomberg/2 ו-Payoneer/5), ו-Uber/7 היא שאלת עיצוב שאינה דורשת התקנה.
- 196 טבלאות ב-55 Datasets של חברות/קבוצות, 1206 רשומות seed, 56 טבלאות Easy קיימות כבסיס. הטבלאות אינן מקבלות מזהה שאלה בשם.
- כל טבלה מקבלת נתוני seed, אך לא בהכרח את כל מקרי הקצה של כל שאלה שעליה היא נשענת. 124 קבוצות ודוגמאות קלט ממקורות ציבוריים, 54 קבוצות נתונים עצמאיות. מפת הסכמות מכילה את מקורות השאלות.
- מפתחות מספריים של דוגמאות מקור הוזזו בטווחים עקביים בתוך קבוצת מקור כדי למנוע התנגשות; בישויות שהשתמרו מה-Easy ובכמה ישויות טבעיות המפתחות נשמרו. שדות שמופיעים רק בחלק ממקורות הנתונים עשויים להיות NULL לאחר איחוד. זו נקודת סיכון לוגית המחייבת ביקורת לפני שימוש. אין מזהה שאלה כתנאי סינון בתרגילים.
- בדיקות התקנה משולבות: ספירת רשומות, נוכחות שמות עמודות והשוואת תוכן רב-קבוצתי מול ה-seed לכל טבלה. אלו בדיקות הנתונים שהוגדרו, לא פלטי 169 השאלות.

## חסמי אישור שאינם מוסתרים

1. ב-12 שאלות Easy נוספו רשומות באחת מטבלאות הקלט: E16, E01, E25, E26, E08, E47, E38, E48, E11, E50, E12, E07. דרוש אימות מחדש של הפלט, במידת הצורך התאמת הנתונים/הפלט לאוכלוסייה המשותפת. גם יתר 39 שאלות Easy דורשות רגרסיה (חלק מהטבלאות קיבלו עמודות נוספות, או עברו התאמה בקנדידט הקודם).
2. מקור דוגמה אינו ערובה לכך שהנתונים המשותפים יוצרים את התוצאה הנכונה. בפרט יש לבדוק קשרי FK בין מקורות נפרדים (Booking.com, Playtika, TikTok, Uber, monday.com, Payoneer), שדות תאריך וסטטוסים, NULL שנוצר מאיחוד שדות חלקיים, ומפתחות טבעיים (Bloomberg, Alibaba, JPMorgan). בדיקת מפתחות דורשת החלטה לגבי גרעין כל טבלה — אין להכריז על מפתח ראשי אוטומטית.
3. חלק מהנוסחים דרך מקור משני; Shopify/3 מתועד כחלופה עם ייחוס חברה שונה. DoorDash/1 תוקן בקנדידט במפתח trip_id עצמאי (המקור החלופי לא הכיל אותו ב-DDL). Credit Karma/1 ו-Walmart/2 כוללים שדות מקור חלקיים; טבלת products של Walmart היא ממד מינימלי. מקור Bloomberg/3 מעיד על גרעין חודשי, נתוני הבדיקה אינם הוכחה לשקילות לחלק 1. כל אלו דורשים בדיקת דרישה לפני כניסה למאגר הפעיל.
4. טרם נכתבו כל 118 החוברות/הפלטים הצפויים ברמות שאינן Easy. יש לאמת כל שאלה מול הנתונים, כולל תאריך ייחוס קבוע במקום חישובים תלויי יום הרצה. לא הושלמה בדיקת BigQuery או אישור התקנה. אין להריץ בסביבת המקור.

## מיפוי לתשתית המועמדת

| מזהה | רמה | סטטוס מקור | טבלאות (בפרויקט sql-interview-518218) |
|---|---|---|---|
| E13 | Easy | E | `practice_v2_accenture.projects` |
| E14 | Easy | E | `practice_v2_accenture.projects` |
| Accenture/3 | Medium | B | `practice_v2_accenture.employee_experience` |
| Accenture/4 | Medium | B | `practice_v2_accenture.product_views`, `practice_v2_accenture.cart_additions` |
| Accenture/5 | Medium | A | `practice_v2_accenture.employee_compensation` |
| Accenture/6 | Medium-Hard | B | `practice_v2_accenture.products` |
| Accenture/7 | Hard | A | `practice_v2_accenture.staffing`, `practice_v2_accenture.engagements` |
| Adobe/1 | Medium | A | `practice_v2_adobe.transactions` |
| Airbnb/1 | Medium | A | `practice_v2_airbnb.bookings`, `practice_v2_airbnb.booking_attribution` |
| Airbnb/2 | Hard | A | `practice_v2_airbnb.rental_availability` |
| Airbnb/3 | Hard | A | `practice_v2_airbnb.property_amenities` |
| E41 | Easy | E | `practice_v2_alibaba.items_per_order` |
| Alibaba/2 | Medium | D | `practice_v2_alibaba.items_per_order` |
| Alibaba/3 | Hard | A | `practice_v2_alibaba.items_per_order` |
| E15 | Easy | E | `practice_v2_amazon.reviews` |
| E16 | Easy | E | `practice_v2_amazon.transactions` |
| Amazon/3 | Medium | D | `practice_v2_amazon.products`, `practice_v2_amazon.product_sales_summary` |
| Amazon/4 | Medium | D | `practice_v2_amazon.transactions` |
| Amazon/5 | Medium | A | `practice_v2_amazon.purchase_activity` |
| Amazon/6 | Medium-Hard | D | `practice_v2_amazon.order_items` |
| Amazon/7 | Hard | D | `practice_v2_amazon.warehouse_inventory` |
| Amazon/8 | Hard | D | `practice_v2_amazon.server_sessions` |
| Amazon/9 | Hard | A | `practice_v2_amazon.order_lines`, `practice_v2_amazon.items` |
| E17 | Easy | E | `practice_v2_apple.trade_in_transactions`, `practice_v2_apple.trade_in_models` |
| Apple/2 | Hard | A | `practice_v2_apple.purchases` |
| Bloomberg/1 | Medium | D | `practice_v2_bloomberg.stock_prices` |
| Bloomberg/2 | Medium | G | הושאר בצד |
| Bloomberg/3 | Hard | A | `practice_v2_bloomberg.stock_prices` |
| E01 | Easy | E | `practice_v2_booking_com.customers` |
| E18 | Easy | E | `practice_v2_booking_com.hotel_reviews` |
| Booking.com/3 | Medium | B | `practice_v2_booking_com.bookings`, `practice_v2_booking_com.hotels` |
| Booking.com/4 | Medium | B | `practice_v2_booking_com.customers`, `practice_v2_booking_com.bookings`, `practice_v2_booking_com.booking_reviews` |
| Booking.com/5 | Medium | B | `practice_v2_booking_com.ad_views`, `practice_v2_booking_com.ad_clicks` |
| Booking.com/6 | Hard | B | `practice_v2_booking_com.customers`, `practice_v2_booking_com.bookings`, `practice_v2_booking_com.hotels`, `practice_v2_booking_com.rooms` |
| E02 | Easy | E | `practice_v2_cvs_health.pharmacy_sales` |
| E19 | Easy | E | `practice_v2_cvs_health.pharmacy_sales` |
| E20 | Easy | E | `practice_v2_cvs_health.pharmacy_sales` |
| CVS Health/4 | Medium | A | `practice_v2_cvs_health.pharmacy_sales` |
| Credit Karma/1 | Medium | A | `practice_v2_credit_karma.loan_submissions` |
| DoorDash/1 | Hard | A | `practice_v2_doordash.orders`, `practice_v2_doordash.deliveries`, `practice_v2_doordash.customers` |
| Etsy/1 | Medium | A | `practice_v2_etsy.transactions` |
| Etsy/2 | Hard | A | `practice_v2_etsy.transactions`, `practice_v2_etsy.users` |
| E22 | Easy | E | `practice_v2_faang.employees` |
| E42 | Easy | E | `practice_v2_faang.employees` |
| FAANG/3 | Medium | D | `practice_v2_faang.employees`, `practice_v2_faang.departments` |
| E23 | Easy | E | `practice_v2_facebook.pages`, `practice_v2_facebook.page_likes` |
| E24 | Easy | E | `practice_v2_facebook.posts` |
| E43 | Easy | E | `practice_v2_facebook.events` |
| Facebook/4 | Medium | D | `practice_v2_facebook.user_events` |
| Facebook/5 | Medium | D | `practice_v2_facebook.advertiser_status`, `practice_v2_facebook.daily_payments` |
| Facebook/6 | Medium | A | `practice_v2_facebook.user_emails` |
| Facebook/7 | Hard | D | `practice_v2_facebook.user_logins` |
| Facebook/8 | Hard | A | `practice_v2_facebook.friendships`, `practice_v2_facebook.page_following` |
| Facebook/9 | Hard | A | `practice_v2_facebook.event_attendance`, `practice_v2_facebook.friendship_status` |
| Facebook/10 | Hard | A | `practice_v2_facebook.users` |
| E03 | Easy | E | `practice_v2_google.ads` |
| E44 | Easy | E | `practice_v2_google.ad_campaigns` |
| Google/3 | Medium | D | `practice_v2_google.measurements` |
| Google/4 | Medium | B | `practice_v2_google.ugc_flags` |
| Google/5 | Medium | B | `practice_v2_google.searches`, `practice_v2_google.search_categories` |
| Google/6 | Medium | B | `practice_v2_google.ad_clicks`, `practice_v2_google.cart_additions` |
| Google/7 | Medium | B | `practice_v2_google.ad_group_daily_stats` |
| Google/8 | Medium | B | `practice_v2_google.app_customers`, `practice_v2_google.app_purchases` |
| Google/9 | Medium | A | `practice_v2_google.search_quality` |
| Google/10 | Medium-Hard | A | `practice_v2_google.staffing`, `practice_v2_google.consulting_engagements` |
| Google/11 | Hard | D | `practice_v2_google.search_frequency` |
| Google/12 | Hard | D | `practice_v2_google.employee_reporting` |
| IBM/1 | Medium | D | `practice_v2_ibm.query_logs`, `practice_v2_ibm.employees` |
| E25 | Easy | E | `practice_v2_intuit.tax_filings` |
| Intuit/2 | Hard | D | `practice_v2_intuit.tax_filings` |
| E26 | Easy | E | `practice_v2_jpmorgan.monthly_cards_issued` |
| JPMorgan/2 | Medium | D | `practice_v2_jpmorgan.monthly_cards_issued` |
| E04 | Easy | E | `practice_v2_linkedin.user_profiles` |
| E27 | Easy | E | `practice_v2_linkedin.candidates` |
| E28 | Easy | E | `practice_v2_linkedin.personal_profiles`, `practice_v2_linkedin.company_pages` |
| E45 | Easy | E | `practice_v2_linkedin.job_listings` |
| LinkedIn/5 | Medium | B | `practice_v2_linkedin.job_applications` |
| LinkedIn/6 | Medium | B | `practice_v2_linkedin.network_users`, `practice_v2_linkedin.connections` |
| LinkedIn/7 | Medium | A | `practice_v2_linkedin.personal_profiles`, `practice_v2_linkedin.company_pages`, `practice_v2_linkedin.employee_companies` |
| Lyft/1 | Medium | B | `practice_v2_lyft.rides`, `practice_v2_lyft.users` |
| McKinsey/1 | Hard | D | `practice_v2_mckinsey.pizza_toppings` |
| E05 | Easy | E | `practice_v2_microsoft.sales` |
| E06 | Easy | E | `practice_v2_microsoft.employees` |
| E29 | Easy | E | `practice_v2_microsoft.messages` |
| Microsoft/4 | Medium | D | `practice_v2_microsoft.cloud_purchases`, `practice_v2_microsoft.cloud_products` |
| Microsoft/5 | Medium | B | `practice_v2_microsoft.software_purchases` |
| Microsoft/6 | Medium | B | `practice_v2_microsoft.ad_clicks`, `practice_v2_microsoft.ad_conversions` |
| Microsoft/7 | Medium | A | `practice_v2_microsoft.forecasted_demand`, `practice_v2_microsoft.datacenters` |
| Microsoft/8 | Medium-Hard | B | `practice_v2_microsoft.user_email_counts` |
| Microsoft/9 | Hard | B | `practice_v2_microsoft.hardware_products`, `practice_v2_microsoft.production_runs`, `practice_v2_microsoft.production_regions` |
| E30 | Easy | E | `practice_v2_nvidia.products`, `practice_v2_nvidia.transactions` |
| E31 | Easy | E | `practice_v2_ny_times.viewership` |
| Netflix/1 | Medium | B | `practice_v2_netflix.oscar_nominees` |
| E46 | Easy | E | `practice_v2_oracle.deals`, `practice_v2_oracle.sales_quotas` |
| Oracle/2 | Medium | A | `practice_v2_oracle.deals`, `practice_v2_oracle.employee_contracts` |
| E32 | Easy | E | `practice_v2_paypal.transactions` |
| PayPal/2 | Medium | A | `practice_v2_paypal.payments` |
| E08 | Easy | E | `practice_v2_payoneer.customers` |
| Payoneer/2 | Medium | B | `practice_v2_payoneer.page_loads` |
| Payoneer/3 | Medium | B | `practice_v2_payoneer.customers`, `practice_v2_payoneer.transactions` |
| Payoneer/4 | Medium | B | `practice_v2_payoneer.customers`, `practice_v2_payoneer.transactions` |
| Payoneer/5 | Medium | G | הושאר בצד |
| Payoneer/6 | Medium | B | `practice_v2_payoneer.customers`, `practice_v2_payoneer.transactions` |
| Pinterest/1 | Hard | A | `practice_v2_pinterest.sessions` |
| E33 | Easy | E | `practice_v2_playtika.game_reviews` |
| Playtika/2 | Medium | B | `practice_v2_playtika.games`, `practice_v2_playtika.game_purchases` |
| Playtika/3 | Medium | B | `practice_v2_playtika.users`, `practice_v2_playtika.game_sessions` |
| Playtika/4 | Medium | B | `practice_v2_playtika.game_purchases`, `practice_v2_playtika.ad_clicks`, `practice_v2_playtika.cart_additions` |
| Playtika/5 | Medium | B | `practice_v2_playtika.games`, `practice_v2_playtika.game_daily_activity` |
| Playtika/6 | Medium | B | `practice_v2_playtika.game_purchases`, `practice_v2_playtika.customers` |
| E34 | Easy | E | `practice_v2_postmates.postmates_orders` |
| E35 | Easy | E | `practice_v2_robinhood.users`, `practice_v2_robinhood.trades` |
| Salesforce/1 | Medium | A | `practice_v2_salesforce.contracts`, `practice_v2_salesforce.customers` |
| E36 | Easy | E | `practice_v2_shopify.customers`, `practice_v2_shopify.purchases` |
| Shopify/2 | Medium | A | `practice_v2_shopify.orders` |
| Shopify/3 | Medium | A | `practice_v2_shopify.web_events` |
| Shopify/4 | Medium | A | `practice_v2_shopify.sales` |
| Snapchat/1 | Medium | D | `practice_v2_snapchat.activities`, `practice_v2_snapchat.age_breakdown` |
| E47 | Easy | E | `practice_v2_snowflake.marketing_touches` |
| Snowflake/2 | Hard | D | `practice_v2_snowflake.marketing_touches`, `practice_v2_snowflake.contacts` |
| Spotify/1 | Medium | D | `practice_v2_spotify.streaming_history`, `practice_v2_spotify.streaming_events` |
| Stripe/1 | Medium | D | `practice_v2_stripe.transactions` |
| Swiggy/1 | Medium-Hard | A | `practice_v2_swiggy.supplier_inventory` |
| E09 | Easy | E | `practice_v2_taboola.clients` |
| E37 | Easy | E | `practice_v2_taboola.content_clicks` |
| Taboola/3 | Medium | B | `practice_v2_taboola.publisher_daily_clicks` |
| Taboola/4 | Medium | B | `practice_v2_taboola.campaign_daily_stats` |
| E10 | Easy | E | `practice_v2_tesla.parts_assembly` |
| E38 | Easy | E | `practice_v2_tiktok.users`, `practice_v2_tiktok.videos` |
| E48 | Easy | E | `practice_v2_tiktok.emails`, `practice_v2_tiktok.texts` |
| TikTok/3 | Medium | B | `practice_v2_tiktok.users`, `practice_v2_tiktok.videos` |
| TikTok/4 | Medium | B | `practice_v2_tiktok.users`, `practice_v2_tiktok.videos` |
| TikTok/5 | Medium | B | `practice_v2_tiktok.videos`, `practice_v2_tiktok.video_views`, `practice_v2_tiktok.video_likes` |
| TikTok/6 | Medium | B | `practice_v2_tiktok.user_video_daily_metrics` |
| TikTok/7 | Medium-Hard | D | `practice_v2_tiktok.emails`, `practice_v2_tiktok.texts` |
| E49 | Easy | E | `practice_v2_twitter.tweets` |
| Twitter/2 | Medium | D | `practice_v2_twitter.daily_tweet_counts` |
| Twitter/3 | Medium | A | `practice_v2_twitter.user_sessions` |
| E11 | Easy | E | `practice_v2_uber.users` |
| Uber/2 | Medium | D | `practice_v2_uber.transactions` |
| Uber/3 | Medium | B | `practice_v2_uber.rides`, `practice_v2_uber.vehicles` |
| Uber/4 | Medium | B | `practice_v2_uber.ad_clicks`, `practice_v2_uber.ride_bookings` |
| Uber/5 | Medium | B | `practice_v2_uber.rides`, `practice_v2_uber.ride_ratings` |
| Uber/6 | Medium-Hard | B | `practice_v2_uber.users`, `practice_v2_uber.rides` |
| Uber/7 | Hard | X | שאלת עיצוב |
| E50 | Easy | E | `practice_v2_unitedhealth.callers` |
| UnitedHealth/2 | Medium | D | `practice_v2_unitedhealth.callers` |
| UnitedHealth/3 | Hard | D | `practice_v2_unitedhealth.callers` |
| UnitedHealth/4 | Hard | D | `practice_v2_unitedhealth.callers` |
| Verizon/1 | Medium | D | `practice_v2_verizon.phone_calls`, `practice_v2_verizon.phone_info` |
| E39 | Easy | E | `practice_v2_visa.transactions` |
| Visa/2 | Hard | A | `practice_v2_visa.merchant_transactions` |
| Walmart/1 | Medium | D | `practice_v2_walmart.purchases` |
| Walmart/2 | Medium | A | `practice_v2_walmart.purchases`, `practice_v2_walmart.products` |
| Wayfair/1 | Medium | D | `practice_v2_wayfair.transactions` |
| E12 | Easy | E | `practice_v2_wix.customers` |
| E40 | Easy | E | `practice_v2_wix.reviews` |
| Wix/3 | Medium | B | `practice_v2_wix.ad_clicks`, `practice_v2_wix.cart_additions` |
| Wix/4 | Medium | B | `practice_v2_wix.template_visits`, `practice_v2_wix.templates` |
| Wix/5 | Medium | B | `practice_v2_wix.customers`, `practice_v2_wix.purchases` |
| Wix/6 | Medium | B | `practice_v2_wix.purchase_items` |
| E51 | Easy | E | `practice_v2_yelp.reviews` |
| Zillow/1 | Medium | B | `practice_v2_zillow.homes` |
| Zomato/1 | Medium | D | `practice_v2_zomato.orders` |
| E21 | Easy | E | `practice_v2_ebay.transactions` |
| E07 | Easy | E | `practice_v2_monday_com.customers` |
| monday.com/2 | Medium | B | `practice_v2_monday_com.workspaces`, `practice_v2_monday_com.users`, `practice_v2_monday_com.workspace_memberships` |
| monday.com/3 | Medium | B | `practice_v2_monday_com.product_views`, `practice_v2_monday_com.cart_additions` |
| monday.com/4 | Medium | B | `practice_v2_monday_com.projects`, `practice_v2_monday_com.teams` |
| monday.com/5 | Medium | B | `practice_v2_monday_com.customers`, `practice_v2_monday_com.projects` |
| monday.com/6 | Medium | B | `practice_v2_monday_com.project_time_logs` |
| monday.com/7 | Hard | B | `practice_v2_monday_com.users`, `practice_v2_monday_com.projects` |

## מפרט פיזי ראשוני

| Dataset.table | עמודות וטיפוסים מועמדים | רשומות | בסיס Easy |
|---|---|---:|---:|
| `practice_v2_booking_com.customers` | customer_id:INT64, user_name:STRING, user_email:STRING, user_agent:STRING, first_name:STRING, last_name:STRING | 11 | 5 |
| `practice_v2_cvs_health.pharmacy_sales` | product_id:INT64, units_sold:INT64, total_sales:NUMERIC, cogs:NUMERIC, manufacturer:STRING, drug:STRING | 8 | 8 |
| `practice_v2_google.ads` | ad_id:INT64, name:STRING, status:STRING, impressions:INT64, last_updated:TIMESTAMP | 6 | 6 |
| `practice_v2_linkedin.user_profiles` | user_id:INT64, first_name:STRING, last_name:STRING, skills:STRING | 5 | 5 |
| `practice_v2_microsoft.sales` | sales_id:INT64, customer_id:STRING, product_id:STRING, product_type:STRING, sales_year:INT64, sales_region:STRING, units_sold:INT64 | 5 | 5 |
| `practice_v2_microsoft.employees` | emp_id:INT64, first_name:STRING, last_name:STRING, email:STRING, job_description:STRING | 4 | 4 |
| `practice_v2_monday_com.customers` | customer_id:INT64, first_name:STRING, last_name:STRING, email:STRING, company_name:STRING, customer_name:STRING | 7 | 4 |
| `practice_v2_payoneer.customers` | customer_ID:INT64, First_name:STRING, Last_name:STRING, Email:STRING, Country:STRING, customer_name:STRING, registration_date:DATE | 15 | 5 |
| `practice_v2_taboola.clients` | client_id:INT64, name:STRING, city:STRING | 5 | 5 |
| `practice_v2_tesla.parts_assembly` | part:STRING, finish_date:TIMESTAMP, assembly_step:INT64 | 4 | 4 |
| `practice_v2_uber.users` | user_id:INT64, full_name:STRING, registration_date:DATE, email:STRING | 6 | 4 |
| `practice_v2_wix.customers` | customer_id:INT64, first_name:STRING, last_name:STRING, email:STRING, full_name:STRING, date_registered:STRING | 10 | 5 |
| `practice_v2_accenture.projects` | project_id:INT64, year:INT64, project_name:STRING, cost:NUMERIC, start_date:DATE, end_date:DATE | 6 | 6 |
| `practice_v2_amazon.reviews` | review_id:INT64, user_id:INT64, submit_date:TIMESTAMP, product_id:INT64, stars:INT64 | 5 | 5 |
| `practice_v2_amazon.transactions` | transaction_id:INT64, customer_id:INT64, purchase_amount:NUMERIC, transaction_date:TIMESTAMP | 11 | 6 |
| `practice_v2_apple.trade_in_transactions` | transaction_id:INT64, model_id:INT64, store_id:INT64, transaction_date:DATE | 5 | 5 |
| `practice_v2_apple.trade_in_models` | model_id:INT64, model_name:STRING, payout_amount:INT64 | 4 | 4 |
| `practice_v2_booking_com.hotel_reviews` | hotel_id:INT64, user_id:INT64, submit_date:DATE, stars:INT64 | 5 | 5 |
| `practice_v2_ebay.transactions` | transaction_id:INT64, product_id:INT64, user_id:INT64, spend:NUMERIC | 8 | 8 |
| `practice_v2_faang.employees` | employee_id:INT64, name:STRING, salary:INT64, department_id:INT64, manager_id:INT64 | 8 | 8 |
| `practice_v2_facebook.pages` | page_id:INT64, page_name:STRING | 4 | 4 |
| `practice_v2_facebook.page_likes` | user_id:INT64, page_id:INT64, liked_date:DATE | 4 | 4 |
| `practice_v2_facebook.posts` | user_id:INT64, post_id:INT64, post_content:STRING, post_date:TIMESTAMP | 7 | 7 |
| `practice_v2_intuit.tax_filings` | filing_id:INT64, user_id:STRING, filing_date:TIMESTAMP, product:STRING | 14 | 5 |
| `practice_v2_jpmorgan.monthly_cards_issued` | card_name:STRING, issued_amount:INT64, issue_month:INT64, issue_year:INT64 | 11 | 6 |
| `practice_v2_linkedin.candidates` | candidate_id:INT64, skill:STRING | 10 | 10 |
| `practice_v2_linkedin.personal_profiles` | profile_id:INT64, name:STRING, followers:INT64, employer_id:INT64 | 5 | 5 |
| `practice_v2_linkedin.company_pages` | company_id:INT64, name:STRING, followers:INT64, personal_profile_id:INT64 | 3 | 3 |
| `practice_v2_microsoft.messages` | message_id:INT64, sender_id:INT64, receiver_id:INT64, content:STRING, sent_date:TIMESTAMP | 8 | 8 |
| `practice_v2_nvidia.products` | product_id:INT64, product_name:STRING, product_line:STRING | 4 | 4 |
| `practice_v2_nvidia.transactions` | transaction_id:INT64, product_id:INT64, amount:INT64 | 4 | 4 |
| `practice_v2_ny_times.viewership` | user_id:INT64, device_type:STRING, view_time:TIMESTAMP | 5 | 5 |
| `practice_v2_paypal.transactions` | transaction_id:INT64, account_id:INT64, amount:NUMERIC, transaction_type:STRING | 6 | 6 |
| `practice_v2_playtika.game_reviews` | review_id:INT64, user_id:INT64, game_id:INT64, review_date:DATE, rating:INT64 | 5 | 5 |
| `practice_v2_postmates.postmates_orders` | id:INT64, customer_id:INT64, courier_id:INT64, seller_id:INT64, order_timestamp_utc:TIMESTAMP, amount:NUMERIC, city_id:INT64 | 4 | 4 |
| `practice_v2_robinhood.users` | user_id:INT64, city:STRING, email:STRING, signup_date:TIMESTAMP | 5 | 5 |
| `practice_v2_robinhood.trades` | order_id:INT64, user_id:INT64, quantity:INT64, status:STRING, date:TIMESTAMP, price:NUMERIC | 7 | 7 |
| `practice_v2_shopify.customers` | customer_id:INT64, customer_name:STRING, signup_date:DATE, country:STRING | 6 | 6 |
| `practice_v2_shopify.purchases` | purchase_id:INT64, customer_id:INT64, purchase_date:DATE, amount:NUMERIC | 4 | 4 |
| `practice_v2_taboola.content_clicks` | id:INT64, content_id:INT64, click_date:TIMESTAMP, clicks:INT64 | 6 | 6 |
| `practice_v2_tiktok.users` | user_id:INT64, user_name:STRING, signup_date:DATE, country:STRING | 13 | 4 |
| `practice_v2_tiktok.videos` | video_id:INT64, user_id:INT64, upload_date:DATE, video_length_seconds:INT64, video_likes:INT64 | 26 | 5 |
| `practice_v2_visa.transactions` | merchant_id:INT64, transaction_amount:INT64, payment_method:STRING | 6 | 6 |
| `practice_v2_wix.reviews` | review_id:INT64, user_id:INT64, review_date:DATE, product_id:INT64, rating:INT64 | 6 | 6 |
| `practice_v2_alibaba.items_per_order` | item_count:INT64, order_occurrences:INT64 | 5 | 5 |
| `practice_v2_facebook.events` | app_id:INT64, event_type:STRING, timestamp:TIMESTAMP | 9 | 9 |
| `practice_v2_google.ad_campaigns` | campaign_id:INT64, advertiser_id:INT64, ad_spend:NUMERIC, ad_revenue:NUMERIC | 5 | 5 |
| `practice_v2_linkedin.job_listings` | job_id:INT64, company_id:INT64, title:STRING, description:STRING | 9 | 9 |
| `practice_v2_oracle.deals` | employee_id:INT64, deal_size:INT64 | 6 | 6 |
| `practice_v2_oracle.sales_quotas` | employee_id:INT64, quota:INT64 | 4 | 4 |
| `practice_v2_snowflake.marketing_touches` | event_id:INT64, contact_id:INT64, event_type:STRING, event_date:DATE | 15 | 6 |
| `practice_v2_tiktok.emails` | email_id:INT64, user_id:INT64, signup_date:TIMESTAMP | 8 | 5 |
| `practice_v2_tiktok.texts` | text_id:INT64, email_id:INT64, signup_action:STRING, action_date:TIMESTAMP | 10 | 7 |
| `practice_v2_twitter.tweets` | tweet_id:INT64, user_id:INT64, msg:STRING, tweet_date:TIMESTAMP | 8 | 8 |
| `practice_v2_unitedhealth.callers` | policy_holder_id:INT64, case_id:STRING, call_category:STRING, call_date:TIMESTAMP, call_duration_secs:INT64 | 29 | 9 |
| `practice_v2_yelp.reviews` | business_id:INT64, review_id:INT64, review_stars:INT64, review_date:TIMESTAMP | 5 | 5 |
| `practice_v2_accenture.employee_experience` | employee_id:INT64, domain:STRING, years_of_experience:INT64 | 7 | 0 |
| `practice_v2_accenture.product_views` | view_id:INT64, user_id:INT64, view_date:DATETIME, product_id:INT64 | 5 | 0 |
| `practice_v2_accenture.cart_additions` | cart_id:INT64, user_id:INT64, add_to_cart_date:DATETIME, product_id:INT64 | 3 | 0 |
| `practice_v2_accenture.employee_compensation` | employee_id:INT64, title:STRING, salary:NUMERIC | 6 | 0 |
| `practice_v2_accenture.products` | product_id:INT64, category:STRING, name:STRING | 7 | 0 |
| `practice_v2_accenture.staffing` | employee_id:INT64, engagement_id:INT64 | 6 | 0 |
| `practice_v2_accenture.engagements` | engagement_id:INT64, project_name:STRING, client_name:STRING | 4 | 0 |
| `practice_v2_adobe.transactions` | customer_id:INT64, product:STRING, revenue:NUMERIC | 7 | 0 |
| `practice_v2_airbnb.bookings` | booking_id:INT64, user_id:INT64, booking_date:DATE | 6 | 0 |
| `practice_v2_airbnb.booking_attribution` | booking_id:INT64, channel:STRING | 6 | 0 |
| `practice_v2_airbnb.rental_availability` | listing_id:INT64, available_from:STRING, available_to:STRING | 4 | 0 |
| `practice_v2_airbnb.property_amenities` | rental_id:INT64, amenity:STRING | 8 | 0 |
| `practice_v2_amazon.products` | product_id:INT64, product_name:STRING, category_name:STRING | 4 | 0 |
| `practice_v2_amazon.product_sales_summary` | product_id:INT64, sales_quantity:INT64, rating:NUMERIC | 4 | 0 |
| `practice_v2_amazon.purchase_activity` | order_date:DATE, product_type:STRING, quantity:INT64 | 5 | 0 |
| `practice_v2_amazon.order_items` | category:STRING, product:STRING, user_id:INT64, spend:NUMERIC, transaction_date:TIMESTAMP | 6 | 0 |
| `practice_v2_amazon.warehouse_inventory` | item_id:INT64, item_type:STRING, item_category:STRING, square_footage:NUMERIC | 5 | 0 |
| `practice_v2_amazon.server_sessions` | server_id:INT64, status_time:TIMESTAMP, session_status:STRING | 4 | 0 |
| `practice_v2_amazon.order_lines` | order_id:INT64, customer_id:INT64, order_datetime:STRING, item_id:INT64, order_quantity:INT64 | 4 | 0 |
| `practice_v2_amazon.items` | item_id:INT64, item_category:STRING | 4 | 0 |
| `practice_v2_apple.purchases` | transaction_id:INT64, customer_id:INT64, product_name:STRING, transaction_timestamp:DATETIME | 6 | 0 |
| `practice_v2_bloomberg.stock_prices` | date:DATETIME, ticker:STRING, open:NUMERIC, high:NUMERIC, low:NUMERIC, close:NUMERIC | 18 | 0 |
| `practice_v2_booking_com.bookings` | booking_id:INT64, customer_id:INT64, booking_date:DATETIME, hotel_id:INT64, room_id:INT64, check_in_date:DATE, check_out_date:DATE | 11 | 0 |
| `practice_v2_booking_com.hotels` | hotel_id:INT64, rank:INT64, hotel_name:STRING, location:STRING | 6 | 0 |
| `practice_v2_booking_com.booking_reviews` | review_id:INT64, booking_id:INT64, star_rating:NUMERIC | 3 | 0 |
| `practice_v2_booking_com.ad_views` | view_id:INT64, user_id:INT64, view_date:DATETIME, ad_id:INT64 | 5 | 0 |
| `practice_v2_booking_com.ad_clicks` | click_id:INT64, user_id:INT64, click_date:DATETIME, ad_id:INT64 | 5 | 0 |
| `practice_v2_booking_com.rooms` | room_id:INT64, hotel_id:INT64, room_type:STRING, price_per_night:NUMERIC | 3 | 0 |
| `practice_v2_credit_karma.loan_submissions` | user_id:INT64, type:STRING, status:STRING | 5 | 0 |
| `practice_v2_doordash.orders` | order_id:INT64, customer_id:INT64, status:STRING, order_ts:DATETIME, trip_id:INT64 | 5 | 0 |
| `practice_v2_doordash.deliveries` | trip_id:INT64, dasher_id:INT64, est_deliv_ts:DATETIME, act_deliv_ts:DATETIME | 5 | 0 |
| `practice_v2_doordash.customers` | customer_id:INT64, signup_ts:DATE | 4 | 0 |
| `practice_v2_etsy.transactions` | transaction_id:INT64, user_id:INT64, spend:NUMERIC, transaction_date:DATE | 9 | 0 |
| `practice_v2_etsy.users` | user_id:INT64, signup_date:DATE | 4 | 0 |
| `practice_v2_faang.departments` | department_id:INT64, department_name:STRING | 3 | 0 |
| `practice_v2_facebook.user_events` | user_id:INT64, event_id:INT64, event_type:STRING, event_date:DATETIME | 5 | 0 |
| `practice_v2_facebook.advertiser_status` | user_id:STRING, status:STRING | 3 | 0 |
| `practice_v2_facebook.daily_payments` | user_id:STRING, paid:NUMERIC | 3 | 0 |
| `practice_v2_facebook.user_emails` | user_id:INT64, email_type:STRING, email:STRING | 5 | 0 |
| `practice_v2_facebook.user_logins` | user_id:INT64, login_date:DATETIME | 5 | 0 |
| `practice_v2_facebook.friendships` | id:INT64, user_id:INT64, friend_id:INT64 | 4 | 0 |
| `practice_v2_facebook.page_following` | id:INT64, user_id:INT64, page_id:INT64 | 6 | 0 |
| `practice_v2_facebook.event_attendance` | user_id:INT64, event_id:INT64, event_type:STRING, attendance_status:STRING, event_date:DATE | 6 | 0 |
| `practice_v2_facebook.friendship_status` | user_a_id:INT64, user_b_id:INT64, status:STRING | 4 | 0 |
| `practice_v2_facebook.users` | user_id:INT64, signup_date:DATE, last_login:DATE | 6 | 0 |
| `practice_v2_google.measurements` | measurement_id:INT64, measurement_value:NUMERIC, measurement_time:DATETIME | 5 | 0 |
| `practice_v2_google.ugc_flags` | content_id:INT64, place_id:INT64, content_tag:STRING | 5 | 0 |
| `practice_v2_google.searches` | search_id:INT64, user_id:INT64, search_date:DATETIME, category_id:INT64, query:STRING | 5 | 0 |
| `practice_v2_google.search_categories` | category_id:INT64, category_name:STRING | 4 | 0 |
| `practice_v2_google.ad_clicks` | ad_id:INT64, user_id:INT64, click_date:DATE | 5 | 0 |
| `practice_v2_google.cart_additions` | ad_id:INT64, user_id:INT64, cart_date:DATE | 3 | 0 |
| `practice_v2_google.ad_group_daily_stats` | click_id:INT64, date:DATE, campaign_id:INT64, ad_group_id:INT64, clicks:INT64, cost:NUMERIC | 5 | 0 |
| `practice_v2_google.app_customers` | customer_id:INT64, first_name:STRING, last_name:STRING, app:STRING | 5 | 0 |
| `practice_v2_google.app_purchases` | purchase_id:INT64, customer_id:INT64, price:NUMERIC, date:DATE | 4 | 0 |
| `practice_v2_google.search_quality` | country:STRING, num_search:INT64, invalid_result_pct:NUMERIC | 5 | 0 |
| `practice_v2_google.staffing` | employee_id:INT64, job_id:INT64, is_consultant:BOOL | 5 | 0 |
| `practice_v2_google.consulting_engagements` | job_id:INT64, start_date:DATE, end_date:DATE | 5 | 0 |
| `practice_v2_google.search_frequency` | searches:INT64, num_users:INT64 | 4 | 0 |
| `practice_v2_google.employee_reporting` | emp_id:INT64, manager_id:INT64, manager_name:STRING | 4 | 0 |
| `practice_v2_ibm.query_logs` | employee_id:INT64, query_id:INT64, query_starttime:DATETIME, execution_time:INT64 | 5 | 0 |
| `practice_v2_ibm.employees` | employee_id:INT64, full_name:STRING, gender:STRING | 3 | 0 |
| `practice_v2_linkedin.job_applications` | application_id:INT64, user_id:INT64, job_id:INT64, apply_date:DATE | 5 | 0 |
| `practice_v2_linkedin.network_users` | user_id:INT64, name:STRING | 4 | 0 |
| `practice_v2_linkedin.connections` | connection_id:INT64, user_id:INT64, connected_user_id:INT64 | 9 | 0 |
| `practice_v2_linkedin.employee_companies` | company_id:INT64, followers:INT64 | 5 | 0 |
| `practice_v2_lyft.rides` | id:INT64, user_id:INT64, distance:NUMERIC | 14 | 0 |
| `practice_v2_lyft.users` | id:INT64, name:STRING | 11 | 0 |
| `practice_v2_mckinsey.pizza_toppings` | topping_name:STRING, ingredient_cost:NUMERIC | 5 | 0 |
| `practice_v2_microsoft.cloud_purchases` | customer_id:INT64, product_id:INT64, amount:INT64 | 5 | 0 |
| `practice_v2_microsoft.cloud_products` | product_id:INT64, product_category:STRING, product_name:STRING | 6 | 0 |
| `practice_v2_microsoft.software_purchases` | purchase_id:INT64, user_id:INT64, purchase_date:DATETIME, product_name:STRING, product_price:NUMERIC | 11 | 0 |
| `practice_v2_microsoft.ad_clicks` | click_id:INT64, user_id:INT64, click_date:DATETIME, product_id:INT64, product_category:STRING | 5 | 0 |
| `practice_v2_microsoft.ad_conversions` | conversion_id:INT64, user_id:INT64, conversion_date:DATETIME, product_id:INT64 | 4 | 0 |
| `practice_v2_microsoft.forecasted_demand` | datacenter_id:INT64, monthly_demand:INT64 | 5 | 0 |
| `practice_v2_microsoft.datacenters` | datacenter_id:INT64, name:STRING, monthly_capacity:INT64 | 4 | 0 |
| `practice_v2_microsoft.user_email_counts` | user_id:INT64, email_count:INT64 | 5 | 0 |
| `practice_v2_microsoft.hardware_products` | hardware_id:INT64, type:STRING, unit_cost:NUMERIC | 5 | 0 |
| `practice_v2_microsoft.production_runs` | production_id:INT64, hardware_id:INT64, production_date:DATETIME, quantity:INT64 | 5 | 0 |
| `practice_v2_microsoft.production_regions` | region_id:INT64, production_id:INT64, region_name:STRING | 5 | 0 |
| `practice_v2_netflix.oscar_nominees` | nominee:STRING, winner:BOOL | 7 | 0 |
| `practice_v2_oracle.employee_contracts` | employee_id:INT64, base:INT64, commission:NUMERIC, quota:NUMERIC, accelerator:NUMERIC | 3 | 0 |
| `practice_v2_paypal.payments` | payer_id:INT64, recipient_id:INT64, amount:NUMERIC | 6 | 0 |
| `practice_v2_payoneer.page_loads` | date:DATE, customer_id:INT64, load_time_seconds:NUMERIC | 5 | 0 |
| `practice_v2_payoneer.transactions` | transaction_id:INT64, customer_id:INT64, transaction_date:DATETIME, amount:NUMERIC, product_type:STRING, status:STRING, team_id:INT64 | 15 | 0 |
| `practice_v2_pinterest.sessions` | session_id:INT64, start_time:DATETIME, end_time:DATETIME | 5 | 0 |
| `practice_v2_playtika.games` | game_id:INT64, game_name:STRING | 8 | 0 |
| `practice_v2_playtika.game_purchases` | transaction_id:INT64, user_id:INT64, game_id:INT64, transaction_date:DATETIME, amount:NUMERIC | 16 | 0 |
| `practice_v2_playtika.users` | user_id:INT64, signup_date:DATE, location:STRING | 3 | 0 |
| `practice_v2_playtika.game_sessions` | session_id:INT64, user_id:INT64, game_id:INT64, session_date:DATETIME, session_duration:INT64 | 4 | 0 |
| `practice_v2_playtika.ad_clicks` | ad_id:INT64, user_id:INT64, clicked_timestamp:DATETIME, game_id:INT64 | 5 | 0 |
| `practice_v2_playtika.cart_additions` | action_id:INT64, user_id:INT64, added_timestamp:DATETIME, game_id:INT64 | 4 | 0 |
| `practice_v2_playtika.game_daily_activity` | date:DATE, game_id:INT64, active_users:INT64 | 6 | 0 |
| `practice_v2_playtika.customers` | customer_id:INT64, first_name:STRING, last_name:STRING, signup_date:DATE, country:STRING | 4 | 0 |
| `practice_v2_salesforce.contracts` | customer_id:INT64, num_seats:INT64, yearly_seat_cost:NUMERIC | 4 | 0 |
| `practice_v2_salesforce.customers` | customer_id:INT64, name:STRING, employee_count:INT64 | 4 | 0 |
| `practice_v2_shopify.orders` | order_id:INT64, customer_id:INT64, order_date:DATE | 6 | 0 |
| `practice_v2_shopify.web_events` | event_id:INT64, user_id:INT64, event_name:STRING, event_time:DATETIME | 8 | 0 |
| `practice_v2_shopify.sales` | sale_id:INT64, category:STRING, sale_date:DATE, sale_amount:NUMERIC | 6 | 0 |
| `practice_v2_snapchat.activities` | activity_id:INT64, user_id:INT64, activity_type:STRING, time_spent:FLOAT64, activity_date:DATETIME | 5 | 0 |
| `practice_v2_snapchat.age_breakdown` | user_id:INT64, age_bucket:STRING | 3 | 0 |
| `practice_v2_snowflake.contacts` | contact_id:INT64, email:STRING | 4 | 0 |
| `practice_v2_spotify.streaming_history` | history_id:INT64, user_id:INT64, song_id:INT64, song_plays:INT64 | 2 | 0 |
| `practice_v2_spotify.streaming_events` | user_id:INT64, song_id:INT64, listen_time:DATETIME | 4 | 0 |
| `practice_v2_stripe.transactions` | transaction_id:INT64, merchant_id:INT64, credit_card_id:INT64, amount:INT64, transaction_timestamp:DATETIME | 5 | 0 |
| `practice_v2_swiggy.supplier_inventory` | supplier_id:INT64, product_id:INT64, stock_quantity:INT64, record_date:DATE | 6 | 0 |
| `practice_v2_taboola.publisher_daily_clicks` | date:DATE, publisher_id:INT64, clicks:INT64 | 6 | 0 |
| `practice_v2_taboola.campaign_daily_stats` | campaign_id:INT64, date:DATE, impressions:INT64, clicks:INT64 | 5 | 0 |
| `practice_v2_tiktok.video_views` | user_id:INT64, video_id:INT64, watched_duration_secs:INT64 | 5 | 0 |
| `practice_v2_tiktok.video_likes` | user_id:INT64, video_id:INT64, liked:BOOL | 5 | 0 |
| `practice_v2_tiktok.user_video_daily_metrics` | user_id:INT64, video_id:STRING, date:DATE, likes:INT64 | 8 | 0 |
| `practice_v2_twitter.daily_tweet_counts` | user_id:INT64, tweet_date:TIMESTAMP, tweet_count:INT64 | 5 | 0 |
| `practice_v2_twitter.user_sessions` | session_id:INT64, user_id:INT64, session_type:STRING, duration:INT64, start_date:DATE | 5 | 0 |
| `practice_v2_uber.transactions` | user_id:INT64, spend:NUMERIC, transaction_date:DATETIME | 5 | 0 |
| `practice_v2_uber.rides` | ride_id:INT64, user_id:INT64, vehicle_type_id:INT64, start_time:DATETIME, end_time:DATETIME, cancelled:BOOL, driver_id:INT64, city:STRING, fare_amount:NUMERIC, ride_date:DATE | 14 | 0 |
| `practice_v2_uber.vehicles` | vehicle_type_id:INT64, vehicle_type:STRING | 5 | 0 |
| `practice_v2_uber.ad_clicks` | click_id:INT64, user_id:INT64, ad_id:INT64, click_date:DATETIME | 5 | 0 |
| `practice_v2_uber.ride_bookings` | booking_id:INT64, user_id:INT64, booking_date:DATETIME | 4 | 0 |
| `practice_v2_uber.ride_ratings` | ride_id:INT64, rating:NUMERIC | 5 | 0 |
| `practice_v2_verizon.phone_calls` | caller_id:INT64, receiver_id:INT64, call_time:TIMESTAMP | 4 | 0 |
| `practice_v2_verizon.phone_info` | caller_id:INT64, country_id:STRING, network:STRING, phone_number:STRING | 6 | 0 |
| `practice_v2_visa.merchant_transactions` | transaction_id:INT64, type:STRING, amount:NUMERIC, transaction_date:DATETIME | 5 | 0 |
| `practice_v2_walmart.purchases` | product_id:INT64, user_id:INT64, spend:NUMERIC, transaction_date:TIMESTAMP, transaction_id:INT64 | 15 | 0 |
| `practice_v2_walmart.products` | product_id:INT64 | 4 | 0 |
| `practice_v2_wayfair.transactions` | transaction_id:INT64, product_id:INT64, spend:NUMERIC, transaction_date:DATETIME | 4 | 0 |
| `practice_v2_wix.ad_clicks` | click_id:INT64, user_id:INT64, click_date:DATETIME, ad_id:INT64 | 5 | 0 |
| `practice_v2_wix.cart_additions` | addition_id:INT64, user_id:INT64, addition_date:DATETIME, product_id:INT64 | 5 | 0 |
| `practice_v2_wix.template_visits` | visit_id:INT64, user_id:INT64, visit_date:DATETIME, template_id:INT64, visits:INT64 | 5 | 0 |
| `practice_v2_wix.templates` | template_id:INT64, template_name:STRING | 2 | 0 |
| `practice_v2_wix.purchases` | purchase_id:INT64, customer_id:INT64, amount:NUMERIC, purchase_date:DATE | 5 | 0 |
| `practice_v2_wix.purchase_items` | purchase_id:INT64, product_id:INT64, price:NUMERIC, fixed_discount:INT64, percentage_discount:NUMERIC | 5 | 0 |
| `practice_v2_zillow.homes` | id:INT64, state:STRING, city:STRING, street_address:STRING, mkt_price:INT64 | 5 | 0 |
| `practice_v2_zomato.orders` | order_id:INT64, item:STRING | 7 | 0 |
| `practice_v2_monday_com.workspaces` | workspace_id:INT64, workspace_name:STRING | 3 | 0 |
| `practice_v2_monday_com.users` | user_id:INT64, user_name:STRING, sign_up_date:DATE, location:STRING | 7 | 0 |
| `practice_v2_monday_com.workspace_memberships` | workspace_id:INT64, user_id:INT64, last_action_date:DATE | 6 | 0 |
| `practice_v2_monday_com.product_views` | view_id:INT64, user_id:INT64, view_date:DATETIME, product_id:INT64 | 5 | 0 |
| `practice_v2_monday_com.cart_additions` | cart_id:INT64, user_id:INT64, add_date:DATETIME, product_id:INT64 | 4 | 0 |
| `practice_v2_monday_com.projects` | project_id:INT64, team_id:INT64, time_spent_hours:NUMERIC, customer_id:INT64, project_name:STRING, money_spent:INT64, creator_id:INT64, creation_date:DATE | 16 | 0 |
| `practice_v2_monday_com.teams` | team_id:INT64, team_name:STRING | 3 | 0 |
| `practice_v2_monday_com.project_time_logs` | log_id:INT64, project_id:INT64, user_id:INT64, log_date:DATE, hours_worked:NUMERIC | 7 | 0 |

## בדיקה שבוצעה

בדיקה מבנית של היווצרות כל השמות וההפניות: 169 שאלות קוד מכוסות ברמת נוכחות טבלה, אפס הפניות לטבלה לא קיימת במפרט, 196 פקודות CREATE TABLE, 588 ASSERT, לא נמצאו שמות טבלה כפולים. זאת אינה בדיקת קומפילציה או הרצה. אין לשנות את חוברת Easy הפעילה, להציג את הקנדידט כמוכן או להחליף את סביבת BigQuery עד לסגירת שערי האימות.
