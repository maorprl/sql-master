# מפת מיומנויות SQL לפי חברה — 172 תרגילים

[מפת החברות](../SQL-COMPANY-MAP.md) · [מעקב מיומנויות](SKILL-COVERAGE.md) · [סדר Easy](EASY-QUEUE.md)

**אזהרת רמזים:** המסמך חושף את המיומנויות הנדרשות לפי תרגיל; אינו מיועד לקריאה לפני ניסיון עצמאי.

## היקף והגדרות

- 172 רשומות במפת החברות, 54 חברות וקבוצת FAANG כללית. אין כפל של רשומות ואין שינוי בקושי, בסדר התרגול או בתשע המשפחות.
- מיומנות מרכזית אחת בכל רשומה מסווגת, ולצדה מיומנויות משלימות. אין לבלבל בין דפוס מקצועי לבין תחביר מימוש: שימוש אפשרי ב־CTE אינו הוכחה שהוא נדרש. קוד CT מציין צורך בחישוב ביניים או שלבים תלויים מבחינה לוגית, לא חובה להשתמש ב־CTE.
- המיומנויות נפרדות ממשפחות הקורס. שיוך משפחתי ייקבע רק לאחר פתרון ובהתאם לפרוטוקול.
- כל ספירת מיומנויות כוללת אזכורים מרכזיים ומשלימים, פעם אחת לכל תרגיל ומיומנות. לכן סכום העמודות עשוי לעלות על מספר השאלות. כל תרגיל נספר פעם אחת בלבד בהתפלגות **מרכזית**.
- שמות החברות הם שיוך הקטלוג, לא ראיה עצמאית לשאלת ראיון בפועל. קיימת קבוצת FAANG שאינה חברה; תרגיל Shopify/1 משויך כך בקטלוג אבל מופיע בתרחיש בשם Amazon.
- כל תרגילי הסבב במצב טרם התחיל, גם אם תורגלו בסבבי החימום.

| בסיס | כמות | משמעות |
|---|---:|---|
| E | 51 | נוסח תרגול, סכמה ונתונים מוכנים; האימות המקומי מתייחס לגרסת העבודה, לא בהכרח למקור |
| V | 60 | סיווג לפי נוסח ציבורי שנקרא או נוסח שסיפק הלומד; טרם הוכנו ואומתו נתונים בסבב החדש |
| S | 2 | חלופה משנית, זהות למקור לא אומתה |
| P | 57 | סיווג ראשוני על סמך שם/תיאור הקטלוג; לא להסיק דרישות או פתרון מלא |
| ? | 2 | חסר מידע לקביעת מיומנות מרכזית |

גישה Premium היא סטטוס הגישה במפה המקורית; גם כאשר נמצאה חלופה ציבורית, אין טענה לזמינות השאלה המקורית או זהות הנתונים. חלופות חדשות מפורטות בשורות המתאימות.

## מפתח מיומנויות

| קוד | מיומנות |
|---|---|
| A | אגרגציה ישירה |
| T | תאריכים, תקופות ומשך זמן |
| J | חיבור טבלאות והתאמת אוכלוסייה |
| I | יחסים, אחוזים ושיעורים |
| CT | חישוב ביניים / שלבים תלויים |
| M | חישובים אריתמטיים, עיגול ועיצוב |
| D | ייחודיות וכפילויות |
| R | בחירת מובילים בכלל האוכלוסייה |
| C | אגרגציה מותנית |
| W | השוואה בין רשומות עוקבות / מיקום ברצף |
| G | סינון קבוצות לפי מדד |
| B | אגרגציה על אגרגציה / שינוי רמת פירוט |
| F | סינון רשומות לפי תנאים |
| P | בחירת רשומות או דירוג בתוך קבוצות |
| OQ | מיון תוצאות והכרעה בשוויון |
| H | מסלולי משתמש, שימור וקוהורטים |
| X | סינון ועיבוד טקסט |
| L | חלונות זמן, חפיפה ורצפים רציפים |
| N | טיפול בערכים חסרים (NULL) |
| S | סטטיסטיקה והתפלגויות |
| U | התאמת קבוצות, זוגות וקומבינציות |
| V | מדדים מצטברים ונעים |
| ZF | Fan-out ושמירה על רמת פירוט בחיבור |
| K | סיווג לפי כללים |
| O | תכנון סכמות ומידול נתונים |
| Z | איתור ישויות ללא התאמה (Anti-join) |
| Q | השוואה למדד ברמת פירוט אחרת |
| SJ | Self-join והיררכיה |
| Y | שינוי צורת הטבלה (Pivot/Unpivot) |

## התפלגות לפי מיומנות מרכזית בלבד

| מיומנות | E | V | S/P |
|---|---:|---:|---:|
| A — אגרגציה ישירה | 10 | 4 | 3 |
| T — תאריכים, תקופות ומשך זמן | 2 | 0 | 0 |
| J — חיבור טבלאות והתאמת אוכלוסייה | 3 | 3 | 0 |
| I — יחסים, אחוזים ושיעורים | 4 | 10 | 8 |
| CT — חישוב ביניים / שלבים תלויים | 0 | 0 | 0 |
| M — חישובים אריתמטיים, עיגול ועיצוב | 3 | 1 | 3 |
| D — ייחודיות וכפילויות | 0 | 0 | 0 |
| R — בחירת מובילים בכלל האוכלוסייה | 4 | 6 | 4 |
| C — אגרגציה מותנית | 4 | 1 | 0 |
| W — השוואה בין רשומות עוקבות / מיקום ברצף | 0 | 3 | 6 |
| G — סינון קבוצות לפי מדד | 1 | 6 | 2 |
| B — אגרגציה על אגרגציה / שינוי רמת פירוט | 3 | 7 | 0 |
| F — סינון רשומות לפי תנאים | 2 | 0 | 0 |
| P — בחירת רשומות או דירוג בתוך קבוצות | 0 | 11 | 2 |
| OQ — מיון תוצאות והכרעה בשוויון | 0 | 0 | 0 |
| H — מסלולי משתמש, שימור וקוהורטים | 1 | 0 | 5 |
| X — סינון ועיבוד טקסט | 8 | 0 | 0 |
| L — חלונות זמן, חפיפה ורצפים רציפים | 0 | 2 | 6 |
| N — טיפול בערכים חסרים (NULL) | 1 | 1 | 0 |
| S — סטטיסטיקה והתפלגויות | 1 | 1 | 4 |
| U — התאמת קבוצות, זוגות וקומבינציות | 0 | 0 | 6 |
| V — מדדים מצטברים ונעים | 0 | 2 | 2 |
| ZF — Fan-out ושמירה על רמת פירוט בחיבור | 0 | 0 | 0 |
| K — סיווג לפי כללים | 1 | 0 | 1 |
| O — תכנון סכמות ומידול נתונים | 0 | 1 | 3 |
| Z — איתור ישויות ללא התאמה (Anti-join) | 2 | 0 | 0 |
| Q — השוואה למדד ברמת פירוט אחרת | 0 | 0 | 2 |
| SJ — Self-join והיררכיה | 1 | 1 | 0 |
| Y — שינוי צורת הטבלה (Pivot/Unpivot) | 0 | 0 | 2 |
| ללא שיוך | 0 | 0 | 2 |

## לפי חברות

| חברה / קבוצה | Easy | Medium | Medium-Hard | Hard | מיומנויות מבוססות נוסח (E/V) | נוספות ראשוניות (S/P) | לא ממופה |
|---|---:|---:|---:|---:|---|---|---:|
| [Accenture](#co-accenture) | 2 | 3 | 1 | 1 | A (4), T (2), J (2), I (1), CT (1), D (1), C (1), W (1), G (2), B (1), N (1) | A (1), Q (1) | 0 |
| [Adobe](#co-adobe) | 0 | 1 | 0 | 0 | — | A (1), CT (1), C (1), G (1) | 0 |
| [Airbnb](#co-airbnb) | 0 | 1 | 0 | 2 | T (1), L (1) | U (1) | 1 |
| [Alibaba](#co-alibaba) | 1 | 1 | 0 | 1 | M (1), S (1) | R (1), S (2), V (1) | 0 |
| [Amazon](#co-amazon) | 2 | 3 | 1 | 3 | A (3), T (1), CT (1), B (1), P (1) | A (3), T (1), M (1), R (1), W (1), L (2), V (1), O (1) | 0 |
| [Apple](#co-apple) | 1 | 0 | 0 | 1 | A (1), J (1) | I (1), H (1) | 0 |
| [Bloomberg](#co-bloomberg) | 0 | 2 | 0 | 1 | — | A (1), T (2), M (1), W (1), P (1) | 1 |
| [Booking.com](#co-booking-com) | 2 | 3 | 0 | 1 | A (3), T (4), J (4), I (1), F (1), X (1), ZF (1), O (1) | — | 0 |
| [CVS Health](#co-cvs-health) | 3 | 1 | 0 | 0 | A (2), M (3), R (1), F (1), OQ (2) | A (1), R (1) | 0 |
| [Credit Karma](#co-credit-karma) | 0 | 1 | 0 | 0 | D (1), G (1), F (1) | — | 0 |
| [DoorDash](#co-doordash) | 0 | 0 | 0 | 1 | — | I (1), H (1) | 0 |
| [Etsy](#co-etsy) | 0 | 1 | 0 | 1 | — | T (2), P (1), H (1) | 0 |
| [FAANG](#co-faang) | 2 | 1 | 0 | 0 | J (2), D (2), R (1), F (1), P (1), OQ (2), SJ (1) | — | 0 |
| [Facebook](#co-facebook) | 3 | 3 | 0 | 4 | A (1), T (2), J (1), I (1), M (1), C (1), G (1), Z (1) | T (3), J (4), I (1), CT (1), W (1), H (3), U (2), K (1), Z (2), Y (1) | 0 |
| [Google](#co-google) | 2 | 7 | 1 | 2 | A (5), T (3), J (5), I (3), CT (2), M (1), R (2), C (1), G (1), F (2), P (2), OQ (2), N (1), ZF (1), SJ (1) | T (1), I (1), C (1), L (1), S (1), V (1) | 0 |
| [IBM](#co-ibm) | 0 | 1 | 0 | 0 | T (1), J (1), CT (1), D (1), B (1), N (1) | — | 0 |
| [Intuit](#co-intuit) | 1 | 0 | 0 | 1 | C (1), X (1) | T (1), W (1), L (1) | 0 |
| [JPMorgan](#co-jpmorgan) | 1 | 1 | 0 | 0 | A (1), T (1), M (1), P (1) | — | 0 |
| [LinkedIn](#co-linkedin) | 4 | 3 | 0 | 0 | A (2), T (1), J (2), CT (1), D (2), G (2), B (3), F (2), X (1) | A (1), J (1), Q (1) | 0 |
| [Lyft](#co-lyft) | 0 | 1 | 0 | 0 | — | A (1), J (1) | 0 |
| [McKinsey](#co-mckinsey) | 0 | 0 | 0 | 1 | — | J (1), M (1), U (1) | 0 |
| [Microsoft](#co-microsoft) | 3 | 4 | 1 | 1 | A (2), T (2), R (1), G (1), F (1), OQ (1), X (1) | A (2), J (4), I (1), M (1), D (1), G (1), S (1), ZF (1), O (1) | 0 |
| [NVIDIA](#co-nvidia) | 1 | 0 | 0 | 0 | A (1), J (1) | — | 0 |
| [NY Times](#co-ny-times) | 1 | 0 | 0 | 0 | C (1) | — | 0 |
| [Netflix](#co-netflix) | 0 | 1 | 0 | 0 | — | A (1), R (1) | 0 |
| [Oracle](#co-oracle) | 1 | 1 | 0 | 0 | A (1), J (1), N (1), K (1) | A (1), CT (1), M (1), K (1) | 0 |
| [PayPal](#co-paypal) | 1 | 1 | 0 | 0 | A (1), M (1), C (1) | D (1), U (1) | 0 |
| [Payoneer](#co-payoneer) | 1 | 5 | 0 | 0 | A (2), T (2), J (2), CT (1), D (1), R (1), W (1), G (2), B (1), F (1), OQ (1), X (1) | A (1), T (1), J (1) | 0 |
| [Pinterest](#co-pinterest) | 0 | 0 | 0 | 1 | — | T (1), L (1) | 0 |
| [Playtika](#co-playtika) | 1 | 5 | 0 | 0 | A (3), T (4), J (3), I (1), CT (1), D (1), R (1), B (1), P (2), H (1), ZF (1), O (1) | — | 0 |
| [Postmates](#co-postmates) | 1 | 0 | 0 | 0 | A (1), D (1) | — | 0 |
| [Robinhood](#co-robinhood) | 1 | 0 | 0 | 0 | A (1), J (1), R (1), F (1), OQ (1) | — | 0 |
| [Salesforce](#co-salesforce) | 0 | 1 | 0 | 0 | J (1), M (1), C (1), K (1) | — | 0 |
| [Shopify](#co-shopify) | 1 | 3 | 0 | 0 | T (1), J (1), Z (1) | A (2), T (2), I (1), W (2), H (1), Y (1) | 0 |
| [Snapchat](#co-snapchat) | 0 | 1 | 0 | 0 | J (1), I (1), C (1) | — | 0 |
| [Snowflake](#co-snowflake) | 1 | 0 | 0 | 1 | T (1), I (1), M (1), C (1) | T (1), W (1), L (1) | 0 |
| [Spotify](#co-spotify) | 0 | 1 | 0 | 0 | A (1), T (1), J (1), CT (1) | — | 0 |
| [Stripe](#co-stripe) | 0 | 1 | 0 | 0 | — | T (1), D (1), W (1) | 0 |
| [Swiggy](#co-swiggy) | 0 | 0 | 1 | 0 | T (1), CT (1), W (1), G (1), L (1) | — | 0 |
| [Taboola](#co-taboola) | 2 | 2 | 0 | 0 | A (3), T (3), I (1), F (1), X (1), V (1) | — | 0 |
| [Tesla](#co-tesla) | 1 | 0 | 0 | 0 | F (1), N (1) | — | 0 |
| [TikTok](#co-tiktok) | 2 | 4 | 1 | 0 | A (4), T (2), J (5), I (1), M (1), D (3), R (1), C (1), G (1), P (1), OQ (1), H (1), ZF (1), Z (1) | — | 0 |
| [Twitter](#co-twitter) | 1 | 2 | 0 | 0 | A (3), T (3), CT (2), B (1), P (1), V (1) | — | 0 |
| [Uber](#co-uber) | 1 | 4 | 1 | 1 | A (2), T (3), R (1), W (2), P (1), X (1) | A (1), J (1), I (1), H (1), O (1) | 0 |
| [UnitedHealth](#co-unitedhealth) | 1 | 1 | 0 | 2 | A (1), T (1), CT (1), D (1), W (1), G (1), B (1) | T (1), I (2), C (1), W (1), N (1) | 0 |
| [Verizon](#co-verizon) | 0 | 1 | 0 | 0 | — | J (1), I (1), C (1) | 0 |
| [Visa](#co-visa) | 1 | 0 | 0 | 1 | A (1), C (1), X (1) | A (1), T (1), V (1) | 0 |
| [Walmart](#co-walmart) | 0 | 2 | 0 | 0 | A (1), T (1), CT (1), P (1) | A (1), U (1) | 0 |
| [Wayfair](#co-wayfair) | 0 | 1 | 0 | 0 | — | A (1), T (1), I (1), CT (1), W (1) | 0 |
| [Wix](#co-wix) | 2 | 4 | 0 | 0 | A (3), T (3), J (1), CT (1), M (1), R (2), B (1), OQ (1), X (1) | A (1), I (1) | 0 |
| [Yelp](#co-yelp) | 1 | 0 | 0 | 0 | I (1), M (1), C (1) | — | 0 |
| [Zillow](#co-zillow) | 0 | 1 | 0 | 0 | — | A (1), R (1) | 0 |
| [Zomato](#co-zomato) | 0 | 1 | 0 | 0 | — | W (1), K (1) | 0 |
| [eBay](#co-ebay) | 1 | 0 | 0 | 0 | A (1), R (1), OQ (1) | — | 0 |
| [monday.com](#co-monday-com) | 1 | 5 | 0 | 1 | A (5), T (2), J (3), I (2), CT (2), M (1), D (1), C (1), B (2), X (1), S (1), ZF (1), Q (1) | — | 0 |

## מיומנויות החוזרות בין חברות

הטבלה סופרת חברות או קבוצות קטלוג ייחודיות לכל מיומנות, בכל בסיס בנפרד (חברה עשויה להופיע בשני הבסיסים). דוגמאות הן מתוך E/V בלבד, לא אומדן שכיחות בראיונות.

| מיומנות | חברות/קבוצות — E/V | חברות/קבוצות — S/P | דוגמאות מבוססות נוסח |
|---|---:|---:|---|
| A — אגרגציה ישירה | 28 | 18 | Accenture, Amazon, Apple, Booking.com, CVS Health |
| T — תאריכים, תקופות ומשך זמן | 24 | 14 | Accenture, Airbnb, Amazon, Booking.com, Facebook |
| J — חיבור טבלאות והתאמת אוכלוסייה | 20 | 8 | Accenture, Apple, Booking.com, FAANG, Facebook |
| I — יחסים, אחוזים ושיעורים | 11 | 11 | Accenture, Booking.com, Facebook, Google, Playtika |
| CT — חישוב ביניים / שלבים תלויים | 14 | 4 | Accenture, Amazon, Google, IBM, LinkedIn |
| M — חישובים אריתמטיים, עיגול ועיצוב | 12 | 5 | Alibaba, CVS Health, Facebook, Google, JPMorgan |
| D — ייחודיות וכפילויות | 11 | 3 | Accenture, Credit Karma, FAANG, IBM, LinkedIn |
| R — בחירת מובילים בכלל האוכלוסייה | 11 | 5 | CVS Health, FAANG, Google, Microsoft, Payoneer |
| C — אגרגציה מותנית | 13 | 4 | Accenture, Facebook, Google, Intuit, NY Times |
| W — השוואה בין רשומות עוקבות / מיקום ברצף | 5 | 10 | Accenture, Payoneer, Swiggy, Uber, UnitedHealth |
| G — סינון קבוצות לפי מדד | 10 | 2 | Accenture, Credit Karma, Facebook, Google, LinkedIn |
| B — אגרגציה על אגרגציה / שינוי רמת פירוט | 10 | 0 | Accenture, Amazon, IBM, LinkedIn, Payoneer |
| F — סינון רשומות לפי תנאים | 11 | 0 | Booking.com, CVS Health, Credit Karma, FAANG, Google |
| P — בחירת רשומות או דירוג בתוך קבוצות | 9 | 2 | Amazon, FAANG, Google, JPMorgan, Playtika |
| OQ — מיון תוצאות והכרעה בשוויון | 9 | 0 | CVS Health, FAANG, Google, Microsoft, Payoneer |
| H — מסלולי משתמש, שימור וקוהורטים | 2 | 6 | Playtika, TikTok |
| X — סינון ועיבוד טקסט | 10 | 0 | Booking.com, Intuit, LinkedIn, Microsoft, Payoneer |
| L — חלונות זמן, חפיפה ורצפים רציפים | 2 | 5 | Airbnb, Swiggy |
| N — טיפול בערכים חסרים (NULL) | 5 | 1 | Accenture, Google, IBM, Oracle, Tesla |
| S — סטטיסטיקה והתפלגויות | 2 | 3 | Alibaba, monday.com |
| U — התאמת קבוצות, זוגות וקומבינציות | 0 | 5 | — |
| V — מדדים מצטברים ונעים | 2 | 4 | Taboola, Twitter |
| ZF — Fan-out ושמירה על רמת פירוט בחיבור | 5 | 1 | Booking.com, Google, Playtika, TikTok, monday.com |
| K — סיווג לפי כללים | 2 | 3 | Oracle, Salesforce |
| O — תכנון סכמות ומידול נתונים | 2 | 3 | Booking.com, Playtika |
| Z — איתור ישויות ללא התאמה (Anti-join) | 3 | 1 | Facebook, Shopify, TikTok |
| Q — השוואה למדד ברמת פירוט אחרת | 1 | 2 | monday.com |
| SJ — Self-join והיררכיה | 2 | 0 | FAANG, Google |
| Y — שינוי צורת הטבלה (Pivot/Unpivot) | 0 | 2 | — |

## מיפוי פרטני לפי חברה

<a id="co-accenture"></a>

### Accenture

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E13](easy/QUESTIONS.md#e13) | משך פרויקט ממוצע | Easy | T | A | מוכן E | משך בין תאריכים וממוצע | [בלוג 4](https://datalemur.com/blog/accenture-sql-interview-questions) |
| [E14](easy/QUESTIONS.md#e14) | עלות ממוצעת של פרויקט לפי שנה | Easy | A | T | מוכן E | ממוצע עלות לפי שנה | [בלוג 8](https://datalemur.com/blog/accenture-sql-interview-questions) |
| [Accenture/3](../SQL-COMPANY-MAP.md#co-accenture) | Subject Matter Experts | Medium | G | A | נוסח V | סף ניסיון בתחום יחיד או על פני שני תחומים | [DataLemur](https://datalemur.com/questions/subject-matter-experts) · [בלוג 1](https://datalemur.com/blog/accenture-sql-interview-questions) |
| [Accenture/4](../SQL-COMPANY-MAP.md#co-accenture) | המרות מהקלקות | Medium | I | A, J | נוסח V | יחס צפיות להוספה לעגלה לפי מוצר | [בלוג 6](https://datalemur.com/blog/accenture-sql-interview-questions) |
| [Accenture/5](../SQL-COMPANY-MAP.md#co-accenture) | Compensation Outliers | Medium | Q | A | ראשוני P | חריגת שכר ביחס למדד השוואה | [DataLemur](https://datalemur.com/questions/compensation-outliers) · [חלופה](https://medium.com/@Mr.DataScientist/daily-sql-4-b1521d3d0338) |
| [Accenture/6](../SQL-COMPANY-MAP.md#co-accenture) | Fill Missing Client Data | Medium-Hard | N | W | נוסח V | מילוי קטגוריה חסרה מערך קודם בסדר מוצרים | [DataLemur](https://datalemur.com/questions/fill-missing-product) · [בלוג 2](https://datalemur.com/blog/accenture-sql-interview-questions) |
| [Accenture/7](../SQL-COMPANY-MAP.md#co-accenture) | Uniquely Staffed Consultants | Hard | B | J, D, G, C, CT | נוסח V | ספירת יועצים לכל לקוח ולצדה ספירת יועצים המשויכים ללקוח אחד בלבד | [DataLemur](https://datalemur.com/questions/uniquely-staffed-consultants) · [חלופה](https://beginnersblog.org/10-top-sql-interview-questions-in-faang-other-companies-with-dataset-and-answer/) · [מקור נוסף](https://datalemur.com/blog/advanced-sql-interview-questions) |

<a id="co-adobe"></a>

### Adobe

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Adobe/1](../SQL-COMPANY-MAP.md#co-adobe) | Photoshop Revenue Analysis | Medium | G | A, C, CT | חלופה S | לקוחות שרכשו Photoshop וסכום הוצאותיהם על מוצרים אחרים; חלופה ציבורית משנית | [DataLemur](https://datalemur.com/questions/photoshop-revenue-analysis) · [מקור נוסף](https://techprep-official.vercel.app/problems/photoshop-revenue-analysis?topic=sql) |

<a id="co-airbnb"></a>

### Airbnb

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Airbnb/1](../SQL-COMPANY-MAP.md#co-airbnb) | Booking Referral Source | Medium | ? | — | חסר ? | מקורות הפניה להזמנות; הפלט לא זמין | [DataLemur](https://datalemur.com/questions/booking-referral-source) |
| [Airbnb/2](../SQL-COMPANY-MAP.md#co-airbnb) | Average Vacant Days | Hard | L | T | נוסח V | משך פנוי בין הזמנות או בתקופה; גבולות לבדיקה | [DataLemur](https://datalemur.com/questions/average-vacant-days) · [מקור נוסף](https://datalemur.com/blog/airbnb-sql-interview-questions) |
| [Airbnb/3](../SQL-COMPANY-MAP.md#co-airbnb) | Matching Rental Amenities | Hard | U | — | ראשוני P | התאמת קבוצות שירותים בין נכסים | [DataLemur](https://datalemur.com/questions/matching-rental-amenities) |

<a id="co-alibaba"></a>

### Alibaba

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E41](easy/QUESTIONS.md#e41) | Compressed Mean | Easy | S | M | מוכן E | ממוצע משוקלל מתוך שכיחויות | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mean) |
| [Alibaba/2](../SQL-COMPANY-MAP.md#co-alibaba) | Compressed Mode | Medium | S | R | ראשוני P | שכיח מתוך טבלת שכיחויות | [DataLemur](https://datalemur.com/questions/alibaba-compressed-mode) |
| [Alibaba/3](../SQL-COMPANY-MAP.md#co-alibaba) | Compressed Median | Hard | S | V | ראשוני P | חציון מתוך טבלת שכיחויות | [DataLemur](https://datalemur.com/questions/alibaba-compressed-median) |

<a id="co-amazon"></a>

### Amazon

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E15](easy/QUESTIONS.md#e15) | Average Review Ratings | Easy | A | T | מוכן E | ממוצע דירוג לכל מוצר וחודש | [DataLemur](https://datalemur.com/questions/sql-avg-review-ratings) |
| [E16](easy/QUESTIONS.md#e16) | Most Expensive Purchase | Easy | A | — | מוכן E | מקסימום רכישה בודדת לכל לקוח בגרסת העבודה | [DataLemur](https://datalemur.com/questions/most-expensive-purchase) · [חלופה](https://www.linkedin.com/posts/rahul-kumar-9ab213157_amazon-sql-interview-question-datalemur-activity-7127343778092204032-Trx9) |
| [Amazon/3](../SQL-COMPANY-MAP.md#co-amazon) | Best-Selling Product | Medium | R | A | ראשוני P | מוצר מוביל לפי מכירות; רמת הדירוג לבדיקה | [DataLemur](https://datalemur.com/questions/best-selling-products) |
| [Amazon/4](../SQL-COMPANY-MAP.md#co-amazon) | User Shopping Sprees | Medium | L | W | ראשוני P | זיהוי רצפי קניות לפי משתמש | [DataLemur](https://datalemur.com/questions/amazon-shopping-spree) |
| [Amazon/5](../SQL-COMPANY-MAP.md#co-amazon) | Cumulative Purchases by Product Type | Medium | V | A | ראשוני P | סכום רכישות מצטבר לפי סוג מוצר | [DataLemur](https://datalemur.com/questions/sql-purchasing-activity) · [חלופה](https://medium.com/%40jiheechoo01_38899/datalemur-amazon-sql-cumulative-purchases-by-product-type-medium-6a1756199637) |
| [Amazon/6](../SQL-COMPANY-MAP.md#co-amazon) | Highest-Grossing Items | Medium-Hard | P | B, A, CT | נוסח V | דירוג סכומי הוצאה על מוצר בתוך קטגוריה | [DataLemur](https://datalemur.com/questions/sql-highest-grossing) |
| [Amazon/7](../SQL-COMPANY-MAP.md#co-amazon) | Maximize Prime Item Inventory | Hard | M | A | ראשוני P | הקצאת קיבולת למלאי לפי מגבלות | [DataLemur](https://datalemur.com/questions/prime-warehouse-storage) |
| [Amazon/8](../SQL-COMPANY-MAP.md#co-amazon) | Server Utilization Time | Hard | L | T | ראשוני P | התאמת אירועי התחלה וסיום ומשך ניצול שרת | [DataLemur](https://datalemur.com/questions/total-utilization-time) |
| [Amazon/9](../SQL-COMPANY-MAP.md#co-amazon) | Amazon Orders — משימה מרובת חלקים | Hard | O | — | ראשוני P | משימה מרובת סעיפים; יש לבדוק כל סעיף | [בלוג 6](https://datalemur.com/blog/amazon-sql-interview-questions) |

<a id="co-apple"></a>

### Apple

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E17](easy/QUESTIONS.md#e17) | Trade In Payouts | Easy | J | A | מוכן E | חיבור שווי דגם לעסקה וסכימה לסניף | [DataLemur](https://datalemur.com/questions/trade-in-payouts) · [בלוג 1](https://datalemur.com/blog/apple-sql-interview-questions) |
| [Apple/2](../SQL-COMPANY-MAP.md#co-apple) | Follow-Up Airpod Percentage | Hard | I | H | ראשוני P | שיעור רכישה בהמשך; תנאי האוכלוסייה לבדיקה | [DataLemur](https://datalemur.com/questions/follow-up-airpod-percentage) |

<a id="co-bloomberg"></a>

### Bloomberg

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Bloomberg/1](../SQL-COMPANY-MAP.md#co-bloomberg) | FAANG Stock Min-Max (Part 1) | Medium | P | A, T | ראשוני P | זיהוי חודשים של מחיר פתיחה גבוה ונמוך לפי מניה | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-min-max-1) |
| [Bloomberg/2](../SQL-COMPANY-MAP.md#co-bloomberg) | FAANG Stock Monthly Change (Part 2) | Medium | W | T, M | ראשוני P | שינוי מחיר בין תקופות | [DataLemur](https://datalemur.com/questions/sql-bloomberg-stock-monthly-change) |
| [Bloomberg/3](../SQL-COMPANY-MAP.md#co-bloomberg) | FAANG Underperforming Stocks (Part 3) | Hard | ? | — | חסר ? | ביצועי מניות נמוכים; מדד ההשוואה לא ידוע | [DataLemur](https://datalemur.com/questions/sql-bloomberg-underperforming-stocks) |

<a id="co-booking-com"></a>

### Booking.com

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E01](easy/QUESTIONS.md#e01) | חיפוש ברשומות לקוחות | Easy | X | — | מוכן E | איתור iPhone בטקסט | [בלוג 9](https://datalemur.com/blog/booking-sql-interview-questions) |
| [E18](easy/QUESTIONS.md#e18) | ממוצע דירוג מלון לפי חודש | Easy | A | T | מוכן E | ממוצע דירוג למלון בחודש קלנדרי | [בלוג 2](https://datalemur.com/blog/booking-sql-interview-questions) |
| [Booking.com/3](../SQL-COMPANY-MAP.md#co-booking-com) | לקוחות VIP | Medium | A | J, T | נוסח V | מספר הזמנות למלונות חמישה כוכבים למשתמש ולחודש | [בלוג 1](https://datalemur.com/blog/booking-sql-interview-questions) |
| [Booking.com/4](../SQL-COMPANY-MAP.md#co-booking-com) | לקוחות שהזמינו בחודש האחרון | Medium | J | F, T | נוסח V | לקוחות עם הזמנה בחודש האחרון וביקורת מעל סף | [בלוג 6](https://datalemur.com/blog/booking-sql-interview-questions) |
| [Booking.com/5](../SQL-COMPANY-MAP.md#co-booking-com) | שיעור הקלקה בקמפיין | Medium | I | A, J, ZF | נוסח V | שיעור קליקים מתוך צפיות משני מקורות | [בלוג 8](https://datalemur.com/blog/booking-sql-interview-questions) |
| [Booking.com/6](../SQL-COMPANY-MAP.md#co-booking-com) | תכנון מאגר הזמנות ותשאול | Hard | O | J, T | נוסח V | מידול הזמנות ושאילתה לפי משתמש ותקופה | [בלוג 4](https://datalemur.com/blog/booking-sql-interview-questions) |

<a id="co-cvs-health"></a>

### CVS Health

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E02](easy/QUESTIONS.md#e02) | Pharmacy Analytics (Part 1) | Easy | M | R, OQ | מוכן E | חיסור עלות ממכירות ובחירת שלוש תרופות | [DataLemur](https://datalemur.com/questions/top-profitable-drugs) |
| [E19](easy/QUESTIONS.md#e19) | Pharmacy Analytics (Part 2) | Easy | A | F, M | מוכן E | סינון הפסדים וסכימת גודל ההפסד לפי יצרן | [DataLemur](https://datalemur.com/questions/non-profitable-drugs) |
| [E20](easy/QUESTIONS.md#e20) | Pharmacy Analytics (Part 3) | Easy | M | A, OQ | מוכן E | סכום, עיגול למיליון, עיצוב ומיון לפי סכום מקורי | [DataLemur](https://datalemur.com/questions/total-drugs-sales) |
| [CVS Health/4](../SQL-COMPANY-MAP.md#co-cvs-health) | Pharmacy Analytics (Part 4) | Medium | R | A | ראשוני P | תרופות מובילות לפי מכירות; הפירוט לא נגיש | [DataLemur](https://datalemur.com/questions/top-drugs-sold) |

<a id="co-credit-karma"></a>

### Credit Karma

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Credit Karma/1](../SQL-COMPANY-MAP.md#co-credit-karma) | Submission Types | Medium | G | D, F | נוסח V | משתמשים עם שתי קטגוריות הגשת הלוואה נדרשות | [StrataScratch 2](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [מקור נוסף](https://www.stratascratch.com/blog/data-analyst-interview-questions-and-answers) |

<a id="co-doordash"></a>

### DoorDash

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [DoorDash/1](../SQL-COMPANY-MAP.md#co-doordash) | Bad Delivery Rate | Hard | I | H | ראשוני P | שיעור משלוחים בעייתיים; הגדרת אירוע וזמן לבדיקה | [DataLemur](https://datalemur.com/questions/sql-bad-experience) |

<a id="co-etsy"></a>

### Etsy

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Etsy/1](../SQL-COMPANY-MAP.md#co-etsy) | First Transaction | Medium | P | T | ראשוני P | בחירת עסקה ראשונה לכל ישות | [DataLemur](https://datalemur.com/questions/sql-first-transaction) |
| [Etsy/2](../SQL-COMPANY-MAP.md#co-etsy) | Same Week Purchases | Hard | H | T | ראשוני P | רכישות באותו שבוע; תנאי קבוצת בסיס לבדיקה | [DataLemur](https://datalemur.com/questions/same-week-purchases) |

<a id="co-faang"></a>

### FAANG

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E22](easy/QUESTIONS.md#e22) | Well Paid Employees | Easy | SJ | J, F | מוכן E | Self-join: השוואת שכר עובד למנהל ישיר | [DataLemur](https://datalemur.com/questions/sql-well-paid-employees) |
| [E42](easy/QUESTIONS.md#e42) | Second Highest Salary | Easy | R | D, OQ | מוכן E | ערך המשכורת השני בגובהו ללא כפילות | [DataLemur](https://datalemur.com/questions/sql-second-highest-salary) |
| [FAANG/3](../SQL-COMPANY-MAP.md#co-faang) | Top Three Salaries | Medium | P | J, D, OQ | נוסח V | שלוש רמות שכר מובילות במחלקה | [DataLemur](https://datalemur.com/questions/sql-top-three-salaries) · [Taboola 2](https://datalemur.com/blog/taboola-sql-interview-questions) |

<a id="co-facebook"></a>

### Facebook

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E23](easy/QUESTIONS.md#e23) | Page With No Likes | Easy | Z | J | מוכן E | עמודים ללא לייקים | [DataLemur](https://datalemur.com/questions/sql-page-with-no-likes) |
| [E24](easy/QUESTIONS.md#e24) | Average Post Hiatus (Part 1) | Easy | T | G, A | מוכן E | הפרש בין ראשון לאחרון למשתמשים עם לפחות שתי רשומות | [DataLemur](https://datalemur.com/questions/sql-average-post-hiatus-1) |
| [E43](easy/QUESTIONS.md#e43) | App Click-through Rate (CTR) | Easy | I | C, T, M | מוכן E | CTR לפי יישום, ספירה מותנית ותקופה | [DataLemur](https://datalemur.com/questions/click-through-rate) |
| [Facebook/4](../SQL-COMPANY-MAP.md#co-facebook) | Active User Retention | Medium | H | J, T | ראשוני P | פעילות משתמשים בחודשים עוקבים (Retention) | [DataLemur](https://datalemur.com/questions/user-retention) |
| [Facebook/5](../SQL-COMPANY-MAP.md#co-facebook) | Advertiser Status | Medium | K | J | ראשוני P | קביעת סטטוס מפרסם מול מצב קודם והתאמה חסרה | [DataLemur](https://datalemur.com/questions/updated-status) |
| [Facebook/6](../SQL-COMPANY-MAP.md#co-facebook) | Email Table Transformation | Medium | Y | — | ראשוני P | שינוי מבנה נתוני דוא״ל; התבנית טעונה אימות | [DataLemur](https://datalemur.com/questions/email-table-transformation) |
| [Facebook/7](../SQL-COMPANY-MAP.md#co-facebook) | Reactivated Users | Hard | H | W, T, CT | ראשוני P | משתמשים שחזרו לאחר תקופת חוסר פעילות | [DataLemur](https://datalemur.com/questions/reactivated-users) |
| [Facebook/8](../SQL-COMPANY-MAP.md#co-facebook) | Page Recommendation | Hard | U | J, Z | ראשוני P | המלצות עמודים באמצעות קשרים והחרגת קשר קיים | [DataLemur](https://datalemur.com/questions/page-recommendation) |
| [Facebook/9](../SQL-COMPANY-MAP.md#co-facebook) | Event Friends Recommendation | Hard | U | J, Z | ראשוני P | המלצות חברים מאירועים וקשרים קיימים | [DataLemur](https://datalemur.com/questions/event-friends-rec) |
| [Facebook/10](../SQL-COMPANY-MAP.md#co-facebook) | Weekly Churn Rates | Hard | H | I, T | ראשוני P | שיעור נטישה לפי שבוע; מכנה וקוהורט טעונים אימות | [DataLemur](https://datalemur.com/questions/first-month-retention) |

<a id="co-google"></a>

### Google

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E03](easy/QUESTIONS.md#e03) | איתור מודעות | Easy | F | T | מוכן E | מספר תנאים וסינון שנת עדכון | [בלוג 6](https://datalemur.com/blog/google-sql-interview-questions) |
| [E44](easy/QUESTIONS.md#e44) | Ad Campaign ROAS | Easy | I | A, N, M | מוכן E | הכנסה חלקי הוצאה, מכנה אפס בגרסת העבודה | [DataLemur](https://datalemur.com/questions/ad-campaign-roas) · [חלופה](https://i-sammy.medium.com/ad-campaign-roas-sql-questions-asked-by-google-31b8ceb1c57f) |
| [Google/3](../SQL-COMPANY-MAP.md#co-google) | Odd and Even Measurements | Medium | P | C, T, CT | נוסח V | מספור מדידות בכל יום וסכום לפי זוגיות המספר | [DataLemur](https://datalemur.com/questions/odd-even-measurements) |
| [Google/4](../SQL-COMPANY-MAP.md#co-google) | Google Maps Flagged UGC | Medium | R | J, A, F, OQ | נוסח V | קטגוריה מובילה בספירת תוכן מתויג | [DataLemur](https://datalemur.com/questions/off-topic-maps-ugc) · [בלוג 3](https://datalemur.com/blog/google-sql-interview-questions) |
| [Google/5](../SQL-COMPANY-MAP.md#co-google) | קטגוריית החיפוש המובילה | Medium | R | J, A, OQ | נוסח V | קטגוריית חיפוש מובילה לפי חיפושים | [בלוג 4](https://datalemur.com/blog/google-sql-interview-questions) |
| [Google/6](../SQL-COMPANY-MAP.md#co-google) | הקלקות והמרות | Medium | I | A, J, ZF | נוסח V | יחסי הקלקות והמרות משני מקורות | [בלוג 10](https://datalemur.com/blog/google-sql-interview-questions) |
| [Google/7](../SQL-COMPANY-MAP.md#co-google) | עלות קליק לפי קבוצת מודעות | Medium | I | A, T | נוסח V | עלות כוללת חלקי קליקים ברמת קמפיין וקבוצת מודעות | [בלוג 11](https://datalemur.com/blog/google-sql-interview-questions) |
| [Google/8](../SQL-COMPANY-MAP.md#co-google) | רכישות באפליקציות Android | Medium | P | J | נוסח V | פרטי הרכישה האחרונה ללקוח | [בלוג 13](https://datalemur.com/blog/google-sql-interview-questions) |
| [Google/9](../SQL-COMPANY-MAP.md#co-google) | Invalid Search Results | Medium | I | C | ראשוני P | אחוז תוצאות חיפוש לא תקינות; משקל ומכנה לבדיקה | [DataLemur](https://datalemur.com/questions/invalid-search-pct) · [חלופה](https://medium.com/@mp5718/invalid-search-results-on-google-6015dab2f08f) |
| [Google/10](../SQL-COMPANY-MAP.md#co-google) | Consulting Bench Time | Medium-Hard | L | T | ראשוני P | משך עבודה מול זמן ללא שיבוץ | [DataLemur](https://datalemur.com/questions/consulting-bench-time) · [חלופה](https://medium.com/@mp5718/google-wants-to-know-consulting-bench-time-81f62ff836b3) |
| [Google/11](../SQL-COMPANY-MAP.md#co-google) | Median Google Search Frequency | Hard | S | V | ראשוני P | חציון מתוך שכיחויות חיפוש | [DataLemur](https://datalemur.com/questions/median-search-freq) |
| [Google/12](../SQL-COMPANY-MAP.md#co-google) | Senior Managers | Hard | SJ | J, G, CT | נוסח V | זיהוי מנהל של מנהלים שאינם מנהלים בכירים בעצמם והצגת הכפופים הישירים | [DataLemur](https://datalemur.com/questions/senior-managers-reportees) |

<a id="co-ibm"></a>

### IBM

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [IBM/1](../SQL-COMPANY-MAP.md#co-ibm) | IBM db2 Product Analytics | Medium | B | J, D, N, T, CT | נוסח V | היסטוגרמת שאילתות ייחודיות לעובד ברבעון כולל עובדים שלא הריצו שאילתות | [DataLemur](https://datalemur.com/questions/sql-ibm-db2-product-analytics) |

<a id="co-intuit"></a>

### Intuit

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E25](easy/QUESTIONS.md#e25) | QuickBooks vs TurboTax | Easy | C | X | מוכן E | ספירה מותנית לפי משפחת תוכנה | [DataLemur](https://datalemur.com/questions/quickbooks-vs-turbotax) · [בלוג 1](https://datalemur.com/blog/intuit-sql-interview-questions) |
| [Intuit/2](../SQL-COMPANY-MAP.md#co-intuit) | Consecutive Filing Years | Hard | L | W, T | ראשוני P | זיהוי שנות הגשה רצופות | [DataLemur](https://datalemur.com/questions/consecutive-filing-years) |

<a id="co-jpmorgan"></a>

### JPMorgan

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E26](easy/QUESTIONS.md#e26) | Cards Issued Difference | Easy | M | A | מוכן E | הפרש מקסימום ומינימום בקבוצת כרטיס | [DataLemur](https://datalemur.com/questions/cards-issued-difference) |
| [JPMorgan/2](../SQL-COMPANY-MAP.md#co-jpmorgan) | Card Launch Success | Medium | P | T | נוסח V | כמות כרטיסים בחודש ההשקה — הרשומה המוקדמת ביותר לכל כרטיס | [DataLemur](https://datalemur.com/questions/card-launch-success) |

<a id="co-linkedin"></a>

### LinkedIn

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E04](easy/QUESTIONS.md#e04) | פרופילים לפי כישורים | Easy | X | — | מוכן E | התאמת מיומנות שלמה ברשימת טקסט | [בלוג 8](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| [E27](easy/QUESTIONS.md#e27) | Data Science Skills | Easy | G | D, F | מוכן E | סינון מועמד שמכיל את כל שלוש המיומנויות | [DataLemur](https://datalemur.com/questions/matching-skills) |
| [E28](easy/QUESTIONS.md#e28) | LinkedIn Power Creators (Part 1) | Easy | J | F | מוכן E | השוואת עוקבים מול מעסיק | [DataLemur](https://datalemur.com/questions/linkedin-power-creators) · [בלוג 2](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| [E45](easy/QUESTIONS.md#e45) | Duplicate Job Listings | Easy | B | D, G, CT | מוכן E | זיהוי קבוצות כפולות וספירת חברות ייחודיות | [DataLemur](https://datalemur.com/questions/duplicate-job-listings) |
| [LinkedIn/5](../SQL-COMPANY-MAP.md#co-linkedin) | מועמדויות בחודש | Medium | B | A, T | נוסח V | ממוצע מספר מועמדויות לפי חודש ושנה; רמת פירוט לבדיקה | [בלוג 4](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| [LinkedIn/6](../SQL-COMPANY-MAP.md#co-linkedin) | מספר קשרים ממוצע | Medium | B | A, J | נוסח V | ממוצע כמות קשרים למשתמש | [בלוג 6](https://datalemur.com/blog/linkedin-sql-interview-questions) |
| [LinkedIn/7](../SQL-COMPANY-MAP.md#co-linkedin) | LinkedIn Power Creators (Part 2) | Medium | Q | J, A | ראשוני P | השוואת כוח יוצרים למדד חברות; פרטי ההשוואה לבדיקה | [DataLemur](https://datalemur.com/questions/linkedin-power-creators-part2) · [חלופה](https://in.linkedin.com/posts/vinitpoojari_linkedin-power-creators-part-2-activity-7013025649552420864-moA1) |

<a id="co-lyft"></a>

### Lyft

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Lyft/1](../SQL-COMPANY-MAP.md#co-lyft) | Distances Traveled | Medium | A | J | ראשוני P | סכימת מרחקים לפי משתמש; טווח לבדיקה | [StrataScratch 4](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-mckinsey"></a>

### McKinsey

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [McKinsey/1](../SQL-COMPANY-MAP.md#co-mckinsey) | 3-Topping Pizzas | Hard | U | J, M | ראשוני P | קומבינציות של שלוש תוספות ותמחור | [DataLemur](https://datalemur.com/questions/pizzas-topping-cost) |

<a id="co-microsoft"></a>

### Microsoft

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E05](easy/QUESTIONS.md#e05) | לקוחות לניתוח מכירות | Easy | F | — | מוכן E | תנאים מרובים על מכירות | [בלוג 6](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| [E06](easy/QUESTIONS.md#e06) | סינון עובדים לפי תיאור תפקיד | Easy | X | — | מוכן E | איתור המילה AI בתיאור | [בלוג 9](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| [E29](easy/QUESTIONS.md#e29) | Teams Power Users | Easy | R | A, T, OQ | מוכן E | שני שולחים מובילים לפי כמות הודעות בחודש | [DataLemur](https://datalemur.com/questions/teams-power-users) |
| [Microsoft/4](../SQL-COMPANY-MAP.md#co-microsoft) | Supercloud Customer | Medium | G | D, J | ראשוני P | לקוחות בעלי כל קטגוריות המוצר | [DataLemur](https://datalemur.com/questions/supercloud-customer) |
| [Microsoft/5](../SQL-COMPANY-MAP.md#co-microsoft) | תדירות רכישת תוכנה | Medium | G | A, T | נוסח V | לקוחות מעל סף רכישות בתקופה | [בלוג 1](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| [Microsoft/6](../SQL-COMPANY-MAP.md#co-microsoft) | הקלקות והמרות | Medium | I | A, J, ZF | ראשוני P | יחס קליקים והמרות | [בלוג 8](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| [Microsoft/7](../SQL-COMPANY-MAP.md#co-microsoft) | Spare Server Capacity | Medium | M | A, J | ראשוני P | קיבולת מול שימוש; סכמה ומדד לבדיקה | [DataLemur](https://datalemur.com/questions/sql-spare-server-capacity) · [חלופה](https://www.scribd.com/document/911371392/SQL-Interview-Questions-for-Data-Analysts-1) |
| [Microsoft/8](../SQL-COMPANY-MAP.md#co-microsoft) | Mean, Median, Mode | Medium-Hard | S | — | ראשוני P | ממוצע, חציון ושכיח | [DataLemur](https://datalemur.com/questions/mean-median-mode) · [בלוג 2](https://datalemur.com/blog/microsoft-sql-interview-questions) |
| [Microsoft/9](../SQL-COMPANY-MAP.md#co-microsoft) | תכנון מאגר לייצור חומרה | Hard | O | J | ראשוני P | מידול ייצור חומרה ושאילתות | [בלוג 4](https://datalemur.com/blog/microsoft-sql-interview-questions) |

<a id="co-nvidia"></a>

### NVIDIA

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E30](easy/QUESTIONS.md#e30) | Product Line Revenue | Easy | J | A | מוכן E | סכימת הכנסות לפי קו מוצר דרך התאמה | [DataLemur](https://datalemur.com/questions/revenue-by-product-line) · [בלוג 1](https://datalemur.com/blog/nvidia-sql-interview-questions) |

<a id="co-ny-times"></a>

### NY Times

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E31](easy/QUESTIONS.md#e31) | Laptop vs. Mobile Viewership | Easy | C | — | מוכן E | ספירת צפיות לפי סוג מכשיר | [DataLemur](https://datalemur.com/questions/laptop-mobile-viewership) |

<a id="co-netflix"></a>

### Netflix

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Netflix/1](../SQL-COMPANY-MAP.md#co-netflix) | Oscar Wins | Medium | R | A | ראשוני P | דירוג לפי זכיות באוסקר; פרטי קבוצה לבדיקה | [StrataScratch 10](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-oracle"></a>

### Oracle

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E46](easy/QUESTIONS.md#e46) | Who Made Quota? | Easy | K | A, J, N | מוכן E | השוואת עסקאות ליעד וסיווג כולל אפס עסקאות | [DataLemur](https://datalemur.com/questions/oracle-sales-quota) · [בלוג 1](https://datalemur.com/blog/oracle-sql-interview-questions) |
| [Oracle/2](../SQL-COMPANY-MAP.md#co-oracle) | Sales Team Compensation | Medium | M | K, A, CT | חלופה S | שכר בסיס, עמלה והגדלת שיעור עמלה מעל היעד; חלופה משנית | [DataLemur](https://datalemur.com/questions/sales-team-compensation) · [מקור נוסף](https://github-wiki-see.page/m/kazarmax/portfolio/wiki/Solving-SQL-exercises) |

<a id="co-paypal"></a>

### PayPal

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E32](easy/QUESTIONS.md#e32) | Final Account Balance | Easy | C | A, M | מוכן E | סכימת הפקדות ומשיכות בסימן מתאים | [DataLemur](https://datalemur.com/questions/final-account-balance) |
| [PayPal/2](../SQL-COMPANY-MAP.md#co-paypal) | Unique Money Transfer Relationships | Medium | U | D | ראשוני P | ייחודיות יחסי העברות בין זוגות | [DataLemur](https://datalemur.com/questions/money-transfer-relationships) |

<a id="co-payoneer"></a>

### Payoneer

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E08](easy/QUESTIONS.md#e08) | לקוחות לפי דומיין | Easy | X | — | מוכן E | סינון דומיין דוא״ל | [בלוג 8](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| [Payoneer/2](../SQL-COMPANY-MAP.md#co-payoneer) | זמן טעינה יומי והשוואה ליום הקודם | Medium | W | B, A, T, CT | נוסח V | ממוצע יומי למשתמש והשוואה ליום קודם | [בלוג 2](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| [Payoneer/3](../SQL-COMPANY-MAP.md#co-payoneer) | משתמשים מובילים בעסקאות | Medium | R | A, J, T, OQ | נוסח V | חמישה משתמשים לפי סכום עסקאות בחודש | [בלוג 1](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| [Payoneer/4](../SQL-COMPANY-MAP.md#co-payoneer) | ניתוח עסקאות | Medium | A | J, T | ראשוני P | ניתוח עסקאות לפי משתמש ברבעון; מדדים מדויקים לבדיקה | [בלוג 4](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| [Payoneer/5](../SQL-COMPANY-MAP.md#co-payoneer) | לקוחות לפי עסקאות ומצב חשבון | Medium | G | J, F | נוסח V | סף עסקאות יחד עם סטטוס חשבון | [בלוג 6](https://datalemur.com/blog/payoneer-sql-interview-questions) |
| [Payoneer/6](../SQL-COMPANY-MAP.md#co-payoneer) | עסקאות לפי לקוח | Medium | G | D | נוסח V | לקוחות שטופלו בידי יותר מצוות אחד | [בלוג 9](https://datalemur.com/blog/payoneer-sql-interview-questions) |

<a id="co-pinterest"></a>

### Pinterest

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Pinterest/1](../SQL-COMPANY-MAP.md#co-pinterest) | User Concurrent Sessions | Hard | L | T | ראשוני P | חפיפה בין סשנים של משתמש | [DataLemur](https://datalemur.com/questions/concurrent-user-sessions) |

<a id="co-playtika"></a>

### Playtika

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E33](easy/QUESTIONS.md#e33) | ממוצע דירוג משחק לפי חודש | Easy | A | T | מוכן E | ממוצע דירוג משחק וחודש | [בלוג 1](https://datalemur.com/blog/playtika-sql-interview-questions) |
| [Playtika/2](../SQL-COMPANY-MAP.md#co-playtika) | רכישות בתוך משחק | Medium | P | A, O | נוסח V | משחק מוביל במכירות בכל יום ומודל נתונים | [בלוג 2](https://datalemur.com/blog/playtika-sql-interview-questions) |
| [Playtika/3](../SQL-COMPANY-MAP.md#co-playtika) | פעילות לקוחות | Medium | A | J, T | נוסח V | מדד פעילות משחק יומי | [בלוג 4](https://datalemur.com/blog/playtika-sql-interview-questions) |
| [Playtika/4](../SQL-COMPANY-MAP.md#co-playtika) | המרות מקמפיינים | Medium | I | H, J, ZF | נוסח V | שיעורי מעבר צפייה, עגלה ורכישה | [בלוג 6](https://datalemur.com/blog/playtika-sql-interview-questions) |
| [Playtika/5](../SQL-COMPANY-MAP.md#co-playtika) | המשחק הפופולרי לפי פעילות יומית | Medium | B | R, D, T, CT | נוסח V | ממוצע משתמשים יומיים ייחודיים ובחירת משחק מוביל | [בלוג 8](https://datalemur.com/blog/playtika-sql-interview-questions) |
| [Playtika/6](../SQL-COMPANY-MAP.md#co-playtika) | רכישות אחרונות במשחקים | Medium | P | J, T | נוסח V | פרטי רכישה אחרונה לכל לקוח | [בלוג 9](https://datalemur.com/blog/playtika-sql-interview-questions) |

<a id="co-postmates"></a>

### Postmates

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E34](easy/QUESTIONS.md#e34) | Customer Average Orders | Easy | A | D | מוכן E | מספר לקוחות ייחודיים וממוצע סכום להזמנה | [StrataScratch 1](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) · [נתוני דוגמה](https://www.stratascratch.com/blog/advanced-sql-interview-questions-you-must-know-how-to-answer) |

<a id="co-robinhood"></a>

### Robinhood

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E35](easy/QUESTIONS.md#e35) | Cities With Completed Trades | Easy | R | J, A, F, OQ | מוכן E | שלוש ערים לפי כמות עסקאות שהושלמו | [DataLemur](https://datalemur.com/questions/completed-trades) |

<a id="co-salesforce"></a>

### Salesforce

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Salesforce/1](../SQL-COMPANY-MAP.md#co-salesforce) | Average Deal Size (Part 2) | Medium | C | K, M, J | נוסח V | ממוצע הכנסה שנתית לפי פלח לקוח ובהצגה בעמודות; קיימת סתירה בדוגמה לגבי גרעין החוזים | [DataLemur](https://datalemur.com/questions/sql-average-deal-size-2) · [מקור נוסף](https://datalemur.com/blog/salesforce-sql-interview-questions) |

<a id="co-shopify"></a>

### Shopify

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E36](easy/QUESTIONS.md#e36) | Inactive 2024 Signups | Easy | Z | T, J | מוכן E | נרשמים ללא רכישות בכלל | [SQLQuokka 1](https://sqlquokka.in/sql-interview-questions/shopify) · [תרגול](https://sqlquokka.in/playground/inactive-2024-signups) |
| [Shopify/2](../SQL-COMPANY-MAP.md#co-shopify) | Average Days Between Orders | Medium | W | T, A | ראשוני P | פער ימים בין הזמנות עוקבות וממוצע | [SQLQuokka 2](https://sqlquokka.in/sql-interview-questions/shopify) |
| [Shopify/3](../SQL-COMPANY-MAP.md#co-shopify) | Ordered Purchase Funnel | Medium | H | W, I | ראשוני P | שלבי רכישה לפי סדר אירועים; המכנה טעון אימות | [SQLQuokka 3](https://sqlquokka.in/sql-interview-questions/shopify) |
| [Shopify/4](../SQL-COMPANY-MAP.md#co-shopify) | Quarterly Revenue Pivot by Category | Medium | Y | A, T | ראשוני P | הכנסות ברבעונים כעמודות לפי קטגוריה | [SQLQuokka 4](https://sqlquokka.in/sql-interview-questions/shopify) |

<a id="co-snapchat"></a>

### Snapchat

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Snapchat/1](../SQL-COMPANY-MAP.md#co-snapchat) | Sending vs. Opening Snaps | Medium | I | C, J | נוסח V | יחס זמני send/open לסך הפעילויות הרלוונטיות | [DataLemur](https://datalemur.com/questions/time-spent-snaps) |

<a id="co-snowflake"></a>

### Snowflake

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E47](easy/QUESTIONS.md#e47) | Webinar Popularity | Easy | I | C, T, M | מוכן E | אחוז אירועי וובינר בחודש | [DataLemur](https://datalemur.com/questions/snowflake-webinar-popularity) · [בלוג 3](https://datalemur.com/blog/snowflake-sql-interview-questions) |
| [Snowflake/2](../SQL-COMPANY-MAP.md#co-snowflake) | Marketing Touch Streak | Hard | L | W, T | ראשוני P | רצף אירועי שיווק | [DataLemur](https://datalemur.com/questions/marketing-touch-streak) |

<a id="co-spotify"></a>

### Spotify

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Spotify/1](../SQL-COMPANY-MAP.md#co-spotify) | Spotify Streaming History | Medium | A | J, CT, T | נוסח V | שילוב ספירה היסטורית עם ספירה נוספת עד מועד נתון; צבירה בין מקורות, לא חלון נע | [DataLemur](https://datalemur.com/questions/spotify-streaming-history) |

<a id="co-stripe"></a>

### Stripe

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Stripe/1](../SQL-COMPANY-MAP.md#co-stripe) | Repeated Payments | Medium | W | T, D | ראשוני P | תשלום חוזר בסמיכות לתשלום קודם | [DataLemur](https://datalemur.com/questions/repeated-payments) |

<a id="co-swiggy"></a>

### Swiggy

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Swiggy/1](../SQL-COMPANY-MAP.md#co-swiggy) | Supplier Inventory | Medium-Hard | L | T, W, G, CT | נוסח V | רצף ימים מתחת לסף מלאי לספק ולמוצר; סף אורך הרצף שונה בין שני פרסומים של המחבר | [Medium](https://medium.com/@mail2asimmanna/swiggy-data-analyst-sql-interview-question-74326969f5cc) · [מקור נוסף](https://medium.com/@mail2asimmanna/data-analyst-sql-questions-asked-in-swiggy-interview-dbe07b5e451f) |

<a id="co-taboola"></a>

### Taboola

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E09](easy/QUESTIONS.md#e09) | לקוחות לפי תבנית חיפוש | Easy | X | F | מוכן E | תבנית בתחילת שם וסינון עיר | [בלוג 8](https://datalemur.com/blog/taboola-sql-interview-questions) |
| [E37](easy/QUESTIONS.md#e37) | ממוצע קליקים לפריט תוכן | Easy | A | T | מוכן E | ממוצע קליקים לפריט בחודש מוגדר | [בלוג 6](https://datalemur.com/blog/taboola-sql-interview-questions) |
| [Taboola/3](../SQL-COMPANY-MAP.md#co-taboola) | קליקים מצטברים למפרסם | Medium | V | A, T | נוסח V | סכום מצטבר של קליקים לפי מפרסם | [בלוג 1](https://datalemur.com/blog/taboola-sql-interview-questions) |
| [Taboola/4](../SQL-COMPANY-MAP.md#co-taboola) | שיעור הקלקות בקמפיינים | Medium | I | A, T | נוסח V | CTR ממוצע לקמפיין בתקופה; כלל השקלול לבדיקה | [בלוג 4](https://datalemur.com/blog/taboola-sql-interview-questions) |

<a id="co-tesla"></a>

### Tesla

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E10](easy/QUESTIONS.md#e10) | Unfinished Parts | Easy | N | F | מוכן E | צעדי הרכבה חסרי תאריך סיום | [DataLemur](https://datalemur.com/questions/tesla-unfinished-parts) |

<a id="co-tiktok"></a>

### TikTok

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E38](easy/QUESTIONS.md#e38) | משך סרטון ממוצע | Easy | A | J | מוכן E | ממוצע משך וידאו לפי משתמש | [בלוג 6](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| [E48](easy/QUESTIONS.md#e48) | Second Day Confirmation | Easy | H | Z, D, J, T | מוכן E | התאמת אישור ליום השני והחרגת אישור ביום הראשון בגרסת העבודה | [DataLemur](https://datalemur.com/questions/second-day-confirmation) |
| [TikTok/3](../SQL-COMPANY-MAP.md#co-tiktok) | משתמשים פעילים במיוחד | Medium | G | A | נוסח V | סף סרטונים למשתמש | [בלוג 2](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| [TikTok/4](../SQL-COMPANY-MAP.md#co-tiktok) | משתמשים ואינטראקציות עם תוכן | Medium | R | A, J | נוסח V | חמשת מעלי הסרטונים המובילים לפי מדדי אינטראקציה | [בלוג 8](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| [TikTok/5](../SQL-COMPANY-MAP.md#co-tiktok) | אינטראקציות עם סרטונים | Medium | A | M, J | נוסח V | ממוצע, מקסימום, מינימום משך ושורש סכום לייקים | [בלוג 9](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| [TikTok/6](../SQL-COMPANY-MAP.md#co-tiktok) | מעורבות בסרטונים | Medium | P | T, D, OQ | נוסח V | סרטון מוביל למשתמש וליום; הכרעה בשוויון לפי זמן | [בלוג 10](https://datalemur.com/blog/tiktok-sql-interview-questions) |
| [TikTok/7](../SQL-COMPANY-MAP.md#co-tiktok) | Signup Activation Rate | Medium-Hard | I | C, J, ZF, D | נוסח V | שיעור הפעלה בקרב נרשמים, מניעת שכפול משתמש | [DataLemur](https://datalemur.com/questions/signup-confirmation-rate) |

<a id="co-twitter"></a>

### Twitter

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E49](easy/QUESTIONS.md#e49) | Histogram of Tweets | Easy | B | A, T, CT | מוכן E | היסטוגרמת כמות ציוצים לפי משתמש | [DataLemur](https://datalemur.com/questions/sql-histogram-tweets) |
| [Twitter/2](../SQL-COMPANY-MAP.md#co-twitter) | Tweets' Rolling Averages | Medium | V | T, A | נוסח V | ממוצע נע על פני שלושה ימים | [DataLemur](https://datalemur.com/questions/rolling-average-tweets) |
| [Twitter/3](../SQL-COMPANY-MAP.md#co-twitter) | User Session Activity | Medium | P | A, T, CT | נוסח V | דירוג לפי סכום משכי הסשנים לכל סוג סשן בתקופה | [DataLemur](https://datalemur.com/questions/user-session-activity) · [מקור נוסף](https://datalemur.com/blog/twitter-sql-interview-questions) |

<a id="co-uber"></a>

### Uber

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E11](easy/QUESTIONS.md#e11) | משתמשי Gmail | Easy | X | — | מוכן E | סינון דומיין דוא״ל | [בלוג 9](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/2](../SQL-COMPANY-MAP.md#co-uber) | User's Third Transaction | Medium | P | W, T | נוסח V | עסקה שלישית של כל משתמש | [DataLemur](https://datalemur.com/questions/sql-third-transaction) · [בלוג 1](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/3](../SQL-COMPANY-MAP.md#co-uber) | סוג הרכב הנפוץ | Medium | R | A, T | נוסח V | סוג רכב מוביל בשימוש בשנה | [בלוג 4](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/4](../SQL-COMPANY-MAP.md#co-uber) | שיעור המרה | Medium | I | H | ראשוני P | שיעור המרה של Uber; אוכלוסייה לבדיקה | [בלוג 6](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/5](../SQL-COMPANY-MAP.md#co-uber) | דירוג נהג לפי עיר | Medium | A | J | ראשוני P | ממוצע דירוג נהג בעיר | [בלוג 8](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/6](../SQL-COMPANY-MAP.md#co-uber) | 2nd Ride Delay | Medium-Hard | W | T, A | נוסח V | זיהוי נסיעה שנייה וחישוב זמן ממועד הרשמה | [DataLemur](https://datalemur.com/questions/2nd-ride-delay) · [בלוג 2](https://datalemur.com/blog/uber-sql-interview-questions) |
| [Uber/7](../SQL-COMPANY-MAP.md#co-uber) | תכנון מאגר נסיעות | Hard | O | — | ראשוני P | מידול מערכת נסיעות | [בלוג 10](https://datalemur.com/blog/uber-sql-interview-questions) |

<a id="co-unitedhealth"></a>

### UnitedHealth

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E50](easy/QUESTIONS.md#e50) | Patient Support Analysis (Part 1) | Easy | B | G, A, CT | מוכן E | ספירת מבוטחים לאחר סינון קבוצות לפי מספר שיחות | [DataLemur](https://datalemur.com/questions/frequent-callers) |
| [UnitedHealth/2](../SQL-COMPANY-MAP.md#co-unitedhealth) | Patient Support Analysis (Part 2) | Medium | I | C, N | ראשוני P | אחוז שיחות שלא סווגו | [DataLemur](https://datalemur.com/questions/uncategorized-calls-percentage) |
| [UnitedHealth/3](../SQL-COMPANY-MAP.md#co-unitedhealth) | Patient Support Analysis (Part 3) | Hard | W | T, D | נוסח V | ספירת מתקשרים ייחודיים עם שתי שיחות במרווח של עד שבעה ימים | [DataLemur](https://datalemur.com/questions/patient-call-history) |
| [UnitedHealth/4](../SQL-COMPANY-MAP.md#co-unitedhealth) | Patient Support Analysis (Part 4) | Hard | W | I, T | ראשוני P | שינוי בתקופות בכמות שיחות ארוכות | [DataLemur](https://datalemur.com/questions/long-calls-growth) |

<a id="co-verizon"></a>

### Verizon

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Verizon/1](../SQL-COMPANY-MAP.md#co-verizon) | International Call Percentage | Medium | I | J, C | ראשוני P | שיעור שיחות בינלאומיות לפי התאמת מדינה | [DataLemur](https://datalemur.com/questions/international-call-percentage) |

<a id="co-visa"></a>

### Visa

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E39](easy/QUESTIONS.md#e39) | ApplePay Volume | Easy | C | A, X | מוכן E | סכום מותנה של Apple Pay, כולל סוחרים ללא עסקאות כאלה | [DataLemur](https://datalemur.com/questions/apple-pay-volume) · [בלוג 1](https://datalemur.com/blog/visa-sql-interview-questions) |
| [Visa/2](../SQL-COMPANY-MAP.md#co-visa) | Monthly Merchant Balance | Hard | V | T, A | ראשוני P | יתרה חודשית לסוחר; האם יתרה מצטברת לבדיקה | [DataLemur](https://datalemur.com/questions/sql-monthly-merchant-balance) |

<a id="co-walmart"></a>

### Walmart

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Walmart/1](../SQL-COMPANY-MAP.md#co-walmart) | Histogram of Users and Purchases | Medium | P | A, T, CT | נוסח V | כמות מוצרים של משתמש בתאריך העסקה האחרון שלו | [DataLemur](https://datalemur.com/questions/histogram-users-purchases) |
| [Walmart/2](../SQL-COMPANY-MAP.md#co-walmart) | Frequently Purchased Pairs | Medium | U | A | ראשוני P | זוגות מוצרים שנרכשו יחד | [DataLemur](https://datalemur.com/questions/frequently-purchased-pairs) |

<a id="co-wayfair"></a>

### Wayfair

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Wayfair/1](../SQL-COMPANY-MAP.md#co-wayfair) | Y-on-Y Growth Rate | Medium | W | I, T, A, CT | ראשוני P | צמיחה שנתית ביחס לשנה קודמת | [DataLemur](https://datalemur.com/questions/yoy-growth-rate) |

<a id="co-wix"></a>

### Wix

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E12](easy/QUESTIONS.md#e12) | משתמשים לפי דומיין | Easy | X | — | מוכן E | סינון דומיין דוא״ל | [בלוג 6](https://datalemur.com/blog/wix-sql-interview-questions) |
| [E40](easy/QUESTIONS.md#e40) | ממוצע דירוג מוצר לפי חודש | Easy | A | T | מוכן E | ממוצע דירוג מוצר וחודש קלנדרי | [בלוג 1](https://datalemur.com/blog/wix-sql-interview-questions) |
| [Wix/3](../SQL-COMPANY-MAP.md#co-wix) | שיעור הקלקה במודעות | Medium | I | A | ראשוני P | שיעור הקלקה למודעות | [בלוג 2](https://datalemur.com/blog/wix-sql-interview-questions) |
| [Wix/4](../SQL-COMPANY-MAP.md#co-wix) | שיא הביקורים היומי לפי תבנית | Medium | B | R, T, CT | נוסח V | כמות ביקורים יומית ושיא לכל תבנית; רמת פירוט לבדיקה | [בלוג 4](https://datalemur.com/blog/wix-sql-interview-questions) |
| [Wix/5](../SQL-COMPANY-MAP.md#co-wix) | חמשת הלקוחות המובילים | Medium | R | A, J, T, OQ | נוסח V | חמשת הלקוחות לפי כמות רכישות בשנה | [בלוג 8](https://datalemur.com/blog/wix-sql-interview-questions) |
| [Wix/6](../SQL-COMPANY-MAP.md#co-wix) | הכנסות והנחות | Medium | M | A | נוסח V | חישוב הכנסות ברוטו, הנחות ונטו לפי מוצר | [בלוג 9](https://datalemur.com/blog/wix-sql-interview-questions) |

<a id="co-yelp"></a>

### Yelp

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E51](easy/QUESTIONS.md#e51) | Top Rated Businesses | Easy | I | C, M | מוכן E | מספר ואחוז עסקים עם דירוג ארבע או חמש | [DataLemur](https://datalemur.com/questions/sql-top-businesses) · [בלוג 1](https://datalemur.com/blog/yelp-sql-interview-questions) |

<a id="co-zillow"></a>

### Zillow

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Zillow/1](../SQL-COMPANY-MAP.md#co-zillow) | Cities With the Most Expensive Homes | Medium | R | A | ראשוני P | ערים לפי מחירי בתים; הגדרת מדד לבדיקה | [StrataScratch 3](https://www.stratascratch.com/blog/sql-interview-questions-you-must-prepare-the-ultimate-guide) |

<a id="co-zomato"></a>

### Zomato

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [Zomato/1](../SQL-COMPANY-MAP.md#co-zomato) | Swapped Food Delivery | Medium | W | K | ראשוני P | החלפת שורות סמוכות וטיפול בשורה אחרונה | [DataLemur](https://datalemur.com/questions/sql-swapped-food-delivery) |

<a id="co-ebay"></a>

### eBay

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E21](easy/QUESTIONS.md#e21) | Highest Number of Products | Easy | R | A, OQ | מוכן E | שלושה לקוחות לפי ספירה עם שובר שוויון סכום | [DataLemur](https://datalemur.com/questions/sql-highest-products) · [בלוג 1](https://datalemur.com/blog/ebay-sql-interview-questions) |

<a id="co-monday-com"></a>

### monday.com

| מזהה | תרגיל | קושי | מרכזית | משלימות | בסיס | מה נדרש / אי־ודאות | מקור |
|---|---|---|---|---|---|---|---|
| [E07](easy/QUESTIONS.md#e07) | איתור פרטי לקוח | Easy | X | — | מוכן E | חיפוש tech בשם חברה | [בלוג 8](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/2](../SQL-COMPANY-MAP.md#co-monday-com) | יחס משתמשים פעילים ללא פעילים | Medium | I | C, A | נוסח V | יחס פעילים/לא פעילים לפי סביבת עבודה | [בלוג 2](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/3](../SQL-COMPANY-MAP.md#co-monday-com) | המרות מהקלקות | Medium | I | A, J, D, ZF | נוסח V | יחס צופים וממירים ייחודיים ממקורות נפרדים | [בלוג 4](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/4](../SQL-COMPANY-MAP.md#co-monday-com) | זמן עבודה על פרויקטים לפי צוות | Medium | J | A | נוסח V | זמן פרויקט ממוצע לפי צוות | [בלוג 6](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/5](../SQL-COMPANY-MAP.md#co-monday-com) | הוצאות לקוח לפי פרויקט | Medium | J | A | נוסח V | הוצאות לקוח לפי פרויקט | [בלוג 9](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/6](../SQL-COMPANY-MAP.md#co-monday-com) | נתוני זמן בפרויקט | Medium | B | A, M, T, CT | נוסח V | אגרגציה יומית ואז מדדים על התוצאה ברמת פרויקט | [בלוג 11](https://datalemur.com/blog/monday-com-sql-interview-questions) |
| [monday.com/7](../SQL-COMPANY-MAP.md#co-monday-com) | משתמשים מובילים | Hard | S | Q, B, T, CT | נוסח V | סף אחוזון 95 על מספר פרויקטים למשתמש | [בלוג 1](https://datalemur.com/blog/monday-com-sql-interview-questions) |

## הערות איכות

- מקור Salesforce שנמצא בפומבי כולל סתירה בין ההנחה של חוזה אחד ללקוח לבין רשומות הדוגמה. יש לקבע גרעין חישוב לפני הכנת התרגיל.
- מקורות Swiggy של אותו מחבר שונים בשאלה האם מדובר בשני ימים או ביותר משני ימים; יש לקבע זאת לפני הכנה.
- Adobe/1 ו־Oracle/2 סווגו לפי חלופות משניות, ולא נטען לנוסח מקורי.
- Airbnb/1 ו־Bloomberg/3 נשארו ללא סיווג מרכזי. אין להשלים פרטים באמצעות ניחוש.
- דירוג כל השאלות שאינן Easy לא נפתח מחדש. לפני הכנת Medium יש לוודא מחדש דרישה, סכמה, רמת פירוט, מיון, מקרי קצה ורמת קושי.
