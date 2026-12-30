# ביקורת רוחבית · משפחות 1–9

[מסלול הלימוד](LEARNING-PATH.md) · [מפת מעבר](MIGRATION.md) · [שיטת הביקורת](PEDAGOGICAL-REVIEW-METHODOLOGY.md)

179 שאלות בתשע משפחות. במסלול 127 שאלות ייחודיות (109 ליבה ו־18 שילוב) ועוד שלושה מימושים חוזרים. 52 שאלות חיזוק לבחירה. [שלב 2](stage-2/README.md) מוסיף שבע שאלות חדשות, ובסך הכול 134 שאלות ייחודיות במסלול המורחב ו־186 במאגר כולו.

| נקודת מעבר | מה לבדוק לפני שממשיכים |
|---|---|
| 1.23 ← 1.24 ← 1.42 | ספירת הזמנות שונות מגינה על הספירה. מקסימום משמר סכום קבוע בתוך הזמנה יחידה. כשיש שני מקורות מרובים מסכמים כל אחד בנפרד לפני החיבור. |
| 1.29 ← 2.1 ← 2.12 | הסבירו אם תוצאת הביניים היא טבלה, מספר משותף או ערך שתלוי ברשומה החיצונית. |
| 6.9 ← 2.13 ← 8.3 | הכריעו מה קודם במקרה של תאריך זהה. את חלופת החלון של 2.13 כדאי לקרוא אחרי לימוד המסגרות ב־8.5. |
| 7.6 ← 9.1 ← 9.10 | חודש ריק בין שני חודשים פעילים צריך להישאר בציר עד חישוב השינוי. |
| 6.15 ← N3 | בדקו שמוצר שלא יוצג עדיין תורם לסך הקטגוריה. |
| N4 ← N5 ← N6 ← N7 | התחילו בהתאמה לנקודת זמן, עברו לבסיס קבוע ואז למכנה שמשתנה לפי אופק. בסיום ודאו שהדקות נשמרות בפיצול בין ימים. |

### בדיקות בגרסה הקודמת לפני שינוי הרצף

כל 104 הפתרונות הראשיים שונים בטקסט לאחר הסרת רווחים. אין בכך הוכחה שכל החלטה ייחודית. החזרות המכוונות מפורטות בהמשך. קישורים פנימיים נבדקו, ובמפת התלויות לא נמצאה תלות מוקדמת בתרגיל חיזוק או בשאלה מאוחרת במסלול הראשי.

בבדיקה מקומית של 104 פתרונות ו־32 חלופות, SQLGlot המיר את הקוד ל־DuckDB. הנתונים כללו 30 לקוחות, 1,249 הזמנות מ־2024 עד 2026, הזמנות ללא פריטים, ניסיונות לא משויכים וביקורי בוטים. כל החלופות החזירו אותן שורות כמו הפתרונות הראשיים, כולל כפילויות וללא בדיקת מיון. ב־1.7 הומרה חצות לתאריך להשוואה עקב הבדל טיפוסים במנוע המקומי.

שבע ההשלמות נבדקו בנפרד על מקרי הדוגמה ב[פתרונות](stage-2/SOLUTIONS.md). הבדיקה אינה הרצה ישירה ב־BigQuery או מדידת הצלחה של לומדים. התאמה בין שתי חלופות אינה מוכיחה שהן עונות על כל מקרה אפשרי.

### שינוי הרצף במשפחה 1

המעבר מ־1.29 ל־1.7 קטע את הרצף הרב־שלבי. 1.7 סמוכה כעת ל־1.5. שמונה תרגילי חיזוק משמשים להקניה וליישום במסלול, ולפני 1.34 נוסף [תרגיל גישור](family-01-aggregations/QUESTIONS.md#q33). הסדר מעודכן גם ב[ביקורת המשפחה](family-01-aggregations/PEDAGOGICAL-REVIEW.md). לא נמדדה עדיין התקדמות לומדים ברצף החדש.

## סיווג והיקף

| משפחה | ליבה | שילוב | חיזוק | סך הכול |
|---|---:|---:|---:|---:|
| 1 · אגרגציות | 31 | 3 | 13 | 47 |
| 2 · השוואה והצמדה של מדדים מחושבים | 13 | 2 | 3 | 18 |
| 3 · קיום והיעדר פעילות | 11 | 2 | 8 | 21 |
| 4 · הצמדה והשוואה למדדים באמצעות חלון | 12 | 1 | 1 | 14 |
| 5 · שיעורים ויחסים | 12 | 2 | 9 | 23 |
| 6 · דירוג ובחירת רשומות | 12 | 2 | 12 | 26 |
| 7 · השלמת אוכלוסייה | 6 | 2 | 2 | 10 |
| 8 · רצף אירועים | 6 | 2 | 2 | 10 |
| 9 · סדרות זמן | 6 | 2 | 2 | 10 |
| **סך הכול** | **109** | **18** | **52** | **179** |

## חפיפות שמצדיקות השוואה

| שאלות | הבחנה | המלצה |
|---|---|---|
| [1.10](family-01-aggregations/QUESTIONS.md#q10) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | רשימת לקוחות לעומת מספר הלקוחות ברשימה. | לשמור את שתיהן. לבדוק את תוצאת הביניים לפני הספירה. |
| [1.20](family-01-aggregations/QUESTIONS.md#q20) · [1.12](family-01-aggregations/QUESTIONS.md#q12) | האם צריך את כל ההזמנות או רק את הגדולות? | 1.12 לחיזוק אם הסינון מוחק מדד נדרש. |
| [1.22](family-01-aggregations/QUESTIONS.md#q22) · [1.23](family-01-aggregations/QUESTIONS.md#q23) · [1.24](family-01-aggregations/QUESTIONS.md#q24) | אותו חיבור משנה את הסיכון לפי מה שמסכמים. | כל השלוש בליבה. יש הבדל בין יחידות, מזהים וסכום קבוע. |
| [1.34](family-01-aggregations/QUESTIONS.md#q34) · [1.35](family-01-aggregations/QUESTIONS.md#q35) | אותה התפלגות במקור אחר. | 1.35 במסלול להעברת הדפוס לביקורים. |
| [2.1](family-02-reference-metrics/QUESTIONS.md#q1) · [2.22](family-02-reference-metrics/QUESTIONS.md#q22) · [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · [2.23](family-02-reference-metrics/QUESTIONS.md#q23) | הסף זהה בתוך כל זוג ורק הפלט משתנה. | לפתור 2.1 ו־2.4. שתי הספירות הן בדיקות חזרה. |
| [2.9](family-02-reference-metrics/QUESTIONS.md#q9) · [4.7](family-04-window-metrics/QUESTIONS.md#q7) | אותה שאלה עסקית, מימוש בחיבור לעומת חלון. | להשאיר את שתיהן כדי ללמוד מתי שתי הדרכים שקולות. |
| [4.12](family-04-window-metrics/QUESTIONS.md#q12) · [4.9](family-04-window-metrics/QUESTIONS.md#q9) | משקל לקונה לעומת משקל להזמנה. | לחזור אם מתבלבלים בין ממוצע הזמנות לממוצע לקונים. |
| [3.4](family-03-existence/QUESTIONS.md#q4) · [3.5](family-03-existence/QUESTIONS.md#q5) | אפס רכישות יכול לעמוד בתנאי הראשון בלבד. | לפתור 3.5 ולהשתמש ב־3.4 לבירור מקרי קצה. |
| [3.11](family-03-existence/QUESTIONS.md#q11) · [3.12](family-03-existence/QUESTIONS.md#q12) | שתי עדויות על אותו לקוח או אותה הזמנה. | לפתור את שתיהן ולבדוק לקוח שקנה בשני סלים. |
| [3.9](family-03-existence/QUESTIONS.md#q9) · [5.7](family-05-ratios/QUESTIONS.md#q7) | אותו חיתוך לקוחות, הפעם ביחס לשנת בסיס. | 5.7 היא חיזוק. את בחירת המכנה לומדים ב־5.6. |
| [5.14](family-05-ratios/QUESTIONS.md#q14) · [5.15](family-05-ratios/QUESTIONS.md#q15) | ניסיון תשלום לעומת לקוח. | זוג ליבה אחרי 5.13, במיוחד כשיש כישלונות חוזרים. |
| [6.3](family-06-ranking/QUESTIONS.md#q3) · [6.4](family-06-ranking/QUESTIONS.md#q4) · [6.5](family-06-ranking/QUESTIONS.md#q5) · [6.6](family-06-ranking/QUESTIONS.md#q6) · [6.7](family-06-ranking/QUESTIONS.md#q7) · [6.8](family-06-ranking/QUESTIONS.md#q8) | אותן שלוש שיטות דירוג באוכלוסייה אחת או בקבוצות. | לפתור 6–8. במקרה של קושי לחזור למקבילה הכללית 3–5. |
| [6.11](family-06-ranking/QUESTIONS.md#q11) · [6.12](family-06-ranking/QUESTIONS.md#q12) · [6.25](family-06-ranking/QUESTIONS.md#q25) · [6.26](family-06-ranking/QUESTIONS.md#q26) | סינון לפני הבחירה או אחריה. | לפתור 11–12 ולשמור 25–26 למבחן חוזר על מדד מחושב. |
| 3.1, 7.3 | סינון לפי פעילות מול שמירת כל הקבוצות | השוו למקור 38 שהועבר ל־7.3. |
| 6.9, 8.5 | בחירת שורה אחרונה מול הצמדת ערכה לכל השורות | בדקו את מספר שורות הפלט. |
| 8.1, 9.1 | אירוע קודם מול חודש קלנדרי קודם | בשני נדרש לוח מלא. |
| 9.5, 9.6 | שבעה ימי פעילות מול שבעה ימים קלנדריים | בדקו על מקור עם ימים חסרים. |

## תלויות ופערים

- לפני 1.27 הסבירו כיצד LEFT JOIN שומר לקוח ללא התאמה. לפני 1.42 ודאו שמובן מדוע חיבור ישיר לשני מקורות מרובים מכפיל שורות.
- ב־1.29 השוו CTE לטבלה נגזרת ב־FROM. ב־2.1 וב־2.3 משתמשים בערך יחיד בסינון שורה וקבוצה. ב־2.12 מופיעה שאילתת משנה מתואמת. חזרו לחלופה המתואמת ב־2.9 לאחר 2.12.
- 2.13 נלמדת אחרי 6.9 בגלל הצורך להכריע בסדר של הזמנות מאותו יום. מסגרת החלון מופיעה בחלופה.
- לפעולות על קבוצות ולסיכון של NOT IN עם ערך חסר קראו את החלופות של 3.6, 3.9, 3.10 ו־3.15.
- שאילתת משנה סקלרית ב־SELECT מוצגת בחלופה המתואמת של 7.1 ובפתרון הראשי הלא מתואם של 7.2. עיגול מכסה באמצעות CEIL מופיע בחיזוק 6.20.
- המסלול טרם תוקף מול ביצועי הלומד בכל השאלות או מול מדגם ראיונות. בדיקות קוד מקומיות אינן אימות מול נתוני הפרויקט.

## חישובים רב־שלביים

ב־7.10 מסכמים הכנסות וכישלונות באופן עצמאי. ב־8.8 מחשבים חלון מעל דגל שהתקבל מחלון קודם. ב־9.10 משלבים בין שני המבנים. רצף התלות הארוך שם הוא ערוצים או חודשים, לוח עם הכנסה, יחס, ערך קודם, שינוי ולבסוף דירוג. יש חמש רמות CTE לפני הפלט. מספר הרמות מתאר את הפתרון המוצג ואינו יעד לתלמיד.

## כיסוי טכני

הספירה לפי תגי הכלים במיפוי הפרטני, כולל חלופות. שלושת המימושים החוזרים אינם נספרים כשאלות נוספות. במשפחה 2 מתרגלים בנפרד גם שאילתה סקלרית ב־SELECT וטבלה נגזרת ב־FROM.

| כלי | שאלה ראשונה במסלול עם התג | במסלול | בחיזוק |
|---|---|---:|---:|
| `AVG` | [1.2](family-01-aggregations/SOLUTIONS.md#q2) | 34 | 6 |
| `CASE / IF` | [1.14](family-01-aggregations/SOLUTIONS.md#q14) | 15 | 3 |
| `CEIL` | — | 0 | 1 |
| `COALESCE` | [1.40](family-01-aggregations/SOLUTIONS.md#q40) | 18 | 5 |
| `COUNT` | [1.1](family-01-aggregations/SOLUTIONS.md#q1) | 47 | 23 |
| `COUNTIF` | [1.13](family-01-aggregations/SOLUTIONS.md#q13) | 18 | 12 |
| `CROSS JOIN` | [2.1](family-02-reference-metrics/SOLUTIONS.md#q1) | 9 | 2 |
| `CTE` | [1.28](family-01-aggregations/SOLUTIONS.md#q28) | 73 | 21 |
| `CUME_DIST` | [6.19](family-06-ranking/SOLUTIONS.md#q19) | 1 | 0 |
| `DATE_DIFF` | [8.2](family-08-event-sequences/SOLUTIONS.md#q2) | 4 | 0 |
| `DATE_TRUNC` | [1.6](family-01-aggregations/SOLUTIONS.md#q6) | 15 | 4 |
| `DENSE_RANK` | [6.8](family-06-ranking/SOLUTIONS.md#q8) | 2 | 2 |
| `DISTINCT` | [1.3](family-01-aggregations/SOLUTIONS.md#q3) | 26 | 6 |
| `EXCEPT` | [3.10](family-03-existence/SOLUTIONS.md#q10) | 1 | 0 |
| `EXISTS` | [3.1](family-03-existence/SOLUTIONS.md#q1) | 15 | 8 |
| `EXTRACT` | [1.7](family-01-aggregations/SOLUTIONS.md#q7) | 1 | 2 |
| `FIRST_VALUE` | [8.5](family-08-event-sequences/SOLUTIONS.md#q5) | 1 | 0 |
| `FROM (…)` | [1.28](family-01-aggregations/SOLUTIONS.md#q28) | 11 | 2 |
| `GENERATE_DATE_ARRAY` | [7.5](family-07-population/SOLUTIONS.md#q5) | 11 | 2 |
| `GROUP BY` | [1.5](family-01-aggregations/SOLUTIONS.md#q5) | 77 | 28 |
| `HAVING` | [1.10](family-01-aggregations/SOLUTIONS.md#q10) | 13 | 7 |
| `IN (…)` | [3.6](family-03-existence/SOLUTIONS.md#q6) | 2 | 0 |
| `INTERSECT` | [3.9](family-03-existence/SOLUTIONS.md#q9) | 1 | 0 |
| `IS NOT DISTINCT FROM` | [2.11](family-02-reference-metrics/SOLUTIONS.md#q11) | 9 | 0 |
| `JOIN` | [1.21](family-01-aggregations/SOLUTIONS.md#q21) | 60 | 21 |
| `LAG` | [8.1](family-08-event-sequences/SOLUTIONS.md#q1) | 8 | 3 |
| `LAST_VALUE` | [8.5](family-08-event-sequences/SOLUTIONS.md#q5) | 1 | 0 |
| `LEAD` | [8.2](family-08-event-sequences/SOLUTIONS.md#q2) | 2 | 0 |
| `LEFT JOIN` | [1.27](family-01-aggregations/SOLUTIONS.md#q27) | 25 | 9 |
| `LIMIT` | [6.1](family-06-ranking/SOLUTIONS.md#q1) | 1 | 1 |
| `MAX/MIN` | [1.24](family-01-aggregations/SOLUTIONS.md#q24) | 7 | 2 |
| `NOT EXISTS` | [3.2](family-03-existence/SOLUTIONS.md#q2) | 6 | 6 |
| `NOT IN` | [3.6](family-03-existence/SOLUTIONS.md#q6) | 1 | 0 |
| `NTILE` | [6.17](family-06-ranking/SOLUTIONS.md#q17) | 1 | 1 |
| `NULL` | [1.16](family-01-aggregations/SOLUTIONS.md#q16) | 31 | 4 |
| `OVER` | [4.1](family-04-window-metrics/SOLUTIONS.md#q1) | 44 | 16 |
| `PARTITION BY` | [4.2](family-04-window-metrics/SOLUTIONS.md#q2) | 32 | 9 |
| `PERCENTILE_CONT` | — | 0 | 1 |
| `PERCENTILE_DISC` | — | 0 | 1 |
| `PERCENT_RANK` | [6.18](family-06-ranking/SOLUTIONS.md#q18) | 1 | 0 |
| `QUALIFY` | [4.7](family-04-window-metrics/SOLUTIONS.md#q7) | 18 | 9 |
| `RANGE` | [9.6](family-09-time-series/SOLUTIONS.md#q6) | 1 | 0 |
| `RANK` | [6.7](family-06-ranking/SOLUTIONS.md#q7) | 4 | 2 |
| `ROWS` | [2.13](family-02-reference-metrics/SOLUTIONS.md#q13) | 8 | 0 |
| `ROW_NUMBER` | [6.6](family-06-ranking/SOLUTIONS.md#q6) | 6 | 7 |
| `SAFE_DIVIDE` | [4.14](family-04-window-metrics/SOLUTIONS.md#q14) | 18 | 13 |
| `SELECT (…)` | [2.29](family-02-reference-metrics/SOLUTIONS.md#q29) | 3 | 0 |
| `STRUCT` | — | 0 | 1 |
| `SUM` | [1.2](family-01-aggregations/SOLUTIONS.md#q2) | 51 | 21 |
| `UNION` | [3.15](family-03-existence/SOLUTIONS.md#q15) | 1 | 0 |
| `UNION ALL` | [1.33](family-01-aggregations/SOLUTIONS.md#q33) | 1 | 0 |
| `UNIX_DATE` | [9.6](family-09-time-series/SOLUTIONS.md#q6) | 1 | 0 |
| `UNNEST` | [7.5](family-07-population/SOLUTIONS.md#q5) | 11 | 3 |
| `WHERE / HAVING (…)` | [2.1](family-02-reference-metrics/SOLUTIONS.md#q1) | 10 | 5 |
| `WINDOW` | [8.10](family-08-event-sequences/SOLUTIONS.md#q10) | 2 | 0 |

## מיפוי פרטני

הקשרים מציינים דרישת קדם או תרגיל קרוב להשוואה.

### 1 · אגרגציות

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [1.1](family-01-aggregations/QUESTIONS.md#q1) · היקף הזמנות | קובעים מה נספר ואיזו שנה נכללת | — | `COUNT` |
| [1.2](family-01-aggregations/QUESTIONS.md#q2) · הכנסה שנתית ושווי הזמנה ממוצע | סכום וממוצע של אותה אוכלוסייה | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `SUM`, `AVG` |
| [1.3](family-01-aggregations/QUESTIONS.md#q3) · מספר קונים | ספירת לקוחות שונים כשהמזהה חוזר | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `COUNT`, `DISTINCT` |
| [1.4](family-01-aggregations/QUESTIONS.md#q4) · היקף רכישות יקרות | סינון סכום שקיים כבר ברשומה. להשוות ל־1.30 | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `COUNT` |
| [1.5](family-01-aggregations/QUESTIONS.md#q5) · פעילות לקוחות | מעבר משורה כוללת לשורה לקונה | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `COUNT`, `GROUP BY` |
| [1.6](family-01-aggregations/QUESTIONS.md#q6) · הכנסות חודשיות | קיבוץ לפי חודש ושמירת זהות השנה לפני קיבוץ לפי לקוח וחודש | [1.5](family-01-aggregations/QUESTIONS.md#q5) | `SUM`, `GROUP BY`, `DATE_TRUNC` |
| [1.7](family-01-aggregations/QUESTIONS.md#q7) · פעילות חודשית לפי לקוח | שני מפתחות עצמאיים לשורה. לשלב לפני התפלגויות | [1.5](family-01-aggregations/QUESTIONS.md#q5) · [1.6](family-01-aggregations/QUESTIONS.md#q6) | `COUNT`, `SUM`, `GROUP BY`, `DATE_TRUNC`, `EXTRACT` |
| [1.8](family-01-aggregations/QUESTIONS.md#q8) · פרופיל רכישות | כמה מדדים באותה קבוצה | [1.2](family-01-aggregations/QUESTIONS.md#q2) · [1.5](family-01-aggregations/QUESTIONS.md#q5) | `COUNT`, `SUM`, `AVG`, `GROUP BY` |
| [1.9](family-01-aggregations/QUESTIONS.md#q9) · כמות יחידות לפי מוצר | סכימת כמויות במקום ספירת שורות פריט | [1.2](family-01-aggregations/QUESTIONS.md#q2) | `SUM`, `GROUP BY` |
| [1.10](family-01-aggregations/QUESTIONS.md#q10) · רשימת קונים חוזרים | מעבר מסינון הזמנה לסינון לקוח לפי מספר הזמנות | [1.5](family-01-aggregations/QUESTIONS.md#q5) | `COUNT`, `GROUP BY`, `HAVING` |
| [1.11](family-01-aggregations/QUESTIONS.md#q11) · קונים פעילים בעלי הוצאה גבוהה | שני תנאים מצטברים על קבוצה אחת | [1.10](family-01-aggregations/QUESTIONS.md#q10) | `COUNT`, `SUM`, `GROUP BY`, `HAVING` |
| [1.12](family-01-aggregations/QUESTIONS.md#q12) · לקוחות עם שלוש הזמנות גדולות לפחות | כאן ניתן להסיר מראש הזמנות קטנות. זוג אבחוני מול 1.20 | [1.20](family-01-aggregations/QUESTIONS.md#q20) | `COUNT`, `SUM`, `GROUP BY`, `HAVING`, `CASE / IF`, `COUNTIF` |
| [1.13](family-01-aggregations/QUESTIONS.md#q13) · התפלגות סכומי הזמנות | פיצול ספירה לפי תנאי בלי להעלים שורות | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `COUNTIF` |
| [1.14](family-01-aggregations/QUESTIONS.md#q14) · קונים לפי סכום הזמנה | ספירה ייחודית מותנית כאשר לקוח שייך לשני צדדים | [1.3](family-01-aggregations/QUESTIONS.md#q3) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `DISTINCT`, `CASE / IF` |
| [1.15](family-01-aggregations/QUESTIONS.md#q15) · הכנסות לפי סכום הזמנה | סכימת ערכים לפי תנאי. להבחין בין סכום לאפס ובין ממוצע לערך חסר | [1.2](family-01-aggregations/QUESTIONS.md#q2) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `SUM`, `CASE / IF` |
| [1.16](family-01-aggregations/QUESTIONS.md#q16) · שווי לפי מדרגת הזמנה | הסיבה שאפס משנה ממוצע מותנה | [1.2](family-01-aggregations/QUESTIONS.md#q2) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `AVG`, `CASE / IF`, `NULL` |
| [1.17](family-01-aggregations/QUESTIONS.md#q17) · שיעור הזמנות גדולות | חישוב יחס בסיסי. נלמד לעומק ב־5.2 | [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `COUNTIF`, `SAFE_DIVIDE` |
| [1.18](family-01-aggregations/QUESTIONS.md#q18) · מדרגות הזמנה חודשיות | פיצול מותנה בתוך חודש | [1.5](family-01-aggregations/QUESTIONS.md#q5) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `GROUP BY`, `COUNTIF`, `DATE_TRUNC` |
| [1.19](family-01-aggregations/QUESTIONS.md#q19) · תוצאות ניסיונות תשלום | ספירת ניסיונות כשמזהה ההזמנה עלול להיות חסר. ראו גם 3.6 | [1.13](family-01-aggregations/QUESTIONS.md#q13) | `GROUP BY`, `COUNTIF` |
| [1.20](family-01-aggregations/QUESTIONS.md#q20) · קונים עם הזמנות גדולות | שמירת כלל ההזמנות כאשר תנאי הזכאות מתייחס לחלקן | [1.10](family-01-aggregations/QUESTIONS.md#q10) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `GROUP BY`, `HAVING`, `COUNTIF` |
| [1.21](family-01-aggregations/QUESTIONS.md#q21) · הכנסה לפי ערוץ | חיבור מאפיין של הלקוח לכל הזמנה ובדיקת מספר ההתאמות | [1.5](family-01-aggregations/QUESTIONS.md#q5) | `SUM`, `GROUP BY`, `JOIN` |
| [1.22](family-01-aggregations/QUESTIONS.md#q22) · יחידות שנרכשו לפי לקוח | סכימת יחידות מן הצד המרובה בחיבור | [1.21](family-01-aggregations/QUESTIONS.md#q21) | `SUM`, `GROUP BY`, `JOIN` |
| [1.23](family-01-aggregations/QUESTIONS.md#q23) · מספר הזמנות המכילות פריטים | ספירת הזמנות פעם אחת על אף ריבוי פריטים | [1.3](family-01-aggregations/QUESTIONS.md#q3) · [1.22](family-01-aggregations/QUESTIONS.md#q22) | `COUNT`, `DISTINCT`, `GROUP BY`, `JOIN` |
| [1.24](family-01-aggregations/QUESTIONS.md#q24) · סכום הזמנה וכמות יחידות | שחזור ערך קבוע להזמנה לצד סכימת כמויות | [1.22](family-01-aggregations/QUESTIONS.md#q22) | `SUM`, `MAX/MIN`, `GROUP BY`, `JOIN` |
| [1.25](family-01-aggregations/QUESTIONS.md#q25) · הזמנות לפי ערוץ גיוס | ספירה מותנית בחיבור לערוץ | [1.13](family-01-aggregations/QUESTIONS.md#q13) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `GROUP BY`, `COUNTIF`, `JOIN` |
| [1.26](family-01-aggregations/QUESTIONS.md#q26) · יחידות לפי קטגוריה | הרחבת תנאי על פריטים לקטגוריה | [1.13](family-01-aggregations/QUESTIONS.md#q13) · [1.22](family-01-aggregations/QUESTIONS.md#q22) | `SUM`, `GROUP BY`, `CASE / IF`, `JOIN` |
| [1.27](family-01-aggregations/QUESTIONS.md#q27) · הזמנות לפי מחיר יחידה | שימור הזמנות בלי פריטים לפני ספירה ייחודית מותנית. לבדוק את LEFT JOIN | [1.14](family-01-aggregations/QUESTIONS.md#q14) · [1.23](family-01-aggregations/QUESTIONS.md#q23) | `COUNT`, `DISTINCT`, `GROUP BY`, `CASE / IF`, `JOIN`, `LEFT JOIN` |
| [1.28](family-01-aggregations/QUESTIONS.md#q28) · הוצאה שנתית ממוצעת לקונה | ממוצע סכומים והיכרות עם CTE | [1.2](family-01-aggregations/QUESTIONS.md#q2) · [1.5](family-01-aggregations/QUESTIONS.md#q5) | `SUM`, `AVG`, `GROUP BY`, `CTE`, `FROM (…)` |
| [1.29](family-01-aggregations/QUESTIONS.md#q29) · קונים חוזרים | ספירת הקבוצות שסוננו. ללמוד גם את החלופה ב־FROM | [1.10](family-01-aggregations/QUESTIONS.md#q10) · [1.28](family-01-aggregations/QUESTIONS.md#q28) | `COUNT`, `GROUP BY`, `COUNTIF`, `CTE`, `HAVING`, `FROM (…)` |
| [1.30](family-01-aggregations/QUESTIONS.md#q30) · מספר קונים בעלי הוצאה גבוהה | ספירת לקוחות אחרי צבירת סכומים במקום הזמנות | [1.29](family-01-aggregations/QUESTIONS.md#q29) | `SUM`, `GROUP BY`, `COUNTIF`, `CTE`, `COUNT`, `HAVING`, `FROM (…)` |
| [1.31](family-01-aggregations/QUESTIONS.md#q31) · פילוח קונים לפי הוצאה | אותן אוכלוסיות מוצגות בעמודות. הספים שונים | [1.13](family-01-aggregations/QUESTIONS.md#q13) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | `SUM`, `GROUP BY`, `COUNTIF`, `CTE`, `FROM (…)` |
| [1.32](family-01-aggregations/QUESTIONS.md#q32) · מספר לקוחות ממוצע בחודש | ממוצע ספירות ייחודיות בחודשים פעילים | [1.3](family-01-aggregations/QUESTIONS.md#q3) · [1.6](family-01-aggregations/QUESTIONS.md#q6) · [1.28](family-01-aggregations/QUESTIONS.md#q28) | `COUNT`, `AVG`, `DISTINCT`, `GROUP BY`, `DATE_TRUNC`, `CTE`, `FROM (…)` |
| [1.33](family-01-aggregations/QUESTIONS.md#q33) · קונים לפי מספר הזמנות מתוך סיכום נתון | קיבוץ לפי מספר הזמנות נתון לפני בניית הסיכום | [1.5](family-01-aggregations/QUESTIONS.md#q5) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | `COUNT`, `CTE`, `GROUP BY`, `UNION ALL` |
| [1.34](family-01-aggregations/QUESTIONS.md#q34) · התפלגות תדירות רכישה | תוצאת הספירה הראשונה הופכת למפתח הקיבוץ השני | [1.33](family-01-aggregations/QUESTIONS.md#q33) | `COUNT`, `GROUP BY`, `CTE`, `FROM (…)` |
| [1.35](family-01-aggregations/QUESTIONS.md#q35) · תדירות ביקורים של לקוחות | אותה התפלגות על ביקורים במקום הזמנות | [1.34](family-01-aggregations/QUESTIONS.md#q34) | `COUNT`, `GROUP BY`, `NULL`, `CTE`, `FROM (…)` |
| [1.36](family-01-aggregations/QUESTIONS.md#q36) · התפלגות קונים לפי מדרגת הוצאה | סיווג לפי סך ההוצאה ובדיקת ערכי גבול | [1.34](family-01-aggregations/QUESTIONS.md#q34) | `COUNT`, `SUM`, `GROUP BY`, `CASE / IF`, `CTE`, `FROM (…)` |
| [1.37](family-01-aggregations/QUESTIONS.md#q37) · הוצאה ממוצעת לקונה לפי ערוץ | ממוצע לקונה לפי ערוץ. שימוש מקביל ב־2.11 | [1.21](family-01-aggregations/QUESTIONS.md#q21) · [1.28](family-01-aggregations/QUESTIONS.md#q28) · [1.7](family-01-aggregations/QUESTIONS.md#q7) | `SUM`, `AVG`, `GROUP BY`, `JOIN`, `CTE`, `FROM (…)` |
| [1.38](family-01-aggregations/QUESTIONS.md#q38) · מדרגות הוצאה לפי ערוץ | סיווג קונים לכל ערוץ. הרחבה ב־1.47 | [1.31](family-01-aggregations/QUESTIONS.md#q31) · [1.37](family-01-aggregations/QUESTIONS.md#q37) | `SUM`, `GROUP BY`, `COUNTIF`, `JOIN`, `CTE`, `FROM (…)` |
| [1.39](family-01-aggregations/QUESTIONS.md#q39) · הכנסות ויחידות לפי לקוח | התאמת רמת הסיכום לפני חיבור כדי למנוע הכפלת הכנסה | [1.24](family-01-aggregations/QUESTIONS.md#q24) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | `SUM`, `GROUP BY`, `JOIN`, `CTE`, `MAX/MIN`, `FROM (…)` |
| [1.40](family-01-aggregations/QUESTIONS.md#q40) · הזמנות מרובות יחידות והכנסותיהן | סינון סלים לפי סכום כמויות לפני חישוב הכנסה | [1.39](family-01-aggregations/QUESTIONS.md#q39) · [1.10](family-01-aggregations/QUESTIONS.md#q10) | `COUNT`, `SUM`, `GROUP BY`, `COALESCE`, `JOIN`, `CTE` |
| [1.41](family-01-aggregations/QUESTIONS.md#q41) · הוצאה על הזמנות עם פריטים יקרים | תנאי שחל על פריט קובע אם נכלל מלוא סכום ההזמנה | [1.39](family-01-aggregations/QUESTIONS.md#q39) · [1.40](family-01-aggregations/QUESTIONS.md#q40) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `SUM`, `GROUP BY`, `CASE / IF`, `COUNTIF`, `JOIN`, `LEFT JOIN`, `CTE` |
| [1.42](family-01-aggregations/QUESTIONS.md#q42) · יחידות וניסיונות תשלום להזמנה | שני מקורות מרובי שורות ושימור הזמנות ללא פריטים או תשלומים | [1.27](family-01-aggregations/QUESTIONS.md#q27) · [1.39](family-01-aggregations/QUESTIONS.md#q39) | `COUNT`, `SUM`, `GROUP BY`, `NULL`, `COALESCE`, `JOIN`, `LEFT JOIN`, `CTE` |
| [1.43](family-01-aggregations/QUESTIONS.md#q43) · יחידות ותוצאות תשלום להזמנה | פיצול תוצאות תשלום אחרי הפרדת שני מקורות | [1.42](family-01-aggregations/QUESTIONS.md#q42) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `SUM`, `GROUP BY`, `COUNTIF`, `NULL`, `COALESCE`, `JOIN`, `LEFT JOIN`, `CTE` |
| [1.44](family-01-aggregations/QUESTIONS.md#q44) · הוצאה שנתית וניסיונות תשלום כושלים | בחירת לקוח כמפתח משותף גם לניסיונות בלי הזמנה | [1.42](family-01-aggregations/QUESTIONS.md#q42) · [1.43](family-01-aggregations/QUESTIONS.md#q43) | `COUNT`, `SUM`, `GROUP BY`, `COALESCE`, `JOIN`, `LEFT JOIN`, `CTE` |
| [1.45](family-01-aggregations/QUESTIONS.md#q45) · פעילות קונים והיקף מכירות לפי ערוץ | שלושה מדדים ברמות שונות ושימור הזמנה ללא פריטים | [1.21](family-01-aggregations/QUESTIONS.md#q21) · [1.23](family-01-aggregations/QUESTIONS.md#q23) · [1.39](family-01-aggregations/QUESTIONS.md#q39) · [1.42](family-01-aggregations/QUESTIONS.md#q42) | `COUNT`, `SUM`, `DISTINCT`, `GROUP BY`, `COALESCE`, `JOIN`, `LEFT JOIN`, `CTE`, `MAX/MIN` |
| [1.46](family-01-aggregations/QUESTIONS.md#q46) · היקף פעילות תשלומים חודשי | שיעור חודשי לפי ניסיונות. ראו גם 5.14 | [1.13](family-01-aggregations/QUESTIONS.md#q13) · [1.7](family-01-aggregations/QUESTIONS.md#q7) | `COUNT`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `DATE_TRUNC` |
| [1.47](family-01-aggregations/QUESTIONS.md#q47) · קונים פעילים ובעלי הוצאה גבוהה | חזרה משולבת על חישוב לפי קונה וערוץ לפני 5.5 | [1.21](family-01-aggregations/QUESTIONS.md#q21) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | `COUNT`, `SUM`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `JOIN`, `CTE`, `FROM (…)` |

### 2 · השוואה והצמדה של מדדים מחושבים

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [2.1](family-02-reference-metrics/QUESTIONS.md#q1) · הזמנות חריגות בגודלן | השוואת כל רשומה לערך יחיד בשאילתת משנה | [1.2](family-01-aggregations/QUESTIONS.md#q2) | `AVG`, `WHERE / HAVING (…)`, `JOIN`, `CROSS JOIN`, `CTE` |
| [2.3](family-02-reference-metrics/QUESTIONS.md#q3) · ממוצע הזמנה לקונה | השוואת ממוצע קבוצה לממוצע של כלל ההזמנות | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) · [1.10](family-01-aggregations/QUESTIONS.md#q10) | `AVG`, `GROUP BY`, `HAVING`, `WHERE / HAVING (…)` |
| [2.22](family-02-reference-metrics/QUESTIONS.md#q22) · הזמנות מול הממוצע | ספירת הרשימה של 2.1. אין שינוי בסף | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `COUNT`, `AVG`, `WHERE / HAVING (…)`, `JOIN`, `CROSS JOIN`, `CTE` |
| [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · רף מהשנה הקודמת | הפרדת תקופת הייחוס מתקופת הפלט | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `AVG`, `WHERE / HAVING (…)` |
| [2.5](family-02-reference-metrics/QUESTIONS.md#q5) · דצמבר מול השנה כולה | תקופת הפלט מוכלת בתקופת החישוב. העמקה ב־4.8 | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) | `AVG`, `WHERE / HAVING (…)` |
| [2.23](family-02-reference-metrics/QUESTIONS.md#q23) · השוואת שווי בין שנים | ספירת הרשימה של 2.4. אין שינוי בשנים | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) | `COUNT`, `AVG`, `WHERE / HAVING (…)`, `JOIN`, `CROSS JOIN`, `CTE` |
| [2.2](family-02-reference-metrics/QUESTIONS.md#q2) · פער מהממוצע השנתי | הצגת הפער במקום סינון. תרגול הצמדה גם ב־4.1 | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `AVG`, `JOIN`, `CROSS JOIN`, `CTE` |
| [2.6](family-02-reference-metrics/QUESTIONS.md#q6) · תדירות רכישה גבוהה | חישוב רף שבו לכל קונה משקל שווה | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) · [1.29](family-01-aggregations/QUESTIONS.md#q29) | `COUNT`, `AVG`, `GROUP BY`, `CTE`, `WHERE / HAVING (…)` |
| [2.8](family-02-reference-metrics/QUESTIONS.md#q8) · קונים קבועים מעל הממוצע | זכאות לפני קביעת הסף. לזהות מי משפיע על הממוצע | [2.6](family-02-reference-metrics/QUESTIONS.md#q6) | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`, `CTE`, `WHERE / HAVING (…)` |
| [2.7](family-02-reference-metrics/QUESTIONS.md#q7) · הוצאה שנתית מול קוני השנה שעברה | שינוי השנה וגם יחידת החישוב | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · [2.6](family-02-reference-metrics/QUESTIONS.md#q6) | `SUM`, `AVG`, `GROUP BY`, `HAVING`, `CTE`, `WHERE / HAVING (…)`, `EXTRACT` |
| [2.9](family-02-reference-metrics/QUESTIONS.md#q9) · הזמנות מעל הממוצע האישי | הצמדת סף שונה לכל לקוח באמצעות סיכום וחיבור | [1.21](family-01-aggregations/QUESTIONS.md#q21) · [2.6](family-02-reference-metrics/QUESTIONS.md#q6) | `AVG`, `GROUP BY`, `JOIN`, `CTE`, `WHERE / HAVING (…)` |
| [2.10](family-02-reference-metrics/QUESTIONS.md#q10) · שינוי מול ההיסטוריה האישית | אותו לקוח בשנות פעילות שונות | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · [2.9](family-02-reference-metrics/QUESTIONS.md#q9) | `AVG`, `GROUP BY`, `JOIN`, `CTE` |
| [2.11](family-02-reference-metrics/QUESTIONS.md#q11) · הוצאה חריגה בערוץ | ממוצע בערוץ אחרי סיכום לקונה. ראו 2.26 | [2.6](family-02-reference-metrics/QUESTIONS.md#q6) · [2.9](family-02-reference-metrics/QUESTIONS.md#q9) | `SUM`, `AVG`, `DISTINCT`, `GROUP BY`, `JOIN`, `CTE`, `IS NOT DISTINCT FROM` |
| [2.12](family-02-reference-metrics/QUESTIONS.md#q12) · מחירי קטלוג בתוך קטגוריה | הפניה לשורה החיצונית מתוך שאילתת משנה מתואמת | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `AVG`, `WHERE / HAVING (…)` |
| [2.29](family-02-reference-metrics/QUESTIONS.md#q29) · מחיר מוצר מול יתר מוצרי הקטגוריה | הוצאת הרשומה הנוכחית לפי מזהה | [2.12](family-02-reference-metrics/QUESTIONS.md#q12) | `SELECT (…)`, `AVG`, `IS NOT DISTINCT FROM` |
| [2.24](family-02-reference-metrics/QUESTIONS.md#q24) · מחיר עסקה מול מחירון הקטגוריה | השוואת מחיר עסקה לממוצע קטלוג. המקורות נפרדים | [2.9](family-02-reference-metrics/QUESTIONS.md#q9) · [2.12](family-02-reference-metrics/QUESTIONS.md#q12) | `AVG`, `GROUP BY`, `JOIN`, `CTE` |
| [2.26](family-02-reference-metrics/QUESTIONS.md#q26) · קונים מעל ממוצע הערוץ | סיכום לקונה ואז לערוץ תוך שמירת ערוץ עם אפס התאמות | [2.11](family-02-reference-metrics/QUESTIONS.md#q11) · [1.31](family-01-aggregations/QUESTIONS.md#q31) | `SUM`, `AVG`, `DISTINCT`, `GROUP BY`, `COUNTIF`, `JOIN`, `CTE`, `IS NOT DISTINCT FROM`, `FROM (…)` |
| [2.13](family-02-reference-metrics/QUESTIONS.md#q13) · שיא אישי חדש | חזרה מאוחרת לשיא קודם. החיבור העצמי ומסגרת החלון תלויים בסדר | [2.12](family-02-reference-metrics/QUESTIONS.md#q12) · [6.9](family-06-ranking/QUESTIONS.md#q9) | `MAX/MIN`, `GROUP BY`, `HAVING`, `JOIN`, `NULL`, `CTE`, `OVER`, `PARTITION BY`, `ROWS` |

### 3 · קיום והיעדר פעילות

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [3.1](family-03-existence/QUESTIONS.md#q1) · לקוחות שקנו השנה | קיום התאמה בלי להכפיל את שורת הלקוח | [2.12](family-02-reference-metrics/QUESTIONS.md#q12) | `EXISTS`, `DISTINCT`, `NULL` |
| [3.2](family-03-existence/QUESTIONS.md#q2) · לקוחות ללא הזמנות | שלילת התאמה כולל הלקוח שמעולם לא הזמין | [3.1](family-03-existence/QUESTIONS.md#q1) | `EXISTS`, `NOT EXISTS`, `NULL`, `JOIN`, `LEFT JOIN` |
| [3.3](family-03-existence/QUESTIONS.md#q3) · רכישה בסכום גבוה | קיום גם בתנאי סכום | [3.1](family-03-existence/QUESTIONS.md#q1) | `EXISTS` |
| [3.4](family-03-existence/QUESTIONS.md#q4) · לקוחות ללא רכישה גדולה | אין הזמנה גדולה. לקוחות ללא רכישות עדיין זכאים | [3.2](family-03-existence/QUESTIONS.md#q2) | `EXISTS`, `NOT EXISTS` |
| [3.5](family-03-existence/QUESTIONS.md#q5) · קונים של הזמנות קטנות בלבד | דרישת פעילות יחד עם שלילת דוגמה נגדית | [3.1](family-03-existence/QUESTIONS.md#q1) · [3.2](family-03-existence/QUESTIONS.md#q2) | `EXISTS`, `NOT EXISTS`, `MAX/MIN`, `GROUP BY`, `HAVING` |
| [3.6](family-03-existence/QUESTIONS.md#q6) · הזמנות ללא תשלום מוצלח | שלילה כשהמפתח במקור המשני יכול להיות חסר. לקרוא גם את החלופה | [3.2](family-03-existence/QUESTIONS.md#q2) | `EXISTS`, `NOT EXISTS`, `NULL`, `IN (…)`, `NOT IN` |
| [3.7](family-03-existence/QUESTIONS.md#q7) · מוצרים שלא נמכרו | שלילה דרך טבלת קשר כשהתאריך במקור אחר | [3.2](family-03-existence/QUESTIONS.md#q2) · [1.22](family-01-aggregations/QUESTIONS.md#q22) | `JOIN`, `EXISTS`, `NOT EXISTS` |
| [3.8](family-03-existence/QUESTIONS.md#q8) · קונים של מוצר מסוים | השתייכות לרשימת מזהי הזמנות מחושבת | [3.1](family-03-existence/QUESTIONS.md#q1) | `EXISTS`, `IN (…)` |
| [3.9](family-03-existence/QUESTIONS.md#q9) · לקוחות שחזרו לקנות | שתי עדויות מתקופות שונות. לקרוא גם חיתוך קבוצות | [3.1](family-03-existence/QUESTIONS.md#q1) | `EXISTS`, `DISTINCT`, `INTERSECT` |
| [3.10](family-03-existence/QUESTIONS.md#q10) · קונים שלא חזרו | הפרש בין קבוצות בכיוון מוגדר. לקרוא את חלופת EXCEPT | [3.2](family-03-existence/QUESTIONS.md#q2) · [3.9](family-03-existence/QUESTIONS.md#q9) | `EXISTS`, `NOT EXISTS`, `DISTINCT`, `EXCEPT` |
| [3.11](family-03-existence/QUESTIONS.md#q11) · קנייה משתי קטגוריות | שתי קטגוריות עשויות להופיע בהזמנות שונות | [3.9](family-03-existence/QUESTIONS.md#q9) | `DISTINCT`, `JOIN`, `CTE`, `EXISTS` |
| [3.12](family-03-existence/QUESTIONS.md#q12) · שתי קטגוריות בסל אחד | שתי העדויות חייבות להתקיים בהזמנה אחת | [3.11](family-03-existence/QUESTIONS.md#q11) | `DISTINCT`, `GROUP BY`, `HAVING`, `COUNTIF`, `JOIN`, `CTE`, `EXISTS` |
| [3.13](family-03-existence/QUESTIONS.md#q13) · לקוחות עם סל רב יחידות | קיום לאחר סכימת יחידות להזמנה | [3.1](family-03-existence/QUESTIONS.md#q1) · [1.10](family-01-aggregations/QUESTIONS.md#q10) | `SUM`, `GROUP BY`, `HAVING`, `JOIN`, `CTE`, `EXISTS` |
| [3.14](family-03-existence/QUESTIONS.md#q14) · קונים ללא סל רב יחידות | אין הזמנה שסכום יחידותיה הגיע לסף | [3.5](family-03-existence/QUESTIONS.md#q5) · [1.10](family-01-aggregations/QUESTIONS.md#q10) | `SUM`, `GROUP BY`, `HAVING`, `JOIN`, `CTE`, `EXISTS`, `NOT EXISTS` |
| [3.15](family-03-existence/QUESTIONS.md#q15) · ביקור או קנייה | פעילות מאחד המקורות לפחות. לקרוא גם איחוד ייחודי | [3.1](family-03-existence/QUESTIONS.md#q1) | `EXISTS`, `DISTINCT`, `NULL`, `UNION` |
| [3.16](family-03-existence/QUESTIONS.md#q16) · פעילות מסוג אחד בלבד | הבדל סימטרי. מי שהיה פעיל בשני המקורות יוצא | [3.15](family-03-existence/QUESTIONS.md#q15) | `EXISTS` |
| [3.17](family-03-existence/QUESTIONS.md#q17) · ביקור ללא רכישה שנתית | ביקור ללא שום רכישה שנתית | [3.2](family-03-existence/QUESTIONS.md#q2) · [3.15](family-03-existence/QUESTIONS.md#q15) | `EXISTS`, `NOT EXISTS` |
| [3.18](family-03-existence/QUESTIONS.md#q18) · תקלת תשלום ללא רכישה | כישלון ללא הזמנה כעדות לפעילות | [3.2](family-03-existence/QUESTIONS.md#q2) · [3.6](family-03-existence/QUESTIONS.md#q6) | `EXISTS`, `NOT EXISTS` |
| [3.19](family-03-existence/QUESTIONS.md#q19) · קנייה מכל הקטגוריות | כיסוי מלא של כל הקטגוריות מול כלל הקטלוג | [1.3](family-01-aggregations/QUESTIONS.md#q3) · [3.2](family-03-existence/QUESTIONS.md#q2) · [3.12](family-03-existence/QUESTIONS.md#q12) | `COUNT`, `DISTINCT`, `GROUP BY`, `HAVING`, `JOIN`, `WHERE / HAVING (…)`, `NULL`, `LEFT JOIN`, `CROSS JOIN`, `CTE`, `EXISTS`, `NOT EXISTS` |
| [3.20](family-03-existence/QUESTIONS.md#q20) · קנייה בלעדית של ספרים | שלילת קטגוריה אחרת גם בסל מעורב | [3.5](family-03-existence/QUESTIONS.md#q5) · [3.11](family-03-existence/QUESTIONS.md#q11) | `DISTINCT`, `JOIN`, `CTE`, `EXISTS`, `NOT EXISTS` |
| [3.21](family-03-existence/QUESTIONS.md#q21) · תשלום שהצליח וגם נכשל | הצלחה וכישלון באותה הזמנה תוך התעלמות מסדר הזמנים | [3.12](family-03-existence/QUESTIONS.md#q12) · [1.20](family-01-aggregations/QUESTIONS.md#q20) | `GROUP BY`, `HAVING`, `COUNTIF`, `NULL`, `JOIN`, `CTE`, `EXISTS` |

### 4 · הצמדה והשוואה למדדים באמצעות חלון

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [4.1](family-04-window-metrics/QUESTIONS.md#q1) · הצמדת הממוצע הכללי לכל רשומה | ממוצע כללי בלי לכווץ שורות | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `AVG`, `OVER` |
| [4.2](family-04-window-metrics/QUESTIONS.md#q2) · הצמדת ממוצע הקבוצה לכל רשומה | כל הזמנה נשארת בשורה משלה. הממוצע מחושב בנפרד לכל לקוח. | [4.1](family-04-window-metrics/QUESTIONS.md#q1) | `AVG`, `NULL`, `OVER`, `PARTITION BY` |
| [4.3](family-04-window-metrics/QUESTIONS.md#q3) · הצמדת כמה מדדים מאותה קבוצה לכל רשומה | שמירת כל הזמנה והצמדת מדדי הלקוח | [4.1](family-04-window-metrics/QUESTIONS.md#q1) | `COUNT`, `AVG`, `NULL`, `OVER`, `PARTITION BY` |
| [4.4](family-04-window-metrics/QUESTIONS.md#q4) · הצמדת ספירה מותנית תוך שמירה על כל הרשומות | הסף קובע אילו הזמנות מוסיפות 1 לספירה. סינון לפי הסכום היה מסיר הזמנות שצריכות להופיע בפלט. | [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `COUNTIF`, `SUM`, `CASE / IF`, `NULL`, `OVER`, `PARTITION BY` |
| [4.5](family-04-window-metrics/QUESTIONS.md#q5) · הצמדת ממוצע לפי מאפיין מטבלה אחרת | שמירת משקל שווה לכל הזמנה בערוץ | [4.2](family-04-window-metrics/QUESTIONS.md#q2) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `AVG`, `JOIN`, `OVER`, `PARTITION BY` |
| [4.6](family-04-window-metrics/QUESTIONS.md#q6) · הצמדת ממוצע הסכומים לקבוצות שעברו סף ספירה | בוחרים קונים פעילים לפני הממוצע | [4.1](family-04-window-metrics/QUESTIONS.md#q1) · [2.8](family-02-reference-metrics/QUESTIONS.md#q8) | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`, `NULL`, `CTE`, `OVER` |
| [4.7](family-04-window-metrics/QUESTIONS.md#q7) · סינון רשומות לפי ממוצע הקבוצה שאליה הן שייכות | אותה דרישה כמו 2.9. הפעם סינון אחרי חלון והשוואת השיטות | [2.9](family-02-reference-metrics/QUESTIONS.md#q9) · [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `CTE`, `AVG`, `NULL`, `OVER`, `PARTITION BY`, `QUALIFY`, `GROUP BY`, `JOIN` |
| [4.8](family-04-window-metrics/QUESTIONS.md#q8) · סינון תקופה קצרה לפי ממוצע הקבוצה בתקופה רחבה יותר | שמירת השנה שלמה בחלון לפני סינון דצמבר | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · [4.7](family-04-window-metrics/QUESTIONS.md#q7) | `AVG`, `NULL`, `CTE`, `OVER`, `PARTITION BY` |
| [4.9](family-04-window-metrics/QUESTIONS.md#q9) · סינון לפי שני ממוצעים בחלוקות שונות | שני ספי הזמנות. בניגוד ל־4.12 המשקל הוא להזמנה | [4.7](family-04-window-metrics/QUESTIONS.md#q7) · [4.5](family-04-window-metrics/QUESTIONS.md#q5) | `AVG`, `JOIN`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [4.10](family-04-window-metrics/QUESTIONS.md#q10) · סינון לפי ממוצע הסכומים לאחר השלמת ערכים חסרים באפס | הוספת אפסים לסלים ריקים לפני הממוצע | [1.24](family-01-aggregations/QUESTIONS.md#q24) · [4.1](family-04-window-metrics/QUESTIONS.md#q1) | `SUM`, `AVG`, `GROUP BY`, `COALESCE`, `JOIN`, `LEFT JOIN`, `CTE`, `OVER`, `QUALIFY` |
| [4.11](family-04-window-metrics/QUESTIONS.md#q11) · סינון סכומים לפי הממוצע בתוך כל קבוצה | חלון מעל שורות שכבר סוכמו למוצר | [4.7](family-04-window-metrics/QUESTIONS.md#q7) · [4.10](family-04-window-metrics/QUESTIONS.md#q10) | `SUM`, `AVG`, `GROUP BY`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [4.12](family-04-window-metrics/QUESTIONS.md#q12) · סינון סכומים לפי ממוצע הקבוצה והממוצע הכללי | שני חלונות על אותה טבלת קונים | [4.9](family-04-window-metrics/QUESTIONS.md#q9) · [4.11](family-04-window-metrics/QUESTIONS.md#q11) | `SUM`, `AVG`, `GROUP BY`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [4.13](family-04-window-metrics/QUESTIONS.md#q13) · סינון לפי ממוצע הקבוצה וממוצע כללי מתקופה אחרת | השוואה לשני ספים בלי שהסף הראשון ישנה את השני | [2.4](family-02-reference-metrics/QUESTIONS.md#q4) · [4.7](family-04-window-metrics/QUESTIONS.md#q7) · [4.8](family-04-window-metrics/QUESTIONS.md#q8) | `AVG`, `NULL`, `WHERE / HAVING (…)`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [4.14](family-04-window-metrics/QUESTIONS.md#q14) · סינון לפי ממוצע יתר הרשומות בקבוצה | החרגת ערך אחד מהסכום ומהמכנה כולל מקרה יחיד | [2.29](family-02-reference-metrics/QUESTIONS.md#q29) · [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `COUNT`, `SUM`, `NULL`, `SAFE_DIVIDE`, `CTE`, `OVER`, `PARTITION BY` |

### 5 · שיעורים ויחסים

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [5.1](family-05-ratios/QUESTIONS.md#q1) · ביקורים עם הוספה לסל | דוגמת יחס פשוט מתוך כלל הביקורים. לחזור אם ספירת ערך חסר מבלבלת | [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `SAFE_DIVIDE` |
| [5.2](family-05-ratios/QUESTIONS.md#q2) · מעבר מסל לקופה | הגדרת תנאי זכאות למכנה ותנאי נפרד למונה | [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `NULL`, `SAFE_DIVIDE` |
| [5.3](family-05-ratios/QUESTIONS.md#q3) · מבקרים שקנו | ספירת מבקרים ייחודיים בשני הצדדים | [5.2](family-05-ratios/QUESTIONS.md#q2) · [1.14](family-01-aggregations/QUESTIONS.md#q14) | `COUNT`, `DISTINCT`, `CASE / IF`, `NULL`, `SAFE_DIVIDE`, `GROUP BY`, `CTE` |
| [5.21](family-05-ratios/QUESTIONS.md#q21) · חלק הניסיונות שלא נקשרו להזמנה | מזהה חסר הוא תנאי הזכאות למונה | [5.2](family-05-ratios/QUESTIONS.md#q2) · [3.6](family-03-existence/QUESTIONS.md#q6) | `COUNT`, `COUNTIF`, `NULL`, `SAFE_DIVIDE` |
| [5.13](family-05-ratios/QUESTIONS.md#q13) · המרות לפי ערוץ | חיבור לערוץ בלי להחליף את יחידת הביקור בלקוח | [5.3](family-05-ratios/QUESTIONS.md#q3) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `COUNT`, `GROUP BY`, `COUNTIF`, `NULL`, `SAFE_DIVIDE`, `JOIN` |
| [5.14](family-05-ratios/QUESTIONS.md#q14) · כישלונות תשלום בערוצי גיוס | שיעור ניסיונות בערוץ. זוג אבחוני מול 5.15 | [5.2](family-05-ratios/QUESTIONS.md#q2) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `COUNT`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `JOIN` |
| [5.15](family-05-ratios/QUESTIONS.md#q15) · לקוחות עם כישלון תשלום | שיעור לקוחות שנכשלו ולא שיעור ניסיונות כושלים | [5.3](family-05-ratios/QUESTIONS.md#q3) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `COUNT`, `DISTINCT`, `GROUP BY`, `CASE / IF`, `NULL`, `SAFE_DIVIDE`, `JOIN`, `COUNTIF`, `CTE` |
| [5.4](family-05-ratios/QUESTIONS.md#q4) · קונים בתדירות גבוהה | בדיקת סף פעילות אחרי סיכום לקונה | [1.29](family-01-aggregations/QUESTIONS.md#q29) · [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `SUM`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `CTE` |
| [5.5](family-05-ratios/QUESTIONS.md#q5) · הוצאה גבוהה בקרב קונים חוזרים | הזכאות למכנה מחושבת בעצמה לכל קונה | [1.29](family-01-aggregations/QUESTIONS.md#q29) · [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `SUM`, `GROUP BY`, `HAVING`, `COUNTIF`, `SAFE_DIVIDE`, `CTE` |
| [5.6](family-05-ratios/QUESTIONS.md#q6) · רכישה בקרב נרשמי ינואר | נרשמים נשארים במכנה גם ללא קנייה | [3.1](family-03-existence/QUESTIONS.md#q1) · [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `DISTINCT`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN` |
| [5.7](family-05-ratios/QUESTIONS.md#q7) · חזרת קונים משנה לשנה | חיתוך הקונים ביחס לשנת בסיס אחת | [5.6](family-05-ratios/QUESTIONS.md#q6) · [3.9](family-03-existence/QUESTIONS.md#q9) | `COUNT`, `DISTINCT`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN`, `CTE`, `GROUP BY`, `CASE / IF`, `COUNTIF`, `NULL` |
| [5.8](family-05-ratios/QUESTIONS.md#q8) · הכנסה לנרשם | הכנסה למי שנרשם כולל אפס במקום השמטת לא פעילים | [5.6](family-05-ratios/QUESTIONS.md#q6) | `COUNT`, `SUM`, `GROUP BY`, `COALESCE`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN` |
| [5.16](family-05-ratios/QUESTIONS.md#q16) · שיעור רכישה בערוצים | שימור נרשמים לפי ערוץ | [5.6](family-05-ratios/QUESTIONS.md#q6) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `COUNT`, `DISTINCT`, `GROUP BY`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN` |
| [5.17](family-05-ratios/QUESTIONS.md#q17) · המרת סלים בערוצים פעילים | שמירת ערוץ בלי מכנה והבחנה בין אפס לערך חסר | [5.6](family-05-ratios/QUESTIONS.md#q6) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `COUNT`, `GROUP BY`, `COUNTIF`, `NULL`, `SAFE_DIVIDE`, `JOIN` |
| [5.9](family-05-ratios/QUESTIONS.md#q9) · יחידות להזמנה | שילוב סכום פריטים וספירת הזמנות ייחודית | [1.23](family-01-aggregations/QUESTIONS.md#q23) · [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `SUM`, `DISTINCT`, `COALESCE`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN`, `AVG`, `GROUP BY`, `CTE` |
| [5.10](family-05-ratios/QUESTIONS.md#q10) · עומס תשלומים ביחס למכירות | שני סיכומים ממקורות שאינם חייבים להתאים שורה לשורה | [1.42](family-01-aggregations/QUESTIONS.md#q42) · [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `SAFE_DIVIDE`, `JOIN`, `CROSS JOIN`, `CTE` |
| [5.11](family-05-ratios/QUESTIONS.md#q11) · חודש טיפוסי לעומת הביקור הטיפוסי | ממוצע יחסים לעומת יחס הסכומים. בדיקת משקל כל חודש | [5.2](family-05-ratios/QUESTIONS.md#q2) | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `SAFE_DIVIDE`, `DATE_TRUNC`, `CTE` |
| [5.12](family-05-ratios/QUESTIONS.md#q12) · מחיר ליחידה שנמכרה | המשקל הוא מספר יחידות. חישוב בתוך שורה לפני סכימה | [5.11](family-05-ratios/QUESTIONS.md#q11) | `SUM`, `SAFE_DIVIDE`, `JOIN` |
| [5.18](family-05-ratios/QUESTIONS.md#q18) · הזמנות עם מוצרי ספרים | ספירת הזמנה עם פריט מתאים פעם אחת | [3.8](family-03-existence/QUESTIONS.md#q8) · [5.6](family-05-ratios/QUESTIONS.md#q6) | `COUNT`, `DISTINCT`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN` |
| [5.19](family-05-ratios/QUESTIONS.md#q19) · רכישות נוספות לאחר שנת הבסיס | זכאות מחושבת בשתי השנים | [5.5](family-05-ratios/QUESTIONS.md#q5) · [3.9](family-03-existence/QUESTIONS.md#q9) | `COUNT`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `CTE` |
| [5.20](family-05-ratios/QUESTIONS.md#q20) · שינוי בהכנסה השנתית | הגדרת שנת בסיס לשינוי יחסי. הכנסה חסרה מול מכנה אפס | [5.2](family-05-ratios/QUESTIONS.md#q2) · [1.13](family-01-aggregations/QUESTIONS.md#q13) | `SUM`, `GROUP BY`, `CASE / IF`, `SAFE_DIVIDE`, `JOIN`, `CTE` |
| [5.22](family-05-ratios/QUESTIONS.md#q22) · קונים מקטגוריות שונות | קטגוריות ייחודיות לקונה תוך שמירת קונים ללא פריטים | [5.3](family-05-ratios/QUESTIONS.md#q3) · [5.5](family-05-ratios/QUESTIONS.md#q5) · [5.6](family-05-ratios/QUESTIONS.md#q6) | `COUNT`, `DISTINCT`, `GROUP BY`, `COUNTIF`, `SAFE_DIVIDE`, `JOIN`, `LEFT JOIN`, `CTE` |
| [5.23](family-05-ratios/QUESTIONS.md#q23) · תרומת מוצר לקטגוריה | הצמדת מכנה קבוצתי למוצר שחושב קודם | [4.11](family-04-window-metrics/QUESTIONS.md#q11) | `SUM`, `GROUP BY`, `SAFE_DIVIDE`, `JOIN`, `CTE`, `OVER`, `PARTITION BY` |

### 6 · דירוג ובחירת רשומות

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [6.1](family-06-ranking/QUESTIONS.md#q1) · עשר ההזמנות הגדולות | מיון וחיתוך למכסה עם שובר שוויון | [1.1](family-01-aggregations/QUESTIONS.md#q1) | `LIMIT` |
| [6.2](family-06-ranking/QUESTIONS.md#q2) · כל הזמנות השיא | החזרת כל השיאים באמצעות מקסימום. לחזור מול 6.1 | [2.1](family-02-reference-metrics/QUESTIONS.md#q1) | `MAX/MIN`, `WHERE / HAVING (…)`, `OVER`, `QUALIFY`, `RANK` |
| [6.3](family-06-ranking/QUESTIONS.md#q3) · מספר סידורי להזמנות | מספור כללי. פעולת המספור נדרשת גם ב־6.6 | [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `OVER`, `ROW_NUMBER` |
| [6.4](family-06-ranking/QUESTIONS.md#q4) · מיקום בתחרות | מקומות עם דילוגים. נלמד בתוך קבוצה ב־6.7 | [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `OVER`, `RANK` |
| [6.5](family-06-ranking/QUESTIONS.md#q5) · מדרגות שווי | מקומות רציפים. נלמד בתוך קבוצה ב־6.8 | [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `OVER`, `DENSE_RANK` |
| [6.6](family-06-ranking/QUESTIONS.md#q6) · שלוש הזמנות לכל לקוח | מכסת שורות לכל קבוצה ושובר שוויון | [6.1](family-06-ranking/QUESTIONS.md#q1) · [4.2](family-04-window-metrics/QUESTIONS.md#q2) | `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER`, `CTE` |
| [6.7](family-06-ranking/QUESTIONS.md#q7) · שלוש הראשונות וכל השוות | שמירת כל השווים לשורת הגבול בלי להוסיף מדרגה | [6.6](family-06-ranking/QUESTIONS.md#q6) | `OVER`, `PARTITION BY`, `QUALIFY`, `RANK` |
| [6.8](family-06-ranking/QUESTIONS.md#q8) · שלוש מדרגות ההוצאה הגבוהות | בחירת מספר ערכים שונים כולל כל השווים | [6.7](family-06-ranking/QUESTIONS.md#q7) | `OVER`, `PARTITION BY`, `QUALIFY`, `DENSE_RANK` |
| [6.9](family-06-ranking/QUESTIONS.md#q9) · ההזמנה האחרונה בשנה | בחירת רשומה אחרונה בסדר כרונולוגי מלא | [6.6](family-06-ranking/QUESTIONS.md#q6) | `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.10](family-06-ranking/QUESTIONS.md#q10) · הרכישה השנייה | בחירת השנייה והשלכת קבוצות קצרות | [6.9](family-06-ranking/QUESTIONS.md#q9) | `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.11](family-06-ranking/QUESTIONS.md#q11) · הרכישה הגדולה הראשונה | סינון מוקדם כדי לקבוע מי מתחרה | [6.9](family-06-ranking/QUESTIONS.md#q9) | `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.12](family-06-ranking/QUESTIONS.md#q12) · קנייה גדולה כבר בהתחלה | בחירת הרשומה הראשונה ואז בדיקת זכאותה | [6.11](family-06-ranking/QUESTIONS.md#q11) | `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER`, `CTE` |
| [6.13](family-06-ranking/QUESTIONS.md#q13) · הסכום השני בגובהו | בחירת מדרגה שנייה בכל האוכלוסייה | [6.8](family-06-ranking/QUESTIONS.md#q8) | `OVER`, `QUALIFY`, `DENSE_RANK`, `MAX/MIN`, `WHERE / HAVING (…)` |
| [6.14](family-06-ranking/QUESTIONS.md#q14) · הקונים המובילים | חיתוך למכסה אחרי סיכום לקונה | [6.1](family-06-ranking/QUESTIONS.md#q1) · [1.5](family-01-aggregations/QUESTIONS.md#q5) | `SUM`, `GROUP BY`, `LIMIT` |
| [6.15](family-06-ranking/QUESTIONS.md#q15) · מובילי ערוצי הגיוס | דירוג של תוצאה מצטברת בתוך ערוץ | [6.7](family-06-ranking/QUESTIONS.md#q7) · [1.21](family-01-aggregations/QUESTIONS.md#q21) | `SUM`, `GROUP BY`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY`, `RANK`, `MAX/MIN`, `DISTINCT`, `IS NOT DISTINCT FROM` |
| [6.16](family-06-ranking/QUESTIONS.md#q16) · ערוצים לפי הצלחה בקופה | דירוג לפי שיעור אחרי הגדרת זכאות לפי נפח | [6.8](family-06-ranking/QUESTIONS.md#q8) · [5.13](family-05-ratios/QUESTIONS.md#q13) | `COUNT`, `GROUP BY`, `HAVING`, `SAFE_DIVIDE`, `JOIN`, `CTE`, `OVER`, `DENSE_RANK` |
| [6.17](family-06-ranking/QUESTIONS.md#q17) · ארבע קבוצות קונים | חלוקת קונים לדליים מאוזנים שמותר לפצל בהם שוויון | [6.6](family-06-ranking/QUESTIONS.md#q6) | `COUNT`, `SUM`, `GROUP BY`, `CTE`, `OVER`, `NTILE` |
| [6.18](family-06-ranking/QUESTIONS.md#q18) · מיקום יחסי בהוצאה | חלק הקונים הנמוכים מתוך יתר הקונים | [6.7](family-06-ranking/QUESTIONS.md#q7) | `COUNT`, `SUM`, `GROUP BY`, `CTE`, `OVER`, `PERCENT_RANK` |
| [6.19](family-06-ranking/QUESTIONS.md#q19) · שיעור הקונים עד כל סכום | חלק הקונים עד הערך הנוכחי כולל השווים | [6.18](family-06-ranking/QUESTIONS.md#q18) | `COUNT`, `SUM`, `GROUP BY`, `CTE`, `OVER`, `CUME_DIST` |
| [6.20](family-06-ranking/QUESTIONS.md#q20) · העשירון המוביל | חישוב מכסה מעוגלת כלפי מעלה. אפשר להשוות לחלופה | [6.17](family-06-ranking/QUESTIONS.md#q17) | `COUNT`, `SUM`, `GROUP BY`, `CTE`, `OVER`, `QUALIFY`, `ROW_NUMBER`, `CEIL`, `NTILE` |
| [6.21](family-06-ranking/QUESTIONS.md#q21) · ניסיון התשלום המייצג | תיעדוף עסקי לפני סדר כרונולוגי | [6.9](family-06-ranking/QUESTIONS.md#q9) | `CASE / IF`, `NULL`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.22](family-06-ranking/QUESTIONS.md#q22) · ביקור מייצג ליום | בחירת נציג ללקוח וליום | [6.9](family-06-ranking/QUESTIONS.md#q9) · [1.7](family-01-aggregations/QUESTIONS.md#q7) | `NULL`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.23](family-06-ranking/QUESTIONS.md#q23) · מוצרים מובילים לפי קטגוריה | שילוב הכנסה מחושבת ודירוג מוצרים בקטגוריה | [6.6](family-06-ranking/QUESTIONS.md#q6) · [6.15](family-06-ranking/QUESTIONS.md#q15) | `SUM`, `GROUP BY`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.24](family-06-ranking/QUESTIONS.md#q24) · הזמנה אחרונה שלא שולמה בהצלחה | קודם ההזמנה האחרונה ורק אז שלילת הצלחה | [6.9](family-06-ranking/QUESTIONS.md#q9) · [3.6](family-03-existence/QUESTIONS.md#q6) | `CTE`, `EXISTS`, `NOT EXISTS`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.25](family-06-ranking/QUESTIONS.md#q25) · הקונים המובילים מבין הפעילים | סף פעילות לפני חלוקת המקומות | [6.11](family-06-ranking/QUESTIONS.md#q11) · [6.15](family-06-ranking/QUESTIONS.md#q15) | `COUNT`, `SUM`, `GROUP BY`, `HAVING`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |
| [6.26](family-06-ranking/QUESTIONS.md#q26) · פעילים מתוך מובילי הערוץ | בדיקת הזכאות אחרי הבחירה בלי מילוי מקומות | [6.12](family-06-ranking/QUESTIONS.md#q12) · [6.15](family-06-ranking/QUESTIONS.md#q15) | `COUNT`, `SUM`, `GROUP BY`, `JOIN`, `CTE`, `OVER`, `PARTITION BY`, `QUALIFY`, `ROW_NUMBER` |

### 7 · השלמת אוכלוסייה

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [7.1](family-07-population/QUESTIONS.md#q1) · פעילות שנתית לכל לקוח | מגדירים קודם מי חייב להישאר. מגבילים את תאריך ההזמנה בתוך החיבור וסופרים מפתח של הזמנה. | [1.27](family-01-aggregations/QUESTIONS.md#q27) | `COUNT`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `SELECT (…)` |
| [7.2](family-07-population/QUESTIONS.md#q2) · שווי הזמנה בקרב לקוחות רשומים | הכנסה ניתנת לסכימה גם כשאין פעילות. לממוצע ללא תצפיות אין ערך. השאילתה הפנימית אינה תלויה בלקוח. | [7.1](family-07-population/QUESTIONS.md#q1) | `AVG`, `COALESCE`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `SELECT (…)`, `SUM` |
| [7.3](family-07-population/QUESTIONS.md#q3) · לקוחות ללא רכישה מול לקוחות קונים | מצמצמים את ההזמנות לרשימת קונים ייחודית. כך כל לקוח נספר פעם אחת. | [7.1](family-07-population/QUESTIONS.md#q1) · [3.1](family-03-existence/QUESTIONS.md#q1) | `COUNT`, `COUNTIF`, `CTE`, `DISTINCT`, `EXISTS`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `NULL` |
| [7.4](family-07-population/QUESTIONS.md#q4) · תמונת הקטלוג | הזמן שייך להזמנה. מסכמים את שורות הפריט בתקופה ואז משלימים מהקטלוג. | [7.1](family-07-population/QUESTIONS.md#q1) · [1.39](family-01-aggregations/QUESTIONS.md#q39) | `COALESCE`, `CTE`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `SUM` |
| [7.5](family-07-population/QUESTIONS.md#q5) · דוח הכנסה חודשי מלא | מייצרים מערך תאריכי התחלה. UNNEST יוצר שורה לכל חודש גם בלי הזמנה. | [1.6](family-01-aggregations/QUESTIONS.md#q6) | `COALESCE`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `SUM`, `UNNEST` |
| [7.6](family-07-population/QUESTIONS.md#q6) · כל ערוץ בכל חודש | יוצרים רשימת ערוצים ייחודית לפני המכפלה. מצרפים מכירות לפי שני המפתחות. | [7.3](family-07-population/QUESTIONS.md#q3) · [7.5](family-07-population/QUESTIONS.md#q5) | `COALESCE`, `CROSS JOIN`, `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `IS NOT DISTINCT FROM`, `JOIN`, `LEFT JOIN`, `SUM`, `UNNEST` |
| [7.7](family-07-population/QUESTIONS.md#q7) · חודשי פעילות אפשריים | תנאי ההרשמה מגביל את הלוח עצמו. תנאי המכירה שייך לסיכום בלבד. | [7.5](family-07-population/QUESTIONS.md#q5) | `COALESCE`, `COUNT`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `UNNEST` |
| [7.8](family-07-population/QUESTIONS.md#q8) · יעדים רבעוניים ומכירות | רשימת STRUCT כוללת מספר רבעון וסכום. פריסת המערך מגדירה את האוכלוסייה. | [7.5](family-07-population/QUESTIONS.md#q5) | `COALESCE`, `CTE`, `EXTRACT`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `STRUCT`, `SUM`, `UNNEST` |
| [7.9](family-07-population/QUESTIONS.md#q9) · המרה בכל ערוץ וחודש | סופרים ביקורים לפני ההצמדה ללוח. אין מזהה הזמנה בביקור שלא המיר. | [7.6](family-07-population/QUESTIONS.md#q6) · [5.17](family-05-ratios/QUESTIONS.md#q17) | `COALESCE`, `COUNT`, `CROSS JOIN`, `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `IS NOT DISTINCT FROM`, `JOIN`, `LEFT JOIN`, `SAFE_DIVIDE`, `UNNEST` |
| [7.10](family-07-population/QUESTIONS.md#q10) · קניות ותקלות בחודש | כל מקור משתמש בתאריך שלו. מול הלוח נדרשת לכל היותר התאמה אחת מכל מקור. | [7.7](family-07-population/QUESTIONS.md#q7) · [1.44](family-01-aggregations/QUESTIONS.md#q44) | `COALESCE`, `COUNT`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `SUM`, `UNNEST` |

### 8 · רצף אירועים

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [8.1](family-08-event-sequences/QUESTIONS.md#q1) · מחיר הקנייה הקודמת | כל לקוח מתחיל רצף חדש. באותו יום מזהה גבוה מציין סדר מאוחר יותר. | [6.9](family-06-ranking/QUESTIONS.md#q9) | `LAG`, `OVER`, `PARTITION BY` |
| [8.2](family-08-event-sequences/QUESTIONS.md#q2) · ימים עד הרכישה הבאה | מתקדמים שורה אחת בתוך הלקוח ומחסרים את התאריך הנוכחי מהבא. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `DATE_DIFF`, `LEAD`, `OVER`, `PARTITION BY` |
| [8.3](family-08-event-sequences/QUESTIONS.md#q3) · קנייה קודמת מעבר לגבול השנה | את המסנן התחתון דוחים עד שהערך הקודם כבר חושב. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) · [4.8](family-04-window-metrics/QUESTIONS.md#q8) | `CTE`, `LAG`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [8.4](family-08-event-sequences/QUESTIONS.md#q4) · ירידה בשווי ההזמנה | משווים ישירות לשורה הקודמת ומסננים לאחר החלון. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `LAG`, `OVER`, `PARTITION BY`, `QUALIFY` |
| [8.5](family-08-event-sequences/QUESTIONS.md#q5) · הקנייה הפותחת והמסיימת | עם סדר בחלון, מסגרת ברירת המחדל עלולה להסתיים בשורה הנוכחית. מציינים במפורש את סוף חלוקת הלקוח. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `FIRST_VALUE`, `LAST_VALUE`, `OVER`, `PARTITION BY`, `ROWS` |
| [8.6](family-08-event-sequences/QUESTIONS.md#q6) · שלוש קניות בעלייה | בודקים שני מעברים ולא רק שההזמנה הנוכחית גבוהה מזו שלפני שתיים. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `CTE`, `LAG`, `OVER`, `PARTITION BY` |
| [8.7](family-08-event-sequences/QUESTIONS.md#q7) · חזרה אחרי הפסקה | מחשבים תאריך קודם בשלב נפרד כדי לבדוק גם את גבול הרצף הראשון. | [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `CASE / IF`, `CTE`, `DATE_DIFF`, `LAG`, `NULL`, `OVER`, `PARTITION BY` |
| [8.8](family-08-event-sequences/QUESTIONS.md#q8) · מספר תקופת הקנייה | בחלון השני סוכמים את הדגלים שנגזרו מהחלון הראשון. מעבירים את התוצאה דרך CTE כדי להפריד את החישובים. | [8.7](family-08-event-sequences/QUESTIONS.md#q7) | `CASE / IF`, `CTE`, `DATE_DIFF`, `LAG`, `NULL`, `OVER`, `PARTITION BY`, `ROWS`, `SUM` |
| [8.9](family-08-event-sequences/QUESTIONS.md#q9) · סיכום תקופות קנייה | מסכמים רק לאחר הקצאת המספר ומשתמשים בשני מפתחות כדי להפריד לקוחות. | [8.8](family-08-event-sequences/QUESTIONS.md#q8) · [1.5](family-01-aggregations/QUESTIONS.md#q5) | `CASE / IF`, `COUNT`, `CTE`, `DATE_DIFF`, `GROUP BY`, `LAG`, `MAX/MIN`, `NULL`, `OVER`, `PARTITION BY`, `ROWS`, `SUM` |
| [8.10](family-08-event-sequences/QUESTIONS.md#q10) · התאוששות מיידית מכישלון תשלום | משאירים הצלחות ברצף עד אחרי מציאת השכן. בדיקת זמן מדויקת מונעת עיגול של שניות. | [8.2](family-08-event-sequences/QUESTIONS.md#q2) · [3.21](family-03-existence/QUESTIONS.md#q21) | `CTE`, `LEAD`, `NULL`, `OVER`, `PARTITION BY`, `WINDOW` |

### 9 · סדרות זמן

| שאלה | החלטה או דגש | קשרים | כלים נבחרים |
|---|---|---|---|
| [9.1](family-09-time-series/QUESTIONS.md#q1) · הכנסה מול החודש הקודם | משלימים חודשים לפני חיפוש הקודם, כדי שפברואר ריק יהיה הקודם של מרץ. | [7.5](family-07-population/QUESTIONS.md#q5) · [8.1](family-08-event-sequences/QUESTIONS.md#q1) | `COALESCE`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LAG`, `LEFT JOIN`, `OVER`, `SUM`, `UNNEST` |
| [9.2](family-09-time-series/QUESTIONS.md#q2) · שיעור שינוי חודשי | החודש הקודם הוא המכנה. מכירות של אפס אחרי חודש חיובי הן ירידה מלאה. | [9.1](family-09-time-series/QUESTIONS.md#q1) · [5.20](family-05-ratios/QUESTIONS.md#q20) | `COALESCE`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LAG`, `LEFT JOIN`, `OVER`, `SAFE_DIVIDE`, `SUM`, `UNNEST` |
| [9.3](family-09-time-series/QUESTIONS.md#q3) · הכנסה מצטברת לערוץ | מאתחלים את הסכום בנפרד לכל ערוץ. הלוח המלא מבטיח שגם חודש שקט יוצג. | [7.6](family-07-population/QUESTIONS.md#q6) · [8.8](family-08-event-sequences/QUESTIONS.md#q8) | `COALESCE`, `CROSS JOIN`, `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `IS NOT DISTINCT FROM`, `JOIN`, `LEFT JOIN`, `OVER`, `PARTITION BY`, `ROWS`, `SUM`, `UNNEST` |
| [9.4](family-09-time-series/QUESTIONS.md#q4) · ממוצע של שלושה חודשים | מספר השורות בחלון קובע אם התקופה מלאה. ממוצע לבדו משתמש גם במסגרת חלקית. | [9.1](family-09-time-series/QUESTIONS.md#q1) | `AVG`, `CASE / IF`, `COALESCE`, `COUNT`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LEFT JOIN`, `NULL`, `OVER`, `ROWS`, `SUM`, `UNNEST`, `WINDOW` |
| [9.5](family-09-time-series/QUESTIONS.md#q5) · שבעת ימי המכירה האחרונים | כאן מדלגים על ימים ללא מכירות. כל שורה היא יום עם פעילות. | [9.4](family-09-time-series/QUESTIONS.md#q4) | `CTE`, `GROUP BY`, `OVER`, `ROWS`, `SUM` |
| [9.6](family-09-time-series/QUESTIONS.md#q6) · שבעת הימים הקלנדריים האחרונים | ממירים את התאריך למספר ימים כדי להגדיר מרחק קלנדרי. אין צורך להציג יום ללא מכירות. | [9.5](family-09-time-series/QUESTIONS.md#q5) | `CTE`, `GROUP BY`, `JOIN`, `OVER`, `RANGE`, `SUM`, `UNIX_DATE` |
| [9.7](family-09-time-series/QUESTIONS.md#q7) · שינוי מול החודש המקביל | השהיה של 12 שורות מייצגת שנה רק אם קיימת שורה לכל חודש. מסננים את 2025 אחרי ההשוואה. | [9.1](family-09-time-series/QUESTIONS.md#q1) | `COALESCE`, `CTE`, `DATE_TRUNC`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `JOIN`, `LAG`, `LEFT JOIN`, `OVER`, `SUM`, `UNNEST` |
| [9.8](family-09-time-series/QUESTIONS.md#q8) · שני מדדי אמצע חודשיים | האחוזון הרציף יכול ליפול בין תצפיות. הבדיד מחזיר ערך שנצפה. מצמצמים רק אחרי החישוב. | [7.5](family-07-population/QUESTIONS.md#q5) · [4.1](family-04-window-metrics/QUESTIONS.md#q1) | `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `JOIN`, `LEFT JOIN`, `OVER`, `PARTITION BY`, `PERCENTILE_CONT`, `PERCENTILE_DISC`, `UNNEST` |
| [9.9](family-09-time-series/QUESTIONS.md#q9) · ערוצים מובילים בממוצע נע | החלון הראשון נע לאורך החודשים בתוך ערוץ. השני משווה בין הערוצים בתוך חודש. קובעים את תקופת הפלט רק אחרי חישוב הממוצע. | [9.3](family-09-time-series/QUESTIONS.md#q3) · [9.4](family-09-time-series/QUESTIONS.md#q4) · [6.15](family-06-ranking/QUESTIONS.md#q15) | `AVG`, `COALESCE`, `CROSS JOIN`, `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `IS NOT DISTINCT FROM`, `JOIN`, `LEFT JOIN`, `OVER`, `PARTITION BY`, `QUALIFY`, `RANK`, `ROWS`, `SUM`, `UNNEST` |
| [9.10](family-09-time-series/QUESTIONS.md#q10) · ערוצים עם הגידול הגדול ביותר בהכנסה לביקור | סוכמים הזמנות וביקורים בנפרד. שומרים חודשים ריקים עד אחרי חישוב ההשהיה, אחרת משווים בטעות לחודש הפעיל האחרון. | [7.10](family-07-population/QUESTIONS.md#q10) · [9.1](family-09-time-series/QUESTIONS.md#q1) · [6.7](family-06-ranking/QUESTIONS.md#q7) | `COALESCE`, `COUNT`, `CROSS JOIN`, `CTE`, `DATE_TRUNC`, `DISTINCT`, `GENERATE_DATE_ARRAY`, `GROUP BY`, `IS NOT DISTINCT FROM`, `JOIN`, `LAG`, `LEFT JOIN`, `NULL`, `OVER`, `PARTITION BY`, `QUALIFY`, `RANK`, `SAFE_DIVIDE`, `SUM`, `UNNEST` |
