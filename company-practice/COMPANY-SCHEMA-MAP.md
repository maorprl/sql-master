# מפת סכמות רב־רמתית לפי חברה — מועמדת לתכנון

תאריך: 2027-01-01. בסיס: SQL-COMPANY-MAP.md, company-practice/SKILL-MAP.md, easy/QUESTIONS.md. אין כאן פתרונות, רמזים או שינוי בסדר התרגול. זהו מסמך תכנון ולא סקריפט התקנה מאושר.

## היקף ומצב

- 172 שאלות, 55 קבוצות חברה/מקור, 194 שמות ישות מוצעים לשאלות קוד (לא מספר טבלאות סופי), 33 ישויות משותפות ליותר משאלה אחת.
- E: 51 — סכמת תרגיל Easy קיימת; לא הוכחה הרצת BigQuery על הסכמה המאוחדת.
- D: 33 — עמודות וטיפוסים נצפו בדף שאלה ציבורי.
- B: 50 — עמודות לדוגמה נצפו בבלוג המקור, לעיתים בלי טיפוסים או מפתחות.
- A: 35 — עדות עמודות ממקור חלופי/משני, לא אימות מלא של הסכמה; חלופות לא זהות מחייבות בדיקה.
- G: 2 — קיימת ראיה חלקית בלבד שלא מספיקה לאימות הסכמה התואמת.
- X: 1 — שאלת תכנון מסד נתונים, אינה מחייבת סכמת קלט או נתוני התקנה.

הסימון מציין **ראיות לסכמה** ולא אישור להכנסת תרגיל למאגר. גם D/B/A דורשים אימות נוסח, גרעין, מפתחות, סוגים, נתונים ותוצאות. לא נטען כי שאלות אכן נשאלו בחברות. שמות הטבלאות בהצעה אינם בהכרח שמות המקור. אין לאחד נתונים רק בגלל כותרת חברה או דמיון שמות.

## מדיניות המודל

- שער כניסה לתרגיל קוד חדש: דרישה עסקית מלאה + סכמת קלט ותנאים נגישים או חלופה עצמאית מסומנת ומאושרת + נתוני בדיקה ופלט צפוי. פריט ללא אלו נשאר במיפוי כמועמד חסום בלבד, לא כתרגיל מוכן. אין להסיק שאלה ממקור דומה בלבד. שאלת עיצוב תסווג בנפרד.

- Dataset אחד לחברה (לפי מזהה החברה הקיים), ובתוכו טבלאות עסקיות משותפות לכל הרמות; בלי תחילית מזהה שאלה בטבלת בסיס חדשה.
- שורה אחת מייצגת ישות/אירוע בגרעין מוגדר; מפתחות ושדות זרים מתועדים. מידע שכבר מסוכם אינו מאוחד עם רשומות מקור ללא הוכחת שקילות. View מותר לתאימות שמות/היטל/רמת פירוט בלבד, לא לפתרון התרגיל.
- דוגמאות מאתרים שונים אינן בהכרח חלק מאותה אוכלוסייה; לפני הוספת שורות, לבדוק השפעה על תוצאות של כל שאלות Easy קיימות. אין להחליף ספריית תרגילים או צ'יט שיט ואין לאפס התקדמות.
- סוגים ב-BigQuery ייקבעו במפרט הבא: INT64, STRING, NUMERIC לפי דיוק כספי, DATE/DATETIME/TIMESTAMP לפי משמעות הזמן. אין לקבוע טיפוס על בסיס כותרת בלבד.

## החלטות איחוד חשובות לבדיקת יישום

- monday.com: customers משותפת ל-E07 ולתרגילי לקוחות/פרויקטים; projects מיועדת לשימוש חוזר בשאלות 4/5/7. workspace_memberships ו-project_time_logs הן ישויות שונות. בבדיקה החוזרת נמצאו גם id/creator_id/creation_date בשאלה 7; להסדיר customer_name/first_name/last_name, project_id/customer_id/team_id ופרטי הזמן; לא לשנות את E07 ללא אימות.
- Alibaba: items_per_order משותפת לשלוש הרמות; עדות ישירה ל-item_count/order_occurrences. לא להחליף בטבלת הזמנות פרטנית.
- CVS Health: pharmacy_sales משותפת לשלוש שאלות Easy; ל-Part 4 אותרו כל שלושת שדות הקלט הנדרשים בסכמה הקיימת; יש לאמת נתוני בדיקה ותוצאות. FAANG: employees לשאלות עובדים, departments טבלת ממד נוספת, והרחבת הנתונים תיבדק מול תוצאות המקור.
- UnitedHealth: callers משותפת; יש לבדוק כיסוי תאריכים ואוכלוסיות. Intuit: tax_filings משותפת, הוספת שנות מס עלולה לשנות תוצאות Easy. JPMorgan: monthly_cards_issued משותפת לפי גרעין חודש ומוצר.
- Twitter: tweets ברמת ציוץ ו-daily_tweet_counts ברמת יום/משתמש נפרדות עד שיוכח שניתן להפיק זו מזו בלי לשנות את השאלה. TikTok: emails/texts עם בדיקת שדות תאריכים נוספים. Snowflake: marketing_touches ו-contacts בהתאם לגרעין.
- Payoneer: customers ו-transactions דורשות התייחסות למזהי customer_id/user_id והגדרת מצב עסקה/חשבון. Booking.com: booking reviews ברמת הזמנה אינן בהכרח ביקורות ברמת מלון; אין למזג לפי שם בלבד. Visa: סוגי טרנזקציות וסכומים של מקור תשלום אינם שקולים למאזן סוחר.
- DoorDash: גם במקור החלופי קיימת אי התאמה בין מפתח החיבור לבין DDL; לא להעתיק כמות שהוא.
- Facebook: page_likes ו-page_following מסומנות בנפרד עד לאימות שהמשמעויות זהות. Etsy: יש לברר האם purchase_date ו-transaction_date הם אותו אירוע לפני איחוד פיזי.

## אינדקס שאלות (כל הרמות)

כל שורה היא מזהה קיים במפה (E אצל Easy, מספר מקומי אצל יתר השאלות). עמודות הקלט מוצגות כראיית מקור ולא כמפרט DDL. אין לשנות מזהי שאלות או סדר פדגוגי.

### Accenture (7)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E13 | Easy | משך פרויקט ממוצע | `projects` | E | projects: project_id:INT64, start_date:DATE, end_date:DATE | [בלוג 4](https://datalemur.com/blog/accenture-sql-interview-questions) |
| E14 | Easy | עלות ממוצעת של פרויקט לפי שנה | `projects` | E | projects: project_id:INT64, year:INT64, project_name:STRING, cost:NUMERIC | [בלוג 8](https://datalemur.com/blog/accenture-sql-interview-questions) |
| Accenture/3 | Medium | Subject Matter Experts | `employee_experience` | B | employee_id   /  domain   /  years_of_experience | [DataLemur](https://datalemur.com/questions/subject-matter-experts) · [בלוג 1](https://datalemur.com/blog/accenture-sql-interview-questions) |
| Accenture/4 | Medium | המרות מהקלקות | `product_views`, `cart_additions` | B | view_id   /  user_id   /  view_date   /  product_id; cart_id   /  user_id   /  add_to_cart_date   /  product_id | [בלוג 6](https://datalemur.com/blog/accenture-sql-interview-questions) |
| Accenture/5 | Medium | Compensation Outliers | `employee_compensation` | A | employee_pay: employee_id, title, salary | [DataLemur](https://datalemur.com/questions/compensation-outliers) · [חלופה](https://medium.com/@Mr.DataScientist/daily-sql-4-b1521d3d0338) · [עדות בדיקה חוזרת](https://github-wiki-see.page/m/kazarmax/portfolio/wiki/Solving-SQL-exercises) |
| Accenture/6 | Medium-Hard | Fill Missing Client Data | `products` | B | product_id   /  category   /  name | [DataLemur](https://datalemur.com/questions/fill-missing-product) · [בלוג 2](https://datalemur.com/blog/accenture-sql-interview-questions) |
| Accenture/7 | Hard | Uniquely Staffed Consultants | `staffing`, `engagements` | A | employee_id, engagement_id; engagement_id, project_name, client_name | [DataLemur](https://datalemur.com/questions/uniquely-staffed-consultants) · [חלופה](https://beginnersblog.org/10-top-sql-interview-questions-in-faang-other-companies-with-dataset-and-answer/) · [מקור נוסף](https://datalemur.com/blog/advanced-sql-interview-questions) · [עדות נוספת](https://datalemur.com/blog/advanced-sql-interview-questions) |

### Adobe (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Adobe/1 | Medium | Photoshop Revenue Analysis | `transactions` | A | adobe_transactions: customer_id, product, revenue | [DataLemur](https://datalemur.com/questions/photoshop-revenue-analysis) · [מקור נוסף](https://techprep-official.vercel.app/problems/photoshop-revenue-analysis?topic=sql) · [עדות נוספת](https://medium.com/@mp5718/adobe-photoshop-revenue-analysis-7c237693660e) |

### Airbnb (3)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Airbnb/1 | Medium | Booking Referral Source | `bookings`, `booking_attribution` | A | bookings: booking_id, user_id, booking_date; booking_attribution: booking_id, channel | [DataLemur](https://datalemur.com/questions/booking-referral-source) · [עדות בדיקה חוזרת](https://github-wiki-see.page/m/kazarmax/portfolio/wiki/Solving-SQL-exercises) |
| Airbnb/2 | Hard | Average Vacant Days | `rental_availability` | A | rental_availability: listing_id, available_from, available_to | [DataLemur](https://datalemur.com/questions/average-vacant-days) · [מקור נוסף](https://datalemur.com/blog/airbnb-sql-interview-questions) · [עדות נוספת](https://www.hack2hire.com/question-bank/companies/airbnb/sql-questions/6a051c8d3141bbc31efdd918/practice?questionId=6a051cb13141bbc31efdd91a) |
| Airbnb/3 | Hard | Matching Rental Amenities | `property_amenities` | A | rental_amenities: rental_id, amenity | [DataLemur](https://datalemur.com/questions/matching-rental-amenities) · [עדות נוספת](https://medium.com/@mebumanuellakevine/sql-code-matching-rental-amenities-is-the-answer-4-or-6-%EF%B8%8F-choose-one-faade50dca37) |

### Alibaba (3)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E41 | Easy | Compressed Mean | `items_per_order` | E | items_per_order: item_count:INT64, order_occurrences:INT64 | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mean) |
| Alibaba/2 | Medium | Compressed Mode | `items_per_order` | D | item_count:integer, order_occurrences:integer | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mode) |
| Alibaba/3 | Hard | Compressed Median | `items_per_order` | A | items_per_order: item_count, order_occurrences | [DataLemur](https://datalemur.com/questions/alibaba-compressed-median) · [עדות נוספת](https://medium.com/@jiheechoo01_38899/alibaba-sql-compressed-median-hard-6dff447f9823) |

### Amazon (9)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E15 | Easy | Average Review Ratings | `reviews` | E | reviews: review_id:INT64, user_id:INT64, submit_date:TIMESTAMP, product_id:INT64, stars:INT64 | [DataLemur](https://datalemur.com/questions/sql-avg-review-ratings) |
| E16 | Easy | Most Expensive Purchase | `transactions` | E | transactions: transaction_id:INT64, customer_id:INT64, purchase_amount:NUMERIC | [DataLemur](https://datalemur.com/questions/most-expensive-purchase) · [חלופה](https://www.linkedin.com/posts/rahul-kumar-9ab213157_amazon-sql-interview-question-datalemur-activity-7127343778092204032-Trx9) |
| Amazon/3 | Medium | Best-Selling Product | `products`, `product_sales_summary` | D | product_id:integer, product_name:varchar, category_name:varchar; product_id:integer, sales_quantity:integer, rating:decimal (1.0 - 5.0) | [DataLemur](https://datalemur.com/questions/best-selling-products) |
| Amazon/4 | Medium | User Shopping Sprees | `transactions` | D | user_id:integer, amount:float, transaction_date:timestamp | [DataLemur](https://datalemur.com/questions/amazon-shopping-spree) |
| Amazon/5 | Medium | Cumulative Purchases by Product Type | `purchase_activity` | A | order_date, product_type, quantity | [DataLemur](https://datalemur.com/questions/sql-purchasing-activity) · [חלופה](https://medium.com/%40jiheechoo01_38899/datalemur-amazon-sql-cumulative-purchases-by-product-type-medium-6a1756199637) · [עדות נוספת](https://medium.com/%40jiheechoo01_38899/datalemur-amazon-sql-cumulative-purchases-by-product-type-medium-6a1756199637) |
| Amazon/6 | Medium-Hard | Highest-Grossing Items | `order_items` | D | category:string, product:string, user_id:integer, spend:decimal, transaction_date:timestamp | [DataLemur](https://datalemur.com/questions/sql-highest-grossing) |
| Amazon/7 | Hard | Maximize Prime Item Inventory | `warehouse_inventory` | D | item_id:integer, item_type:string, item_category:string, square_footage:decimal | [DataLemur](https://datalemur.com/questions/prime-warehouse-storage) |
| Amazon/8 | Hard | Server Utilization Time | `server_sessions` | D | server_id:integer, status_time:timestamp, session_status:string | [DataLemur](https://datalemur.com/questions/total-utilization-time) |
| Amazon/9 | Hard | Amazon Orders — משימה מרובת חלקים | `order_lines`, `items` | A | order_id, customer_id, order_datetime, item_id, order_quantity; item_id, item_category | [בלוג 6](https://datalemur.com/blog/amazon-sql-interview-questions) · [עדות נוספת](https://datalemur.com/blog/amazon-sql-interview-questions) |

### Apple (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E17 | Easy | Trade In Payouts | `trade_in_transactions`, `trade_in_models` | E | trade_in_transactions: transaction_id:INT64, model_id:INT64, store_id:INT64, transaction_date:DATE; trade_in_models: model_id:INT64, model_name:STRING, payout_amount:INT64 | [DataLemur](https://datalemur.com/questions/trade-in-payouts) · [בלוג 1](https://datalemur.com/blog/apple-sql-interview-questions) |
| Apple/2 | Hard | Follow-Up Airpod Percentage | `purchases` | A | transaction_id INT, customer_id INT, product_name VARCHAR, transaction_timestamp DATETIME | [DataLemur](https://datalemur.com/questions/follow-up-airpod-percentage) · [עדות נוספת](https://datalemur.com/blog/apple-sql-interview-questions) |

### Bloomberg (3)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Bloomberg/1 | Medium | FAANG Stock Min-Max (Part 1) | `stock_prices` | D | date:datetime, ticker:varchar, open:decimal, high:decimal, low:decimal, close:decimal | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-min-max-1) |
| Bloomberg/2 | Medium | FAANG Stock Monthly Change (Part 2) | `stock_prices` | G | Part 1 מציגה stock_prices עם date, ticker, open, high, low, close; לא הוכח ש-Part 2 משתמשת באותו גרעין. חלופה ציבורית מתארת נתונים יומיים ומחיר סגירה, אך זהות לנוסח המקורי לא ידועה. | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-monthly-change) · [עדות בדיקה חוזרת](https://trueinterview.io/questions/faang-stock-monthly-change) |
| Bloomberg/3 | Hard | FAANG Underperforming Stocks (Part 3) | `stock_prices` | A | stock_prices: date, ticker, open; grain must be confirmed monthly vs daily | [DataLemur](https://datalemur.com/questions/sql-bloomberg-underperforming-stocks) · [עדות בדיקה חוזרת](https://github.com/ggeerraarrdd/sql-everyday/blob/HEAD/solutions/062_faang_underperforming_stocks_part_3.md) |

### Booking.com (6)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E01 | Easy | חיפוש ברשומות לקוחות | `customers` | E | customers: customer_id:INT64, user_name:STRING, user_email:STRING, user_agent:STRING | [בלוג 9](https://datalemur.com/blog/booking-sql-interview-questions) |
| E18 | Easy | ממוצע דירוג מלון לפי חודש | `hotel_reviews` | E | hotel_reviews: hotel_id:INT64, user_id:INT64, submit_date:DATE, stars:INT64 | [בלוג 2](https://datalemur.com/blog/booking-sql-interview-questions) |
| Booking.com/3 | Medium | לקוחות VIP | `bookings`, `hotels` | B | booking_id   /  user_id   /  booking_date   /  hotel_id; hotel_id   /  rank | [בלוג 1](https://datalemur.com/blog/booking-sql-interview-questions) |
| Booking.com/4 | Medium | לקוחות שהזמינו בחודש האחרון | `customers`, `bookings`, `booking_reviews` | B | customer_id   /  first_name   /  last_name; booking_id   /  customer_id   /  booking_date; review_id   /  booking_id   /  star_rating | [בלוג 6](https://datalemur.com/blog/booking-sql-interview-questions) |
| Booking.com/5 | Medium | שיעור הקלקה בקמפיין | `ad_views`, `ad_clicks` | B | view_id   /  user_id   /  view_date   /  ad_id; click_id   /  user_id   /  click_date   /  ad_id | [בלוג 8](https://datalemur.com/blog/booking-sql-interview-questions) |
| Booking.com/6 | Hard | תכנון מאגר הזמנות ותשאול | `hotels`, `rooms`, `customers`, `bookings` | B | hotel_id   /  hotel_name   /  location; room_id   /  hotel_id   /  room_type   /  price_per_night; customer_id   /  name   /  email; booking_id   /  room_id   /  customer_id   /  check_in_date   /  check_out_date | [בלוג 4](https://datalemur.com/blog/booking-sql-interview-questions) |

### CVS Health (4)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E02 | Easy | Pharmacy Analytics (Part 1) | `pharmacy_sales` | E | pharmacy_sales: product_id:INT64, units_sold:INT64, total_sales:NUMERIC, cogs:NUMERIC, manufacturer:STRING, drug:STRING | [DataLemur](https://datalemur.com/questions/top-profitable-drugs) |
| E19 | Easy | Pharmacy Analytics (Part 2) | `pharmacy_sales` | E | pharmacy_sales: product_id:INT64, units_sold:INT64, total_sales:NUMERIC, cogs:NUMERIC, manufacturer:STRING, drug:STRING | [DataLemur](https://datalemur.com/questions/non-profitable-drugs) |
| E20 | Easy | Pharmacy Analytics (Part 3) | `pharmacy_sales` | E | pharmacy_sales: product_id:INT64, units_sold:INT64, total_sales:NUMERIC, cogs:NUMERIC, manufacturer:STRING, drug:STRING | [DataLemur](https://datalemur.com/questions/total-drugs-sales) |
| CVS Health/4 | Medium | Pharmacy Analytics (Part 4) | `pharmacy_sales` | A | pharmacy_sales: manufacturer, drug, units_sold; all three exist in the Easy schema | [DataLemur](https://datalemur.com/questions/top-drugs-sold) · [עדות בדיקה חוזרת](https://github.com/ggeerraarrdd/sql-everyday/blob/HEAD/solutions/034_pharmacy_analytics_part_4.md) |

### Credit Karma (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Credit Karma/1 | Medium | Submission Types | `loan_submissions` | A | user_id, type, status (partial; additional columns unchecked) | [StrataScratch 2](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [מקור נוסף](https://www.stratascratch.com/blog/data-analyst-interview-questions-and-answers) · [עדות נוספת](https://www.stratascratch.com/blog/data-analyst-interview-questions-and-answers) |

### DoorDash (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| DoorDash/1 | Hard | Bad Delivery Rate | `orders`, `deliveries`, `customers` | A | orders: order_id, customer_id, status, order_ts (source join uses trip_id absent from source DDL: unresolved); delivery: trip_id, dasher_id, est_deliv_ts, act_deliv_ts; customers: customer_id, signup_ts | [DataLemur](https://datalemur.com/questions/sql-bad-experience) · [עדות נוספת](https://beginnersblog.org/10-top-sql-interview-questions-in-faang-other-companies-with-dataset-and-answer/) |

### Etsy (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Etsy/1 | Medium | First Transaction | `transactions` | A | user_transactions: transaction_id INT, user_id INT, spend DECIMAL, transaction_date DATE | [DataLemur](https://datalemur.com/questions/sql-first-transaction) · [עדות נוספת](https://www.linkedin.com/posts/harshit-bhadiyadra-72919836_master-sql-with-harshit-bhadiyadra-activity-7142017901988917248-3XY-) |
| Etsy/2 | Hard | Same Week Purchases | `users`, `transactions` | A | signups: user_id, signup_date; user_purchases: user_id, purchase_date | [DataLemur](https://datalemur.com/questions/same-week-purchases) · [עדות נוספת](https://medium.com/@jiheechoo01_38899/etsy-sql-same-week-purchases-hard-ba579c783d79) |

### FAANG (3)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E22 | Easy | Well Paid Employees | `employees` | E | employee: employee_id:INT64, name:STRING, salary:INT64, department_id:INT64, manager_id:INT64 | [DataLemur](https://datalemur.com/questions/sql-well-paid-employees) |
| E42 | Easy | Second Highest Salary | `employees` | E | employee: employee_id:INT64, name:STRING, salary:INT64, department_id:INT64, manager_id:INT64 | [DataLemur](https://datalemur.com/questions/sql-second-highest-salary) |
| FAANG/3 | Medium | Top Three Salaries | `employees`, `departments` | D | employee_id:integer, name:string, salary:integer, department_id:integer, manager_id:integer; department_id:integer, department_name:string | [DataLemur](https://datalemur.com/questions/sql-top-three-salaries) · [Taboola 2](https://datalemur.com/blog/taboola-sql-interview-questions) |

### Facebook (10)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E23 | Easy | Page With No Likes | `pages`, `page_likes` | E | pages: page_id:INT64, page_name:STRING; page_likes: user_id:INT64, page_id:INT64, liked_date:DATE | [DataLemur](https://datalemur.com/questions/sql-page-with-no-likes) |
| E24 | Easy | Average Post Hiatus (Part 1) | `posts` | E | posts: user_id:INT64, post_id:INT64, post_content:STRING, post_date:TIMESTAMP | [DataLemur](https://datalemur.com/questions/sql-average-post-hiatus-1) |
| E43 | Easy | App Click-through Rate (CTR) | `events` | E | events: app_id:INT64, event_type:STRING, timestamp:TIMESTAMP | [DataLemur](https://datalemur.com/questions/click-through-rate) |
| Facebook/4 | Medium | Active User Retention | `user_events` | D | user_id:integer, event_id:integer, event_type:string ("sign-in, "like", "comment"), event_date:datetime | [DataLemur](https://datalemur.com/questions/user-retention) |
| Facebook/5 | Medium | Advertiser Status | `advertiser_status`, `daily_payments` | D | user_id:string, status:string; user_id:string, paid:decimal | [DataLemur](https://datalemur.com/questions/updated-status) |
| Facebook/6 | Medium | Email Table Transformation | `user_emails` | A | users: user_id, email_type, email | [DataLemur](https://datalemur.com/questions/email-table-transformation) · [עדות נוספת](https://medium.com/@mp5718/email-table-transformation-for-facebook-c9ce2ada1ed1) |
| Facebook/7 | Hard | Reactivated Users | `user_logins` | D | user_id:integer, login_date:datetime | [DataLemur](https://datalemur.com/questions/reactivated-users) |
| Facebook/8 | Hard | Page Recommendation | `friendships`, `page_following` | A | friendship: id, user_id, friend_id; page_following: id, user_id, page_id | [DataLemur](https://datalemur.com/questions/page-recommendation) · [עדות נוספת](https://medium.com/@pateljigarr136/facebook-sql-interview-question-page-recommendation-80ebc3a1de02) |
| Facebook/9 | Hard | Event Friends Recommendation | `event_attendance`, `friendships` | A | user_a_id, user_b_id, status; user_id, event_id, event_type, attendance_status, event_date | [DataLemur](https://datalemur.com/questions/event-friends-rec) · [עדות נוספת](https://datalemur.com/blog/advanced-sql-interview-questions) |
| Facebook/10 | Hard | Weekly Churn Rates | `users` | A | users: user_id, signup_date, last_login (not event-level) | [DataLemur](https://datalemur.com/questions/first-month-retention) · [עדות בדיקה חוזרת](https://medium.com/@ayankonardgp/sql-interview-questions-facebook-5c1ea543c998) |

### Google (12)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E03 | Easy | איתור מודעות | `ads` | E | ads: ad_id:INT64, name:STRING, status:STRING, impressions:INT64, last_updated:TIMESTAMP | [בלוג 6](https://datalemur.com/blog/google-sql-interview-questions) |
| E44 | Easy | Ad Campaign ROAS | `ad_campaigns` | E | ad_campaigns: campaign_id:INT64, advertiser_id:INT64, ad_spend:NUMERIC, ad_revenue:NUMERIC | [DataLemur](https://datalemur.com/questions/ad-campaign-roas) · [חלופה](https://i-sammy.medium.com/ad-campaign-roas-sql-questions-asked-by-google-31b8ceb1c57f) |
| Google/3 | Medium | Odd and Even Measurements | `measurements` | D | measurement_id:integer, measurement_value:decimal, measurement_time:datetime | [DataLemur](https://datalemur.com/questions/odd-even-measurements) |
| Google/4 | Medium | Google Maps Flagged UGC | `ugc_flags` | B | content_id   /  place_id   /  content_tag | [DataLemur](https://datalemur.com/questions/off-topic-maps-ugc) · [בלוג 3](https://datalemur.com/blog/google-sql-interview-questions) |
| Google/5 | Medium | קטגוריית החיפוש המובילה | `searches`, `search_categories` | B | search_id   /  user_id   /  search_date   /  category_id   /  query; category_id   /  category_name | [בלוג 4](https://datalemur.com/blog/google-sql-interview-questions) |
| Google/6 | Medium | הקלקות והמרות | `ad_clicks`, `cart_additions` | B | ad_id   /  user_id   /  click_date; ad_id   /  user_id   /  cart_date | [בלוג 10](https://datalemur.com/blog/google-sql-interview-questions) |
| Google/7 | Medium | עלות קליק לפי קבוצת מודעות | `ad_group_daily_stats` | B | click_id   /  date   /  campaign_id   /  ad_group_id   /  clicks   /  cost | [בלוג 11](https://datalemur.com/blog/google-sql-interview-questions) |
| Google/8 | Medium | רכישות באפליקציות Android | `app_customers`, `app_purchases` | B | customer_id   /  first_name   /  last_name   /  app; purchase_id   /  customer_id   /  price   /  date | [בלוג 13](https://datalemur.com/blog/google-sql-interview-questions) |
| Google/9 | Medium | Invalid Search Results | `search_quality` | A | country, num_search, invalid_result_pct | [DataLemur](https://datalemur.com/questions/invalid-search-pct) · [חלופה](https://medium.com/@mp5718/invalid-search-results-on-google-6015dab2f08f) · [עדות נוספת](https://medium.com/@mp5718/invalid-search-results-on-google-6015dab2f08f) |
| Google/10 | Medium-Hard | Consulting Bench Time | `staffing`, `consulting_engagements` | A | staffing: employee_id, job_id, is_consultant; consulting_engagements: job_id, start_date, end_date | [DataLemur](https://datalemur.com/questions/consulting-bench-time) · [חלופה](https://medium.com/@mp5718/google-wants-to-know-consulting-bench-time-81f62ff836b3) · [עדות בדיקה חוזרת](https://medium.com/@mp5718/google-wants-to-know-consulting-bench-time-81f62ff836b3) |
| Google/11 | Hard | Median Google Search Frequency | `search_frequency` | D | searches:integer, num_users:integer | [DataLemur](https://datalemur.com/questions/median-search-freq) |
| Google/12 | Hard | Senior Managers | `employee_reporting` | D | emp_id:integer, manager_id:integer, manager_name:string | [DataLemur](https://datalemur.com/questions/senior-managers-reportees) |

### IBM (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| IBM/1 | Medium | IBM db2 Product Analytics | `query_logs`, `employees` | D | employee_id:integer, query_id:integer, query_starttime:datetime, execution_time:integer; employee_id:integer, full_name:string, gender:string | [DataLemur](https://datalemur.com/questions/sql-ibm-db2-product-analytics) |

### Intuit (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E25 | Easy | QuickBooks vs TurboTax | `tax_filings` | E | tax_filings: filing_id:INT64, user_id:STRING, filing_date:TIMESTAMP, product:STRING | [DataLemur](https://datalemur.com/questions/quickbooks-vs-turbotax) · [בלוג 1](https://datalemur.com/blog/intuit-sql-interview-questions) |
| Intuit/2 | Hard | Consecutive Filing Years | `tax_filings` | D | filing_id:integer, user_id:varchar, filing_date:datetime, product:varchar | [DataLemur](https://datalemur.com/questions/consecutive-filing-years) |

### JPMorgan (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E26 | Easy | Cards Issued Difference | `monthly_cards_issued` | E | monthly_cards_issued: card_name:STRING, issued_amount:INT64, issue_month:INT64, issue_year:INT64 | [DataLemur](https://datalemur.com/questions/cards-issued-difference) |
| JPMorgan/2 | Medium | Card Launch Success | `monthly_cards_issued` | D | issue_month:integer, issue_year:integer, card_name:string, issued_amount:integer | [DataLemur](https://datalemur.com/questions/card-launch-success) |

### LinkedIn (7)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E04 | Easy | פרופילים לפי כישורים | `user_profiles` | E | user_profiles: user_id:INT64, first_name:STRING, last_name:STRING, skills:STRING | [בלוג 8](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| E27 | Easy | Data Science Skills | `candidates` | E | candidates: candidate_id:INT64, skill:STRING | [DataLemur](https://datalemur.com/questions/matching-skills) |
| E28 | Easy | LinkedIn Power Creators (Part 1) | `personal_profiles`, `company_pages` | E | personal_profiles: profile_id:INT64, name:STRING, followers:INT64, employer_id:INT64; company_pages: company_id:INT64, name:STRING, followers:INT64 | [DataLemur](https://datalemur.com/questions/linkedin-power-creators) · [בלוג 2](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| E45 | Easy | Duplicate Job Listings | `job_listings` | E | job_listings: job_id:INT64, company_id:INT64, title:STRING, description:STRING | [DataLemur](https://datalemur.com/questions/duplicate-job-listings) |
| LinkedIn/5 | Medium | מועמדויות בחודש | `job_applications` | B | application_id   /  user_id   /  job_id   /  apply_date | [בלוג 4](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| LinkedIn/6 | Medium | מספר קשרים ממוצע | `personal_profiles`, `connections` | B | user_id   /  name; connection_id   /  user_id   /  connected_user_id | [בלוג 6](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| LinkedIn/7 | Medium | LinkedIn Power Creators (Part 2) | `personal_profiles`, `company_pages`, `employee_companies` | A | personal_profiles: profile_id, followers; employee_company: personal_profile_id, company_id; company_pages: company_id, followers | [DataLemur](https://datalemur.com/questions/linkedin-power-creators-part2) · [חלופה](https://in.linkedin.com/posts/vinitpoojari_linkedin-power-creators-part-2-activity-7013025649552420864-moA1) · [עדות נוספת](https://i-sammy.medium.com/power-creators-part-2-sql-question-asked-by-linkedin-c9ad5e05b249) · [עדות בדיקה חוזרת](https://github-wiki-see.page/m/kazarmax/portfolio/wiki/Solving-SQL-exercises) |

### Lyft (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Lyft/1 | Medium | Distances Traveled | `rides`, `users` | B | lyft_rides_log: id, user_id, distance; lyft_users: id, name; id from platform preview, other fields from publisher blog | [StrataScratch 4](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [עדות בדיקה חוזרת](https://platform.stratascratch.com/coding/10324-distances-traveled?python=) |

### McKinsey (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| McKinsey/1 | Hard | 3-Topping Pizzas | `pizza_toppings` | D | topping_name:varchar(255), ingredient_cost:decimal(10,2) | [DataLemur](https://datalemur.com/questions/pizzas-topping-cost) |

### Microsoft (9)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E05 | Easy | לקוחות לניתוח מכירות | `sales` | E | sales: sales_id:INT64, customer_id:STRING, product_id:STRING, product_type:STRING, sales_year:INT64, sales_region:STRING, units_sold:INT64 | [בלוג 6](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| E06 | Easy | סינון עובדים לפי תיאור תפקיד | `employees` | E | employees: emp_id:INT64, first_name:STRING, last_name:STRING, email:STRING, job_description:STRING | [בלוג 9](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| E29 | Easy | Teams Power Users | `messages` | E | messages: message_id:INT64, sender_id:INT64, receiver_id:INT64, content:STRING, sent_date:TIMESTAMP | [DataLemur](https://datalemur.com/questions/teams-power-users) |
| Microsoft/4 | Medium | Supercloud Customer | `cloud_purchases`, `cloud_products` | D | customer_id:integer, product_id:integer, amount:integer; product_id:integer, product_category:string, product_name:string | [DataLemur](https://datalemur.com/questions/supercloud-customer) |
| Microsoft/5 | Medium | תדירות רכישת תוכנה | `software_purchases` | B | purchase_id   /  user_id   /  purchase_date   /  product_name   /  product_price | [בלוג 1](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| Microsoft/6 | Medium | הקלקות והמרות | `ad_clicks`, `ad_conversions` | B | click_id   /  user_id   /  click_date   /  product_id   /  product_category; conversion_id   /  user_id   /  conversion_date   /  product_id | [בלוג 8](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| Microsoft/7 | Medium | Spare Server Capacity | `forecasted_demand`, `datacenters` | A | forecasted_demand: datacenter_id, monthly_demand; datacenters: datacenter_id, name, monthly_capacity | [DataLemur](https://datalemur.com/questions/sql-spare-server-capacity) · [חלופה](https://www.scribd.com/document/911371392/SQL-Interview-Questions-for-Data-Analysts-1) · [עדות בדיקה חוזרת](https://brucelee352.github.io/misc/2023/08/23/sql_samples.html) |
| Microsoft/8 | Medium-Hard | Mean, Median, Mode | `user_email_counts` | B | user_id   /  email_count | [DataLemur](https://datalemur.com/questions/mean-median-mode) · [בלוג 2](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| Microsoft/9 | Hard | תכנון מאגר לייצור חומרה | `hardware_products`, `production_runs`, `production_regions` | B | hardware_id   /  type   /  unit_cost; production_id   /  hardware_id   /  production_date   /  quantity; region_id   /  production_id   /  region_name | [בלוג 4](https://datalemur.com/blog/microsoft-sql-interview-questions) |

### NVIDIA (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E30 | Easy | Product Line Revenue | `products`, `transactions` | E | products: product_id:INT64, product_name:STRING, product_line:STRING; transactions: transaction_id:INT64, product_id:INT64, amount:INT64 | [DataLemur](https://datalemur.com/questions/revenue-by-product-line) · [בלוג 1](https://datalemur.com/blog/nvidia-sql-interview-questions) |

### NY Times (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E31 | Easy | Laptop vs. Mobile Viewership | `viewership` | E | viewership: user_id:INT64, device_type:STRING, view_time:TIMESTAMP | [DataLemur](https://datalemur.com/questions/laptop-mobile-viewership) |

### Netflix (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Netflix/1 | Medium | Oscar Wins | `oscar_nominees` | B | oscar_nominees: nominee, winner; remaining source columns and types not verified | [StrataScratch 10](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [עדות בדיקה חוזרת](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

### Oracle (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E46 | Easy | Who Made Quota? | `deals`, `sales_quotas` | E | deals: employee_id:INT64, deal_size:INT64; sales_quotas: employee_id:INT64, quota:INT64 | [DataLemur](https://datalemur.com/questions/oracle-sales-quota) · [בלוג 1](https://datalemur.com/blog/oracle-sql-interview-questions) |
| Oracle/2 | Medium | Sales Team Compensation | `employee_contracts`, `deals` | A | employee_contract: employee_id, base, commission, quota, accelerator; deals: employee_id, deal_size | [DataLemur](https://datalemur.com/questions/sales-team-compensation) · [מקור נוסף](https://github-wiki-see.page/m/kazarmax/portfolio/wiki/Solving-SQL-exercises) · [עדות נוספת](https://medium.com/@mp5718/sales-team-compensation-at-oracle-fe4922c44a99) |

### PayPal (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E32 | Easy | Final Account Balance | `transactions` | E | transactions: transaction_id:INT64, account_id:INT64, amount:NUMERIC, transaction_type:STRING | [DataLemur](https://datalemur.com/questions/final-account-balance) |
| PayPal/2 | Medium | Unique Money Transfer Relationships | `payments` | A | payments: payer_id, recipient_id (amount mentioned, exact column unconfirmed) | [DataLemur](https://datalemur.com/questions/money-transfer-relationships) · [עדות נוספת](https://medium.com/@mp5718/unique-money-transfer-relationships-at-paypal-363103c3d5ab) |

### Payoneer (6)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E08 | Easy | לקוחות לפי דומיין | `customers` | E | customers: customer_ID:INT64, First_name:STRING, Last_name:STRING, Email:STRING, Country:STRING | [בלוג 8](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| Payoneer/2 | Medium | זמן טעינה יומי והשוואה ליום הקודם | `page_loads` | B | date   /  customer_id   /  load_time_seconds | [בלוג 2](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| Payoneer/3 | Medium | משתמשים מובילים בעסקאות | `transactions` | B | transaction_id   /  user_id   /  transaction_date   /  amount; user_id   /  email | [בלוג 1](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| Payoneer/4 | Medium | ניתוח עסקאות | `transactions` | B | id   /  name   /  email   /  country   /  registration_date; transaction_id   /  user_id   /  product_type   /  transaction_date   /  amount   /  status | [בלוג 4](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| Payoneer/5 | Medium | לקוחות לפי עסקאות ומצב חשבון | `customers`, `transactions` | G | customer_id מופיע במפורש; נדרשים נתוני עסקאות ומצב חשבון פעיל ומאומת; שמות שדות הסטטוס המדויקים, סוגים ונתוני דוגמה אינם זמינים | [בלוג 6](https://datalemur.com/blog/payoneer-sql-interview-questions) · [עדות בדיקה חוזרת](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| Payoneer/6 | Medium | עסקאות לפי לקוח | `customers`, `transactions` | B | customer_id   /  customer_name   /  customer_email; transaction_id   /  customer_id   /  transaction_date   /  team_id   /  amount | [בלוג 9](https://datalemur.com/blog/payoneer-sql-interview-questions) |

### Pinterest (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Pinterest/1 | Hard | User Concurrent Sessions | `sessions` | A | sessions: session_id, start_time, end_time | [DataLemur](https://datalemur.com/questions/concurrent-user-sessions) · [עדות נוספת](https://medium.com/@jiheechoo01_38899/pinterest-sql-user-concurrent-sessions-hard-79d3b0cc79f3) |

### Playtika (6)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E33 | Easy | ממוצע דירוג משחק לפי חודש | `game_reviews` | E | game_reviews: review_id:INT64, user_id:INT64, game_id:INT64, review_date:DATE, rating:INT64 | [בלוג 1](https://datalemur.com/blog/playtika-sql-interview-questions) |
| Playtika/2 | Medium | רכישות בתוך משחק | `games`, `game_purchases` | B | game_id   /  game_name; transaction_id   /  user_id   /  game_id   /  transaction_date   /  amount | [בלוג 2](https://datalemur.com/blog/playtika-sql-interview-questions) |
| Playtika/3 | Medium | פעילות לקוחות | `users`, `game_sessions` | B | user_id   /  signup_date   /  location; session_id   /  user_id   /  game_id   /  session_date   /  session_duration | [בלוג 4](https://datalemur.com/blog/playtika-sql-interview-questions) |
| Playtika/4 | Medium | המרות מקמפיינים | `ad_clicks`, `cart_additions`, `game_purchases` | B | ad_id   /  user_id   /  clicked_timestamp   /  game_id; action_id   /  user_id   /  added_timestamp   /  game_id; purchases_id   /  user_id   /  purchase_timestamp   /  game_id | [בלוג 6](https://datalemur.com/blog/playtika-sql-interview-questions) |
| Playtika/5 | Medium | המשחק הפופולרי לפי פעילות יומית | `games`, `game_daily_activity` | B | game_id   /  game_name; date   /  game_id   /  active_users | [בלוג 8](https://datalemur.com/blog/playtika-sql-interview-questions) |
| Playtika/6 | Medium | רכישות אחרונות במשחקים | `customers`, `game_purchases` | B | customer_id   /  first_name   /  last_name   /  signup_date   /  country; purchase_id   /  customer_id   /  game_id   /  purchase_date   /  amount_spent | [בלוג 9](https://datalemur.com/blog/playtika-sql-interview-questions) |

### Postmates (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E34 | Easy | Customer Average Orders | `postmates_orders` | E | postmates_orders: id:INT64, customer_id:INT64, courier_id:INT64, seller_id:INT64, order_timestamp_utc:TIMESTAMP, amount:NUMERIC, city_id:INT64 | [StrataScratch 1](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [נתוני דוגמה](https://www.stratascratch.com/blog/advanced-sql-interview-questions-you-must-know-how-to-answer) |

### Robinhood (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E35 | Easy | Cities With Completed Trades | `users`, `trades` | E | users: user_id:INT64, city:STRING, email:STRING, signup_date:TIMESTAMP; trades: order_id:INT64, user_id:INT64, quantity:INT64, status:STRING, date:TIMESTAMP, price:NUMERIC | [DataLemur](https://datalemur.com/questions/completed-trades) |

### Salesforce (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Salesforce/1 | Medium | Average Deal Size (Part 2) | `contracts`, `customers` | A | customer_id, num_seats, yearly_seat_cost; customer_id, name, employee_count | [DataLemur](https://datalemur.com/questions/sql-average-deal-size-2) · [מקור נוסף](https://datalemur.com/blog/salesforce-sql-interview-questions) · [עדות נוספת](https://datalemur.com/blog/salesforce-sql-interview-questions) |

### Shopify (4)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E36 | Easy | Inactive 2024 Signups | `customers`, `purchases` | E | customers: customer_id:INT64, customer_name:STRING, signup_date:DATE, country:STRING; purchases: purchase_id:INT64, customer_id:INT64, purchase_date:DATE, amount:NUMERIC | [SQLQuokka 1](https://sqlquokka.in/sql-interview-questions/shopify) · [תרגול](https://sqlquokka.in/playground/inactive-2024-signups) |
| Shopify/2 | Medium | Average Days Between Orders | `orders` | A | customer_orders: order_id INT, customer_id INT, order_date DATE | [SQLQuokka 2](https://sqlquokka.in/sql-interview-questions/shopify) · [עדות נוספת](https://sqlquokka.in/playground/average-days-between-orders) |
| Shopify/3 | Medium | Ordered Purchase Funnel | `web_events` | A | web_events: event_id INT, user_id INT, event_name VARCHAR, event_time TIMESTAMP (analogous problem attributed to Amazon, not verified as Shopify) | [SQLQuokka 3](https://sqlquokka.in/sql-interview-questions/shopify) · [עדות נוספת](https://sqlquokka.in/playground/ordered-purchase-funnel) |
| Shopify/4 | Medium | Quarterly Revenue Pivot by Category | `sales` | A | sales: sale_id INT, category VARCHAR, sale_date DATE, sale_amount DECIMAL | [SQLQuokka 4](https://sqlquokka.in/sql-interview-questions/shopify) · [עדות נוספת](https://sqlquokka.in/playground/quarterly-revenue-pivot) |

### Snapchat (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Snapchat/1 | Medium | Sending vs. Opening Snaps | `activities`, `age_breakdown` | D | activity_id:integer, user_id:integer, activity_type:string ('send', 'open', 'chat'), time_spent:float, activity_date:datetime; user_id:integer, age_bucket:string ('21-25', '26-30', '31-25') | [DataLemur](https://datalemur.com/questions/time-spent-snaps) |

### Snowflake (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E47 | Easy | Webinar Popularity | `marketing_touches` | E | marketing_touches: event_id:INT64, contact_id:INT64, event_type:STRING, event_date:DATE | [DataLemur](https://datalemur.com/questions/snowflake-webinar-popularity) · [בלוג 3](https://datalemur.com/blog/snowflake-sql-interview-questions) |
| Snowflake/2 | Hard | Marketing Touch Streak | `marketing_touches`, `contacts` | D | event_id:integer, contact_id:integer, event_type:string ('webinar', 'conference_registration', 'trial_request'), event_date:date; contact_id:integer, email:string | [DataLemur](https://datalemur.com/questions/marketing-touch-streak) |

### Spotify (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Spotify/1 | Medium | Spotify Streaming History | `streaming_history`, `streaming_events` | D | history_id:integer, user_id:integer, song_id:integer, song_plays:integer; user_id:integer, song_id:integer, listen_time:datetime | [DataLemur](https://datalemur.com/questions/spotify-streaming-history) |

### Stripe (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Stripe/1 | Medium | Repeated Payments | `transactions` | D | transaction_id:integer, merchant_id:integer, credit_card_id:integer, amount:integer, transaction_timestamp:datetime | [DataLemur](https://datalemur.com/questions/repeated-payments) |

### Swiggy (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Swiggy/1 | Medium-Hard | Supplier Inventory | `supplier_inventory` | A | supplier_id, product_id, stock_quantity, record_date | [Medium](https://medium.com/@mail2asimmanna/swiggy-data-analyst-sql-interview-question-74326969f5cc) · [מקור נוסף](https://medium.com/@mail2asimmanna/data-analyst-sql-questions-asked-in-swiggy-interview-dbe07b5e451f) · [עדות נוספת](https://medium.com/@mail2asimmanna/data-analyst-sql-questions-asked-in-swiggy-interview-dbe07b5e451f) |

### Taboola (4)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E09 | Easy | לקוחות לפי תבנית חיפוש | `clients` | E | clients: client_id:INT64, name:STRING, city:STRING | [בלוג 8](https://datalemur.com/blog/taboola-sql-interview-questions) |
| E37 | Easy | ממוצע קליקים לפריט תוכן | `content_clicks` | E | content_clicks: id:INT64, content_id:INT64, click_date:TIMESTAMP, clicks:INT64 | [בלוג 6](https://datalemur.com/blog/taboola-sql-interview-questions) |
| Taboola/3 | Medium | קליקים מצטברים למפרסם | `publisher_daily_clicks` | B | date   /  publisher_id   /  clicks | [בלוג 1](https://datalemur.com/blog/taboola-sql-interview-questions) |
| Taboola/4 | Medium | שיעור הקלקות בקמפיינים | `campaign_daily_stats` | B | campaign_id   /  date   /  impressions   /  clicks | [בלוג 4](https://datalemur.com/blog/taboola-sql-interview-questions) |

### Tesla (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E10 | Easy | Unfinished Parts | `parts_assembly` | E | parts_assembly: part:STRING, finish_date:TIMESTAMP, assembly_step:INT64 | [DataLemur](https://datalemur.com/questions/tesla-unfinished-parts) |

### TikTok (7)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E38 | Easy | משך סרטון ממוצע | `users`, `videos` | E | users: user_id:INT64, user_name:STRING; videos: video_id:INT64, user_id:INT64, upload_date:DATE, video_length_seconds:INT64 | [בלוג 6](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| E48 | Easy | Second Day Confirmation | `emails`, `texts` | E | emails: email_id:INT64, user_id:INT64, signup_date:TIMESTAMP; texts: text_id:INT64, email_id:INT64, signup_action:STRING, action_date:TIMESTAMP | [DataLemur](https://datalemur.com/questions/second-day-confirmation) |
| TikTok/3 | Medium | משתמשים פעילים במיוחד | `users`, `videos` | B | user_id   /  username   /  signup_date; video_id   /  user_id   /  upload_date | [בלוג 2](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| TikTok/4 | Medium | משתמשים ואינטראקציות עם תוכן | `users`, `videos` | B | user_id   /  username   /  country   /  join_date; video_id   /  upload_date   /  user_id   /  video_likes | [בלוג 8](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| TikTok/5 | Medium | אינטראקציות עם סרטונים | `videos`, `video_views`, `video_likes` | B | video_id   /  duration_secs; user_id   /  video_id   /  watched_duration_secs; user_id   /  video_id   /  liked | [בלוג 9](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| TikTok/6 | Medium | מעורבות בסרטונים | `user_video_daily_metrics` | B | User_Id   /  Video_Id   /  Date   /  Likes | [בלוג 10](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| TikTok/7 | Medium-Hard | Signup Activation Rate | `emails`, `texts` | D | email_id:integer, user_id:integer, signup_date:datetime; text_id:integer, email_id:integer, signup_action:varchar | [DataLemur](https://datalemur.com/questions/signup-confirmation-rate) |

### Twitter (3)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E49 | Easy | Histogram of Tweets | `tweets` | E | tweets: tweet_id:INT64, user_id:INT64, msg:STRING, tweet_date:TIMESTAMP | [DataLemur](https://datalemur.com/questions/sql-histogram-tweets) |
| Twitter/2 | Medium | Tweets' Rolling Averages | `daily_tweet_counts` | D | user_id:integer, tweet_date:timestamp, tweet_count:integer | [DataLemur](https://datalemur.com/questions/rolling-average-tweets) |
| Twitter/3 | Medium | User Session Activity | `user_sessions` | A | session_id, user_id, session_type, duration, start_date | [DataLemur](https://datalemur.com/questions/user-session-activity) · [מקור נוסף](https://datalemur.com/blog/twitter-sql-interview-questions) · [עדות נוספת](https://datalemur.com/blog/twitter-sql-interview-questions) |

### Uber (7)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E11 | Easy | משתמשי Gmail | `users` | E | users: user_id:INT64, full_name:STRING, registration_date:DATE, email:STRING | [בלוג 9](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/2 | Medium | User's Third Transaction | `transactions` | D | user_id:integer, spend:decimal, transaction_date:timestamp; user_id   /  spend   /  transaction_date | [DataLemur](https://datalemur.com/questions/sql-third-transaction) · [בלוג 1](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/3 | Medium | סוג הרכב הנפוץ | `rides`, `vehicles` | B | ride_id   /  user_id   /  vehicle_type_id   /  start_time   /  end_time   /  cancelled; type_id   /  vehicle_type | [בלוג 4](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/4 | Medium | שיעור המרה | `ad_clicks`, `ride_bookings` | B | click_id   /  user_id   /  ad_id   /  click_date; booking_id   /  user_id   /  booking_date | [בלוג 6](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/5 | Medium | דירוג נהג לפי עיר | `rides`, `ride_ratings` | B | ride_id   /  driver_id   /  city   /  fare_amount; ride_id   /  rating | [בלוג 8](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/6 | Medium-Hard | 2nd Ride Delay | `users`, `rides` | B | user_id   /  registration_date; ride_id   /  user_id   /  ride_date | [DataLemur](https://datalemur.com/questions/2nd-ride-delay) · [בלוג 2](https://datalemur.com/blog/uber-sql-interview-questions) |
| Uber/7 | Hard | תכנון מאגר נסיעות | `users`, `drivers`, `vehicles`, `rides` | X | אין סכמת קלט נדרשת: זוהי שאלת עיצוב מסד נתונים; הישויות הן הצעה בלבד ולא טבלאות להתקנה. | [בלוג 10](https://datalemur.com/blog/uber-sql-interview-questions) · [עדות בדיקה חוזרת](https://datalemur.com/blog/uber-sql-interview-questions) |

### UnitedHealth (4)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E50 | Easy | Patient Support Analysis (Part 1) | `callers` | E | callers: policy_holder_id:INT64, case_id:STRING, call_category:STRING, call_date:TIMESTAMP, call_duration_secs:INT64 | [DataLemur](https://datalemur.com/questions/frequent-callers) |
| UnitedHealth/2 | Medium | Patient Support Analysis (Part 2) | `callers` | D | policy_holder_id:integer, case_id:varchar, call_category:varchar, call_date:timestamp, call_duration_secs:integer | [DataLemur](https://datalemur.com/questions/uncategorized-calls-percentage) |
| UnitedHealth/3 | Hard | Patient Support Analysis (Part 3) | `callers` | D | policy_holder_id:integer, case_id:varchar, call_category:varchar, call_date:timestamp, call_duration_secs:integer | [DataLemur](https://datalemur.com/questions/patient-call-history) |
| UnitedHealth/4 | Hard | Patient Support Analysis (Part 4) | `callers` | D | policy_holder_id:integer, case_id:varchar, call_category:varchar, call_date:timestamp, call_duration_secs:integer | [DataLemur](https://datalemur.com/questions/long-calls-growth) |

### Verizon (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Verizon/1 | Medium | International Call Percentage | `phone_calls`, `phone_info` | D | caller_id:integer, receiver_id:integer, call_time:timestamp; caller_id:integer, country_id:integer, network:integer, phone_number:string | [DataLemur](https://datalemur.com/questions/international-call-percentage) |

### Visa (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E39 | Easy | ApplePay Volume | `transactions` | E | transactions: merchant_id:INT64, transaction_amount:INT64, payment_method:STRING | [DataLemur](https://datalemur.com/questions/apple-pay-volume) · [בלוג 1](https://datalemur.com/blog/visa-sql-interview-questions) |
| Visa/2 | Hard | Monthly Merchant Balance | `merchant_transactions` | A | merchant_tx: transaction_id INT, type VARCHAR, amount DECIMAL, transaction_date DATETIME | [DataLemur](https://datalemur.com/questions/sql-monthly-merchant-balance) · [עדות נוספת](https://beginnersblog.org/10-top-sql-interview-questions-in-faang-other-companies-with-dataset-and-answer/) |

### Walmart (2)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Walmart/1 | Medium | Histogram of Users and Purchases | `purchases` | D | product_id:integer, user_id:integer, spend:decimal, transaction_date:timestamp | [DataLemur](https://datalemur.com/questions/histogram-users-purchases) |
| Walmart/2 | Medium | Frequently Purchased Pairs | `purchases`, `products` | A | transactions: transaction_id, product_id; product table is mentioned but no additional columns verified | [DataLemur](https://datalemur.com/questions/frequently-purchased-pairs) · [עדות בדיקה חוזרת](https://github.com/ggeerraarrdd/sql-everyday/blob/HEAD/solutions/037_frequently_purchased_pairs.md) |

### Wayfair (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Wayfair/1 | Medium | Y-on-Y Growth Rate | `transactions` | D | transaction_id:integer, product_id:integer, spend:decimal, transaction_date:datetime | [DataLemur](https://datalemur.com/questions/yoy-growth-rate) |

### Wix (6)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E12 | Easy | משתמשים לפי דומיין | `customers` | E | customers: customer_id:INT64, first_name:STRING, last_name:STRING, email:STRING | [בלוג 6](https://datalemur.com/blog/wix-sql-interview-questions) |
| E40 | Easy | ממוצע דירוג מוצר לפי חודש | `reviews` | E | reviews: review_id:INT64, user_id:INT64, review_date:DATE, product_id:INT64, rating:INT64 | [בלוג 1](https://datalemur.com/blog/wix-sql-interview-questions) |
| Wix/3 | Medium | שיעור הקלקה במודעות | `ad_clicks`, `cart_additions` | B | click_id   /  user_id   /  click_date   /  ad_id; addition_id   /  user_id   /  addition_date   /  product_id | [בלוג 2](https://datalemur.com/blog/wix-sql-interview-questions) |
| Wix/4 | Medium | שיא הביקורים היומי לפי תבנית | `template_visits`, `templates` | B | visit_id   /  user_id   /  visit_date   /  template_id   /  visits; template_id   /  template_name | [בלוג 4](https://datalemur.com/blog/wix-sql-interview-questions) |
| Wix/5 | Medium | חמשת הלקוחות המובילים | `customers`, `purchases` | B | customer_id   /  name   /  date_registered; purchase_id   /  customer_id   /  amount   /  purchase_date | [בלוג 8](https://datalemur.com/blog/wix-sql-interview-questions) |
| Wix/6 | Medium | הכנסות והנחות | `purchase_items` | B | purchase_id   /  product_id   /  price   /  fixed_discount   /  percentage_discount | [בלוג 9](https://datalemur.com/blog/wix-sql-interview-questions) |

### Yelp (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E51 | Easy | Top Rated Businesses | `reviews` | E | reviews: business_id:INT64, review_id:INT64, review_stars:INT64, review_date:TIMESTAMP | [DataLemur](https://datalemur.com/questions/sql-top-businesses) · [בלוג 1](https://datalemur.com/blog/yelp-sql-interview-questions) |

### Zillow (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Zillow/1 | Medium | Cities With the Most Expensive Homes | `homes` | B | zillow_transactions: id INT, state VARCHAR, city VARCHAR, street_address VARCHAR, mkt_price INT | [StrataScratch 3](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [עדות בדיקה חוזרת](https://www.stratascratch.com/blog/assignment-solutions-basic-sql-2) |

### Zomato (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| Zomato/1 | Medium | Swapped Food Delivery | `orders` | D | order_id:integer, item:string | [DataLemur](https://datalemur.com/questions/sql-swapped-food-delivery) |

### eBay (1)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E21 | Easy | Highest Number of Products | `transactions` | E | transactions: transaction_id:INT64, product_id:INT64, user_id:INT64, spend:NUMERIC | [DataLemur](https://datalemur.com/questions/sql-highest-products) · [בלוג 1](https://datalemur.com/blog/ebay-sql-interview-questions) |

### monday.com (7)

| מזהה | רמה | שאלה | טבלאות מוצעות | מצב | עדות עמודות הקלט | מקורות |
|---|---|---|---|---|---|---|
| E07 | Easy | איתור פרטי לקוח | `customers` | E | customers: customer_id:INT64, first_name:STRING, last_name:STRING, email:STRING, company_name:STRING | [בלוג 8](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/2 | Medium | יחס משתמשים פעילים ללא פעילים | `workspaces`, `users`, `workspace_memberships` | B | workspace_id   /  workspace_name; user_id   /  user_name; workspace_id   /  user_id   /  last_action_date | [בלוג 2](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/3 | Medium | המרות מהקלקות | `product_views`, `cart_additions` | B | view_id   /  user_id   /  view_date   /  product_id; cart_id   /  user_id   /  add_date   /  product_id | [בלוג 4](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/4 | Medium | זמן עבודה על פרויקטים לפי צוות | `projects`, `teams` | B | project_id   /  team_id   /  time_spent_hours; team_id   /  team_name | [בלוג 6](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/5 | Medium | הוצאות לקוח לפי פרויקט | `customers`, `projects` | B | customer_id   /  customer_name   /  company_name; project_id   /  customer_id   /  project_name   /  money_spent | [בלוג 9](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/6 | Medium | נתוני זמן בפרויקט | `project_time_logs` | B | log_id   /  project_id   /  user_id   /  log_date   /  hours_worked | [בלוג 11](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| monday.com/7 | Hard | משתמשים מובילים | `users`, `projects` | B | users: id, name, sign_up_date, location; projects: id, creator_id, project_name, creation_date (source example names; not yet normalized) | [בלוג 1](https://datalemur.com/blog/monday-com-sql-interview-questions) · [עדות בדיקה חוזרת](https://datalemur.com/blog/monday-com-sql-interview-questions) |

## אינדקס שימוש חוזר (מועמד בלבד)

| חברה / ישות | שאלות | מצב מקורות |
|---|---|---|
| Accenture/projects | E13, E14 | E, E |
| Alibaba/items_per_order | E41, Alibaba/2, Alibaba/3 | E, D, A |
| Amazon/transactions | E16, Amazon/4 | E, D |
| Bloomberg/stock_prices | Bloomberg/1, Bloomberg/2, Bloomberg/3 | D, G, A |
| Booking.com/customers | E01, Booking.com/4, Booking.com/6 | E, B, B |
| Booking.com/bookings | Booking.com/3, Booking.com/4, Booking.com/6 | B, B, B |
| Booking.com/hotels | Booking.com/3, Booking.com/6 | B, B |
| CVS Health/pharmacy_sales | E02, E19, E20, CVS Health/4 | E, E, E, A |
| Etsy/transactions | Etsy/1, Etsy/2 | A, A |
| FAANG/employees | E22, E42, FAANG/3 | E, E, D |
| Facebook/friendships | Facebook/8, Facebook/9 | A, A |
| Intuit/tax_filings | E25, Intuit/2 | E, D |
| JPMorgan/monthly_cards_issued | E26, JPMorgan/2 | E, D |
| LinkedIn/personal_profiles | E28, LinkedIn/6, LinkedIn/7 | E, B, A |
| LinkedIn/company_pages | E28, LinkedIn/7 | E, A |
| Oracle/deals | E46, Oracle/2 | E, A |
| Payoneer/customers | E08, Payoneer/5, Payoneer/6 | E, G, B |
| Payoneer/transactions | Payoneer/3, Payoneer/4, Payoneer/5, Payoneer/6 | B, B, G, B |
| Playtika/games | Playtika/2, Playtika/5 | B, B |
| Playtika/game_purchases | Playtika/2, Playtika/4, Playtika/6 | B, B, B |
| Snowflake/marketing_touches | E47, Snowflake/2 | E, D |
| TikTok/users | E38, TikTok/3, TikTok/4 | E, B, B |
| TikTok/videos | E38, TikTok/3, TikTok/4, TikTok/5 | E, B, B, B |
| TikTok/emails | E48, TikTok/7 | E, D |
| TikTok/texts | E48, TikTok/7 | E, D |
| Uber/users | E11, Uber/6 | E, B |
| Uber/rides | Uber/3, Uber/5, Uber/6 | B, B, B |
| UnitedHealth/callers | E50, UnitedHealth/2, UnitedHealth/3, UnitedHealth/4 | E, D, D, D |
| Walmart/purchases | Walmart/1, Walmart/2 | D, A |
| Wix/customers | E12, Wix/5 | E, B |
| monday.com/customers | E07, monday.com/5 | E, B |
| monday.com/users | monday.com/2, monday.com/7 | B, B |
| monday.com/projects | monday.com/4, monday.com/5, monday.com/7 | B, B, B |

## פערים ללא עמודות מאומתות מספיק (2)

- Bloomberg/2 — FAANG Stock Monthly Change (Part 2)
- Payoneer/5 — לקוחות לפי עסקאות ומצב חשבון

## ביקורת חוזרת — 2027-01-01

נבדקו 16 רשומות G. ל-13 אותרו ראיות קלט חדשות (חלקן ממקורות משניים או עמודות שנצפו בשאילתות ציבוריות, לא DDL מלא); 2 נותרו G, ואחת (Uber/7) סווגה X — תכנון מסד, לא תרגיל שאילתה. לא שונה סדר או הוחלפה שאלה. הראיות אינן אישור מוכנות להתקנה.

## שערי קבלה לסקריפט התקנה יחיד

1. לסגור G לפני הפיכת השאלות לתרגילי קוד פעילים באמצעות מקור תואם ונגיש או החלטת משתמש מפורשת על שאלה חלופית סינתטית. אין להמציא סכמה של שאלה נעולה ולתאר אותה כמקור.
2. לכל שאלה: לאמת עמודות קלט, גרעין, מפתחות, הגדרות זמן, טיפוסים ותנאים; לקבע טבלאות בסיס ומיפויי alias/view בהינתן צורך. לאמת גם מקורות A/B חלקיים.
3. לפתח נתוני בדיקה משותפים לכל טבלה עם תרחישי קצה, תוצאות צפויות נפרדות לכל שאלה, ובדיקות הישרדות לשאלות שנפתרו. למנוע רמזים בסכמה.
4. לייצר סקריפט BigQuery אחד לכל החברות והרמות, בסביבת בדיקה לא הרסנית. להריץ בדיקות COUNT, טיפוסים, מפתחות, קשרים ותוצאות צפויות. רק אחרי כן להחליף את ה-setup הפעיל ולעדכן הפניות בשאלות, ללא שינוי סדר.

**סטטוס:** מיפוי תכנוני וביקורת חוזרת נשמרו; נותרו שני פערי מקור, לצד אימות סכמות ונתוני בדיקה לרמות שאינן Easy. הסקריפט המאוחד לא נוצר ולא הורץ. אין שינוי ב-setup הפעיל או בתור התרגול.
