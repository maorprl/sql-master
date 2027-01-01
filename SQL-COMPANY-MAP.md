# מפת תרגול SQL לפי חברה

**נקודת פתיחה חדשה · 0 מתוך 172** · כל התרגילים פתוחים לתרגול מחדש. החימום אינו משפיע על הסדר. השלב הראשון הוא Easy לפי סדר התרגול החדש.

המפה כוללת את 100 הרשומות שהופיעו ב[מאגר SQL של DataLemur](https://datalemur.com/sql-interview-questions), 62 תרגילים נוספים ממאמרי חברות ו־10 ממקורות אחרים. אלה משימות לתרגול, כולל משימות מרובות סעיפים. שאלות תאוריה הושמטו. גרסאות מקבילות שזוהו קושרו באותה שורה, למשל שאלה 2 במאמר של Taboola מופיעה תחת FAANG. תרחישים דומים עם נתונים שונים נשארו בנפרד.

## איך לבחור תרגיל

מתקדמים לפי רמת קושי בכל המאגר. בתוך Easy מתקדמים לפי רצף פדגוגי של מיומנויות ושילובן, לא לפי סדר אלפביתי של החברות. הרצף המחייב נמצא בתור התרגול; מפת החברות נשארת כלי מיפוי ומעקב. לשלב Easy קיים [סדר תרגול מאומת](company-practice/EASY-QUEUE.md) ו[דוח ביקורת מקצועית](company-practice/EASY-REVIEW.md) הכולל רמזים לדפוסים. בעמודת הסדר מופיעה הערכת הקושי שלנו אם קיימת, ובשאר המקרים דירוג המקור. מקף מציין שאין דירוג נפרד. ההערכה ראשונית ומתחשבת בזיהוי הדרישה ובתלות בין שלבי החישוב. Easy מתאים למשימה ישירה, Medium לדפוס מתקדם או לכמה פעולות תלויות, Medium-Hard לשילוב דפוסים ו־Hard לתכנון רב־שלבי.

**מקורות עלולים לחשוף פתרונות.** לתרגול עצמאי בוחרים את המיקום הבא בתור התרגול; חברה ומספר מקומי מזהים את הרשומה במפה. המספר מתאר את הסדר בחברה בלבד. מספר ליד קישור לבלוג מציין את השאלה במאמר.

| זמינות | כמות | מה נמצא |
|---|---:|---|
| באתר | 53 | תרגול באתר ללא סימון Premium. לא נבדקה הגשה |
| דוגמה | 78 | מקור ציבורי עם דוגמת נתונים, לעיתים חלופה לשאלה בתשלום |
| נוסח | 15 | נוסח או תיאור זמין. ייתכן שיידרשו נתוני תרגול עצמאיים |
| בדיקה | 0 | קישור במאגר שלא נפתח בבדיקה |
| Premium | 26 | גישה בתשלום במאגר. לא אומתה כאן חלופה עם נתונים או נוסח |

שיוך לחברה משקף את פרסום האתר. DataLemur ו־StrataScratch הם מאגרי תרגול. מאמרי החברות ו־SQLQuokka כוללים גם תרחישים שנבנו בסגנון החברה. Swiggy מבוסס על דיווח מחבר ב־Medium. אין כאן אישור עצמאי ששאלה נשאלה בראיון. קישור חלופי אינו מבטיח זהות לנתוני המקור.

## מפתח חברות

54 חברות וקבוצת FAANG כללית. עמודת ״עם נתונים״ סופרת את הסימונים ״באתר״ ו״דוגמה״.

| חברה | Easy | Medium | Medium-Hard | Hard | סה״כ | עם נתונים |
|---|---:|---:|---:|---:|---:|---:|
| [Accenture](#co-accenture) | 2 | 3 | 1 | 1 | 7 | 6 |
| [Adobe](#co-adobe) | 0 | 1 | 0 | 0 | 1 | 0 |
| [Airbnb](#co-airbnb) | 0 | 1 | 0 | 2 | 3 | 0 |
| [Alibaba](#co-alibaba) | 1 | 1 | 0 | 1 | 3 | 2 |
| [Amazon](#co-amazon) | 2 | 3 | 1 | 3 | 9 | 7 |
| [Apple](#co-apple) | 1 | 0 | 0 | 1 | 2 | 1 |
| [Bloomberg](#co-bloomberg) | 0 | 2 | 0 | 1 | 3 | 1 |
| [Booking.com](#co-booking-com) | 2 | 3 | 0 | 1 | 6 | 6 |
| [CVS Health](#co-cvs-health) | 3 | 1 | 0 | 0 | 4 | 3 |
| [Credit Karma](#co-credit-karma) | 0 | 1 | 0 | 0 | 1 | 0 |
| [DoorDash](#co-doordash) | 0 | 0 | 0 | 1 | 1 | 0 |
| [Etsy](#co-etsy) | 0 | 1 | 0 | 1 | 2 | 0 |
| [FAANG](#co-faang) | 2 | 1 | 0 | 0 | 3 | 3 |
| [Facebook](#co-facebook) | 3 | 3 | 0 | 4 | 10 | 6 |
| [Google](#co-google) | 2 | 7 | 1 | 2 | 12 | 9 |
| [IBM](#co-ibm) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Intuit](#co-intuit) | 1 | 0 | 0 | 1 | 2 | 2 |
| [JPMorgan](#co-jpmorgan) | 1 | 1 | 0 | 0 | 2 | 2 |
| [LinkedIn](#co-linkedin) | 4 | 3 | 0 | 0 | 7 | 6 |
| [Lyft](#co-lyft) | 0 | 1 | 0 | 0 | 1 | 0 |
| [McKinsey](#co-mckinsey) | 0 | 0 | 0 | 1 | 1 | 1 |
| [Microsoft](#co-microsoft) | 3 | 4 | 1 | 1 | 9 | 8 |
| [NVIDIA](#co-nvidia) | 1 | 0 | 0 | 0 | 1 | 1 |
| [NY Times](#co-ny-times) | 1 | 0 | 0 | 0 | 1 | 1 |
| [Netflix](#co-netflix) | 0 | 1 | 0 | 0 | 1 | 0 |
| [Oracle](#co-oracle) | 1 | 1 | 0 | 0 | 2 | 1 |
| [PayPal](#co-paypal) | 1 | 1 | 0 | 0 | 2 | 1 |
| [Payoneer](#co-payoneer) | 1 | 5 | 0 | 0 | 6 | 6 |
| [Pinterest](#co-pinterest) | 0 | 0 | 0 | 1 | 1 | 0 |
| [Playtika](#co-playtika) | 1 | 5 | 0 | 0 | 6 | 6 |
| [Postmates](#co-postmates) | 1 | 0 | 0 | 0 | 1 | 1 |
| [Robinhood](#co-robinhood) | 1 | 0 | 0 | 0 | 1 | 1 |
| [Salesforce](#co-salesforce) | 0 | 1 | 0 | 0 | 1 | 0 |
| [Shopify](#co-shopify) | 1 | 3 | 0 | 0 | 4 | 1 |
| [Snapchat](#co-snapchat) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Snowflake](#co-snowflake) | 1 | 0 | 0 | 1 | 2 | 2 |
| [Spotify](#co-spotify) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Stripe](#co-stripe) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Swiggy](#co-swiggy) | 0 | 0 | 1 | 0 | 1 | 0 |
| [Taboola](#co-taboola) | 2 | 2 | 0 | 0 | 4 | 4 |
| [Tesla](#co-tesla) | 1 | 0 | 0 | 0 | 1 | 1 |
| [TikTok](#co-tiktok) | 2 | 4 | 1 | 0 | 7 | 7 |
| [Twitter](#co-twitter) | 1 | 2 | 0 | 0 | 3 | 2 |
| [Uber](#co-uber) | 1 | 4 | 1 | 1 | 7 | 6 |
| [UnitedHealth](#co-unitedhealth) | 1 | 1 | 0 | 2 | 4 | 4 |
| [Verizon](#co-verizon) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Visa](#co-visa) | 1 | 0 | 0 | 1 | 2 | 1 |
| [Walmart](#co-walmart) | 0 | 2 | 0 | 0 | 2 | 1 |
| [Wayfair](#co-wayfair) | 0 | 1 | 0 | 0 | 1 | 1 |
| [Wix](#co-wix) | 2 | 4 | 0 | 0 | 6 | 6 |
| [Yelp](#co-yelp) | 1 | 0 | 0 | 0 | 1 | 1 |
| [Zillow](#co-zillow) | 0 | 1 | 0 | 0 | 1 | 0 |
| [Zomato](#co-zomato) | 0 | 1 | 0 | 0 | 1 | 1 |
| [eBay](#co-ebay) | 1 | 0 | 0 | 0 | 1 | 1 |
| [monday.com](#co-monday-com) | 1 | 5 | 0 | 1 | 7 | 6 |
| **סה״כ** | 51 | 86 | 7 | 28 | 172 | 131 |

## חברות להמשך איתור

AppsFlyer · Similarweb · Riskified · Outbrain · Moon Active · Fiverr · Lightricks · ironSource · Wolt

עדיין אין במפה שאלה קונקרטית עם דרישה עסקית ברורה לחברות אלה. דיווח על מבחן SQL בלבד אינו נספר כשאלה.

<a id="co-accenture"></a>

## Accenture

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | משך פרויקט ממוצע | Easy | — | Easy | דוגמה | [בלוג 4](https://datalemur.com/blog/accenture-sql-interview-questions) |
| 2 | עלות ממוצעת של פרויקט לפי שנה | Easy | — | Easy | דוגמה | [בלוג 8](https://datalemur.com/blog/accenture-sql-interview-questions) |
| 3 | Subject Matter Experts | Medium | Easy | Medium | דוגמה | [DataLemur](https://datalemur.com/questions/subject-matter-experts) · [בלוג 1](https://datalemur.com/blog/accenture-sql-interview-questions) |
| 4 | המרות מהקלקות | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/accenture-sql-interview-questions) |
| 5 | Compensation Outliers | Medium | Medium | Medium | נוסח | [DataLemur](https://datalemur.com/questions/compensation-outliers) · [חלופה](https://medium.com/@Mr.DataScientist/daily-sql-4-b1521d3d0338) |
| 6 | Fill Missing Client Data | Medium-Hard | Medium | Medium-Hard | דוגמה | [DataLemur](https://datalemur.com/questions/fill-missing-product) · [בלוג 2](https://datalemur.com/blog/accenture-sql-interview-questions) |
| 7 | Uniquely Staffed Consultants | Hard | Hard | Hard | דוגמה | [DataLemur](https://datalemur.com/questions/uniquely-staffed-consultants) · [חלופה](https://beginnersblog.org/10-top-sql-interview-questions-in-faang-other-companies-with-dataset-and-answer/) |

<a id="co-adobe"></a>

## Adobe

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Photoshop Revenue Analysis | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/photoshop-revenue-analysis) |

<a id="co-airbnb"></a>

## Airbnb

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Booking Referral Source | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/booking-referral-source) |
| 2 | Average Vacant Days | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/average-vacant-days) |
| 3 | Matching Rental Amenities | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/matching-rental-amenities) |

<a id="co-alibaba"></a>

## Alibaba

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Compressed Mean | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mean) |
| 2 | Compressed Mode | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mode) |
| 3 | Compressed Median | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/alibaba-compressed-median) |

<a id="co-amazon"></a>

## Amazon

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Average Review Ratings | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-avg-review-ratings) |
| 2 | Most Expensive Purchase | Easy | Easy | Easy | נוסח | [DataLemur](https://datalemur.com/questions/most-expensive-purchase) · [חלופה](https://www.linkedin.com/posts/rahul-kumar-9ab213157_amazon-sql-interview-question-datalemur-activity-7127343778092204032-Trx9) |
| 3 | Best-Selling Product | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/best-selling-products) |
| 4 | User Shopping Sprees | Medium | Medium | Medium | באתר | [DataLemur](https://datalemur.com/questions/amazon-shopping-spree) |
| 5 | Cumulative Purchases by Product Type | Medium | Medium | Medium | נוסח | [DataLemur](https://datalemur.com/questions/sql-purchasing-activity) · [חלופה](https://medium.com/%40jiheechoo01_38899/datalemur-amazon-sql-cumulative-purchases-by-product-type-medium-6a1756199637) |
| 6 | Highest-Grossing Items | Medium-Hard | Medium | Medium-Hard | באתר | [DataLemur](https://datalemur.com/questions/sql-highest-grossing) |
| 7 | Maximize Prime Item Inventory | Hard | Hard | Hard | באתר | [DataLemur](https://datalemur.com/questions/prime-warehouse-storage) |
| 8 | Server Utilization Time | Hard | Hard | Hard | באתר | [DataLemur](https://datalemur.com/questions/total-utilization-time) |
| 9 | Amazon Orders — משימה מרובת חלקים | Hard | — | Hard | דוגמה | [בלוג 6](https://datalemur.com/blog/amazon-sql-interview-questions) |

<a id="co-apple"></a>

## Apple

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Trade In Payouts | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/trade-in-payouts) · [בלוג 1](https://datalemur.com/blog/apple-sql-interview-questions) |
| 2 | Follow-Up Airpod Percentage | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/follow-up-airpod-percentage) |

<a id="co-bloomberg"></a>

## Bloomberg

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | FAANG Stock Min-Max (Part 1) | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-min-max-1) |
| 2 | FAANG Stock Monthly Change (Part 2) | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-monthly-change) |
| 3 | FAANG Underperforming Stocks (Part 3) | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/sql-bloomberg-underperforming-stocks) |

<a id="co-booking-com"></a>

## Booking.com

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | חיפוש ברשומות לקוחות | Easy | — | Easy | דוגמה | [בלוג 9](https://datalemur.com/blog/booking-sql-interview-questions) |
| 2 | ממוצע דירוג מלון לפי חודש | Easy | — | Easy | דוגמה | [בלוג 2](https://datalemur.com/blog/booking-sql-interview-questions) |
| 3 | לקוחות VIP | Medium | — | Medium | דוגמה | [בלוג 1](https://datalemur.com/blog/booking-sql-interview-questions) |
| 4 | לקוחות שהזמינו בחודש האחרון | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/booking-sql-interview-questions) |
| 5 | שיעור הקלקה בקמפיין | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/booking-sql-interview-questions) |
| 6 | תכנון מאגר הזמנות ותשאול | Hard | — | Hard | דוגמה | [בלוג 4](https://datalemur.com/blog/booking-sql-interview-questions) |

<a id="co-cvs-health"></a>

## CVS Health

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Pharmacy Analytics (Part 1) | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/top-profitable-drugs) |
| 2 | Pharmacy Analytics (Part 2) | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/non-profitable-drugs) |
| 3 | Pharmacy Analytics (Part 3) | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/total-drugs-sales) |
| 4 | Pharmacy Analytics (Part 4) | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/top-drugs-sold) |

<a id="co-credit-karma"></a>

## Credit Karma

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Submission Types | Medium | Easy | Medium | נוסח | [StrataScratch 2](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-doordash"></a>

## DoorDash

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Bad Delivery Rate | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/sql-bad-experience) |

<a id="co-etsy"></a>

## Etsy

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | First Transaction | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/sql-first-transaction) |
| 2 | Same Week Purchases | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/same-week-purchases) |

<a id="co-faang"></a>

## FAANG

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Well Paid Employees | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-well-paid-employees) |
| 2 | Second Highest Salary | Easy | Medium | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-second-highest-salary) |
| 3 | Top Three Salaries | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/sql-top-three-salaries) · [Taboola 2](https://datalemur.com/blog/taboola-sql-interview-questions) |

<a id="co-facebook"></a>

## Facebook

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Page With No Likes | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-page-with-no-likes) |
| 2 | Average Post Hiatus (Part 1) | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-average-post-hiatus-1) |
| 3 | App Click-through Rate (CTR) | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/click-through-rate) |
| 4 | Active User Retention | Medium | Hard | Medium | באתר | [DataLemur](https://datalemur.com/questions/user-retention) |
| 5 | Advertiser Status | Medium | Hard | Medium | באתר | [DataLemur](https://datalemur.com/questions/updated-status) |
| 6 | Email Table Transformation | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/email-table-transformation) |
| 7 | Reactivated Users | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/reactivated-users) |
| 8 | Page Recommendation | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/page-recommendation) |
| 9 | Event Friends Recommendation | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/event-friends-rec) |
| 10 | Weekly Churn Rates | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/first-month-retention) |

<a id="co-google"></a>

## Google

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | איתור מודעות | Easy | — | Easy | דוגמה | [בלוג 6](https://datalemur.com/blog/google-sql-interview-questions) |
| 2 | Ad Campaign ROAS | Easy | Easy | Easy | נוסח | [DataLemur](https://datalemur.com/questions/ad-campaign-roas) · [חלופה](https://i-sammy.medium.com/ad-campaign-roas-sql-questions-asked-by-google-31b8ceb1c57f) |
| 3 | Odd and Even Measurements | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/odd-even-measurements) |
| 4 | Google Maps Flagged UGC | Medium | Medium | Medium | דוגמה | [DataLemur](https://datalemur.com/questions/off-topic-maps-ugc) · [בלוג 3](https://datalemur.com/blog/google-sql-interview-questions) |
| 5 | קטגוריית החיפוש המובילה | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/google-sql-interview-questions) |
| 6 | הקלקות והמרות | Medium | — | Medium | דוגמה | [בלוג 10](https://datalemur.com/blog/google-sql-interview-questions) |
| 7 | עלות קליק לפי קבוצת מודעות | Medium | — | Medium | דוגמה | [בלוג 11](https://datalemur.com/blog/google-sql-interview-questions) |
| 8 | רכישות באפליקציות Android | Medium | — | Medium | דוגמה | [בלוג 13](https://datalemur.com/blog/google-sql-interview-questions) |
| 9 | Invalid Search Results | Medium | Medium | Medium | נוסח | [DataLemur](https://datalemur.com/questions/invalid-search-pct) · [חלופה](https://medium.com/@mp5718/invalid-search-results-on-google-6015dab2f08f) |
| 10 | Consulting Bench Time | Medium-Hard | Medium | Medium-Hard | נוסח | [DataLemur](https://datalemur.com/questions/consulting-bench-time) · [חלופה](https://medium.com/@mp5718/google-wants-to-know-consulting-bench-time-81f62ff836b3) |
| 11 | Median Google Search Frequency | Hard | Hard | Hard | באתר | [DataLemur](https://datalemur.com/questions/median-search-freq) |
| 12 | Senior Managers | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/senior-managers-reportees) |

<a id="co-ibm"></a>

## IBM

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | IBM db2 Product Analytics | Medium | Easy | Medium | באתר | [DataLemur](https://datalemur.com/questions/sql-ibm-db2-product-analytics) |

<a id="co-intuit"></a>

## Intuit

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | QuickBooks vs TurboTax | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/quickbooks-vs-turbotax) · [בלוג 1](https://datalemur.com/blog/intuit-sql-interview-questions) |
| 2 | Consecutive Filing Years | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/consecutive-filing-years) |

<a id="co-jpmorgan"></a>

## JPMorgan

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Cards Issued Difference | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/cards-issued-difference) |
| 2 | Card Launch Success | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/card-launch-success) |

<a id="co-linkedin"></a>

## LinkedIn

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | פרופילים לפי כישורים | Easy | — | Easy | דוגמה | [בלוג 8](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| 2 | Data Science Skills | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/matching-skills) |
| 3 | LinkedIn Power Creators (Part 1) | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/linkedin-power-creators) · [בלוג 2](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| 4 | Duplicate Job Listings | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/duplicate-job-listings) |
| 5 | מועמדויות בחודש | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| 6 | מספר קשרים ממוצע | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| 7 | LinkedIn Power Creators (Part 2) | Medium | Medium | Medium | נוסח | [DataLemur](https://datalemur.com/questions/linkedin-power-creators-part2) · [חלופה](https://in.linkedin.com/posts/vinitpoojari_linkedin-power-creators-part-2-activity-7013025649552420864-moA1) |

<a id="co-lyft"></a>

## Lyft

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Distances Traveled | Medium | Medium | Medium | נוסח | [StrataScratch 4](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-mckinsey"></a>

## McKinsey

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | 3-Topping Pizzas | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/pizzas-topping-cost) |

<a id="co-microsoft"></a>

## Microsoft

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | לקוחות לניתוח מכירות | Easy | — | Easy | דוגמה | [בלוג 6](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| 2 | סינון עובדים לפי תיאור תפקיד | Easy | — | Easy | דוגמה | [בלוג 9](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| 3 | Teams Power Users | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/teams-power-users) |
| 4 | Supercloud Customer | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/supercloud-customer) |
| 5 | תדירות רכישת תוכנה | Medium | — | Medium | דוגמה | [בלוג 1](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| 6 | הקלקות והמרות | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| 7 | Spare Server Capacity | Medium | Easy | Medium | נוסח | [DataLemur](https://datalemur.com/questions/sql-spare-server-capacity) · [חלופה](https://www.scribd.com/document/911371392/SQL-Interview-Questions-for-Data-Analysts-1) |
| 8 | Mean, Median, Mode | Medium-Hard | Medium | Medium-Hard | דוגמה | [DataLemur](https://datalemur.com/questions/mean-median-mode) · [בלוג 2](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| 9 | תכנון מאגר לייצור חומרה | Hard | — | Hard | דוגמה | [בלוג 4](https://datalemur.com/blog/microsoft-sql-interview-questions) |

<a id="co-nvidia"></a>

## NVIDIA

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Product Line Revenue | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/revenue-by-product-line) · [בלוג 1](https://datalemur.com/blog/nvidia-sql-interview-questions) |

<a id="co-ny-times"></a>

## NY Times

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Laptop vs. Mobile Viewership | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/laptop-mobile-viewership) |

<a id="co-netflix"></a>

## Netflix

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Oscar Wins | Medium | Medium | Medium | נוסח | [StrataScratch 10](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-oracle"></a>

## Oracle

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Who Made Quota? | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/oracle-sales-quota) · [בלוג 1](https://datalemur.com/blog/oracle-sql-interview-questions) |
| 2 | Sales Team Compensation | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/sales-team-compensation) |

<a id="co-paypal"></a>

## PayPal

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Final Account Balance | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/final-account-balance) |
| 2 | Unique Money Transfer Relationships | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/money-transfer-relationships) |

<a id="co-payoneer"></a>

## Payoneer

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | לקוחות לפי דומיין | Easy | — | Easy | דוגמה | [בלוג 8](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| 2 | זמן טעינה יומי והשוואה ליום הקודם | Medium | — | Medium | דוגמה | [בלוג 2](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| 3 | משתמשים מובילים בעסקאות | Medium | — | Medium | דוגמה | [בלוג 1](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| 4 | ניתוח עסקאות | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| 5 | לקוחות לפי עסקאות ומצב חשבון | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| 6 | עסקאות לפי לקוח | Medium | — | Medium | דוגמה | [בלוג 9](https://datalemur.com/blog/payoneer-sql-interview-questions) |

<a id="co-pinterest"></a>

## Pinterest

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | User Concurrent Sessions | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/concurrent-user-sessions) |

<a id="co-playtika"></a>

## Playtika

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | ממוצע דירוג משחק לפי חודש | Easy | — | Easy | דוגמה | [בלוג 1](https://datalemur.com/blog/playtika-sql-interview-questions) |
| 2 | רכישות בתוך משחק | Medium | — | Medium | דוגמה | [בלוג 2](https://datalemur.com/blog/playtika-sql-interview-questions) |
| 3 | פעילות לקוחות | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/playtika-sql-interview-questions) |
| 4 | המרות מקמפיינים | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/playtika-sql-interview-questions) |
| 5 | המשחק הפופולרי לפי פעילות יומית | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/playtika-sql-interview-questions) |
| 6 | רכישות אחרונות במשחקים | Medium | — | Medium | דוגמה | [בלוג 9](https://datalemur.com/blog/playtika-sql-interview-questions) |

<a id="co-postmates"></a>

## Postmates

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Customer Average Orders | Easy | Easy | Easy | דוגמה | [StrataScratch 1](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [נתוני דוגמה](https://www.stratascratch.com/blog/advanced-sql-interview-questions-you-must-know-how-to-answer) |

<a id="co-robinhood"></a>

## Robinhood

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Cities With Completed Trades | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/completed-trades) |

<a id="co-salesforce"></a>

## Salesforce

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Average Deal Size (Part 2) | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/sql-average-deal-size-2) |

<a id="co-shopify"></a>

## Shopify

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Inactive 2024 Signups | Easy | Easy | Easy | באתר | [SQLQuokka 1](https://sqlquokka.in/sql-interview-questions/shopify) · [תרגול](https://sqlquokka.in/playground/inactive-2024-signups) |
| 2 | Average Days Between Orders | Medium | Medium | — | Premium | [SQLQuokka 2](https://sqlquokka.in/sql-interview-questions/shopify) |
| 3 | Ordered Purchase Funnel | Medium | Medium | — | Premium | [SQLQuokka 3](https://sqlquokka.in/sql-interview-questions/shopify) |
| 4 | Quarterly Revenue Pivot by Category | Medium | Medium | — | Premium | [SQLQuokka 4](https://sqlquokka.in/sql-interview-questions/shopify) |

<a id="co-snapchat"></a>

## Snapchat

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Sending vs. Opening Snaps | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/time-spent-snaps) |

<a id="co-snowflake"></a>

## Snowflake

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Webinar Popularity | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/snowflake-webinar-popularity) · [בלוג 3](https://datalemur.com/blog/snowflake-sql-interview-questions) |
| 2 | Marketing Touch Streak | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/marketing-touch-streak) |

<a id="co-spotify"></a>

## Spotify

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Spotify Streaming History | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/spotify-streaming-history) |

<a id="co-stripe"></a>

## Stripe

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Repeated Payments | Medium | Hard | Medium | באתר | [DataLemur](https://datalemur.com/questions/repeated-payments) |

<a id="co-swiggy"></a>

## Swiggy

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Supplier Inventory | Medium-Hard | — | Medium-Hard | נוסח | [Medium](https://medium.com/@mail2asimmanna/swiggy-data-analyst-sql-interview-question-74326969f5cc) |

<a id="co-taboola"></a>

## Taboola

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | לקוחות לפי תבנית חיפוש | Easy | — | Easy | דוגמה | [בלוג 8](https://datalemur.com/blog/taboola-sql-interview-questions) |
| 2 | ממוצע קליקים לפריט תוכן | Easy | — | Easy | דוגמה | [בלוג 6](https://datalemur.com/blog/taboola-sql-interview-questions) |
| 3 | קליקים מצטברים למפרסם | Medium | — | Medium | דוגמה | [בלוג 1](https://datalemur.com/blog/taboola-sql-interview-questions) |
| 4 | שיעור הקלקות בקמפיינים | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/taboola-sql-interview-questions) |

<a id="co-tesla"></a>

## Tesla

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Unfinished Parts | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/tesla-unfinished-parts) |

<a id="co-tiktok"></a>

## TikTok

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | משך סרטון ממוצע | Easy | — | Easy | דוגמה | [בלוג 6](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| 2 | Second Day Confirmation | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/second-day-confirmation) |
| 3 | משתמשים פעילים במיוחד | Medium | — | Medium | דוגמה | [בלוג 2](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| 4 | משתמשים ואינטראקציות עם תוכן | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| 5 | אינטראקציות עם סרטונים | Medium | — | Medium | דוגמה | [בלוג 9](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| 6 | מעורבות בסרטונים | Medium | — | Medium | דוגמה | [בלוג 10](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| 7 | Signup Activation Rate | Medium-Hard | Medium | Medium-Hard | באתר | [DataLemur](https://datalemur.com/questions/signup-confirmation-rate) |

<a id="co-twitter"></a>

## Twitter

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Histogram of Tweets | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/sql-histogram-tweets) |
| 2 | Tweets' Rolling Averages | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/rolling-average-tweets) |
| 3 | User Session Activity | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/user-session-activity) |

<a id="co-uber"></a>

## Uber

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | משתמשי Gmail | Easy | — | Easy | דוגמה | [בלוג 9](https://datalemur.com/blog/uber-sql-interview-questions) |
| 2 | User's Third Transaction | Medium | Medium | — | דוגמה | [DataLemur](https://datalemur.com/questions/sql-third-transaction) · [בלוג 1](https://datalemur.com/blog/uber-sql-interview-questions) |
| 3 | סוג הרכב הנפוץ | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/uber-sql-interview-questions) |
| 4 | שיעור המרה | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/uber-sql-interview-questions) |
| 5 | דירוג נהג לפי עיר | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/uber-sql-interview-questions) |
| 6 | 2nd Ride Delay | Medium-Hard | Medium | Medium-Hard | דוגמה | [DataLemur](https://datalemur.com/questions/2nd-ride-delay) · [בלוג 2](https://datalemur.com/blog/uber-sql-interview-questions) |
| 7 | תכנון מאגר נסיעות | Hard | — | Hard | נוסח | [בלוג 10](https://datalemur.com/blog/uber-sql-interview-questions) |

<a id="co-unitedhealth"></a>

## UnitedHealth

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Patient Support Analysis (Part 1) | Easy | Easy | Easy | באתר | [DataLemur](https://datalemur.com/questions/frequent-callers) |
| 2 | Patient Support Analysis (Part 2) | Medium | Medium | Medium | באתר | [DataLemur](https://datalemur.com/questions/uncategorized-calls-percentage) |
| 3 | Patient Support Analysis (Part 3) | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/patient-call-history) |
| 4 | Patient Support Analysis (Part 4) | Hard | Hard | — | באתר | [DataLemur](https://datalemur.com/questions/long-calls-growth) |

<a id="co-verizon"></a>

## Verizon

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | International Call Percentage | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/international-call-percentage) |

<a id="co-visa"></a>

## Visa

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | ApplePay Volume | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/apple-pay-volume) · [בלוג 1](https://datalemur.com/blog/visa-sql-interview-questions) |
| 2 | Monthly Merchant Balance | Hard | Hard | — | Premium | [DataLemur](https://datalemur.com/questions/sql-monthly-merchant-balance) |

<a id="co-walmart"></a>

## Walmart

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Histogram of Users and Purchases | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/histogram-users-purchases) |
| 2 | Frequently Purchased Pairs | Medium | Medium | — | Premium | [DataLemur](https://datalemur.com/questions/frequently-purchased-pairs) |

<a id="co-wayfair"></a>

## Wayfair

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Y-on-Y Growth Rate | Medium | Hard | Medium | באתר | [DataLemur](https://datalemur.com/questions/yoy-growth-rate) |

<a id="co-wix"></a>

## Wix

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | משתמשים לפי דומיין | Easy | — | Easy | דוגמה | [בלוג 6](https://datalemur.com/blog/wix-sql-interview-questions) |
| 2 | ממוצע דירוג מוצר לפי חודש | Easy | — | Easy | דוגמה | [בלוג 1](https://datalemur.com/blog/wix-sql-interview-questions) |
| 3 | שיעור הקלקה במודעות | Medium | — | Medium | דוגמה | [בלוג 2](https://datalemur.com/blog/wix-sql-interview-questions) |
| 4 | שיא הביקורים היומי לפי תבנית | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/wix-sql-interview-questions) |
| 5 | חמשת הלקוחות המובילים | Medium | — | Medium | דוגמה | [בלוג 8](https://datalemur.com/blog/wix-sql-interview-questions) |
| 6 | הכנסות והנחות | Medium | — | Medium | דוגמה | [בלוג 9](https://datalemur.com/blog/wix-sql-interview-questions) |

<a id="co-yelp"></a>

## Yelp

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Top Rated Businesses | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/sql-top-businesses) · [בלוג 1](https://datalemur.com/blog/yelp-sql-interview-questions) |

<a id="co-zillow"></a>

## Zillow

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Cities With the Most Expensive Homes | Medium | Medium | Medium | נוסח | [StrataScratch 3](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-zomato"></a>

## Zomato

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Swapped Food Delivery | Medium | Medium | — | באתר | [DataLemur](https://datalemur.com/questions/sql-swapped-food-delivery) |

<a id="co-ebay"></a>

## eBay

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | Highest Number of Products | Easy | Easy | Easy | דוגמה | [DataLemur](https://datalemur.com/questions/sql-highest-products) · [בלוג 1](https://datalemur.com/blog/ebay-sql-interview-questions) |

<a id="co-monday-com"></a>

## monday.com

| מס׳ | תרגיל | סדר לפי קושי | מקור | הערכה | זמינות | קישור |
|---:|---|---|---|---|---|---|
| 1 | איתור פרטי לקוח | Easy | — | Easy | דוגמה | [בלוג 8](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 2 | יחס משתמשים פעילים ללא פעילים | Medium | — | Medium | דוגמה | [בלוג 2](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 3 | המרות מהקלקות | Medium | — | Medium | דוגמה | [בלוג 4](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 4 | זמן עבודה על פרויקטים לפי צוות | Medium | — | Medium | דוגמה | [בלוג 6](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 5 | הוצאות לקוח לפי פרויקט | Medium | — | Medium | דוגמה | [בלוג 9](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 6 | נתוני זמן בפרויקט | Medium | — | Medium | דוגמה | [בלוג 11](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| 7 | משתמשים מובילים | Hard | — | Hard | נוסח | [בלוג 1](https://datalemur.com/blog/monday-com-sql-interview-questions) |

