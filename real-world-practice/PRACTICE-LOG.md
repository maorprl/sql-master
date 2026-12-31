# יומן תרגול

[ניווט](README.md) · [פערים](GAPS.md) · [כיסוי](COVERAGE.md)

18 שאלות נרשמו. רק עבור RW-001 דווח על קבלה באתר. דרגת הקושי משקפת את עמוד המקור. ב־RW-013 התרגול התבסס על שחזור.

| מזהה | תאריך | מקור וקישור | קושי במקור | מיומנויות ומזהי כיסוי | תוצאה ובסיס בדיקה | עצמאות | מקור הקושי | פער והמשך |
|---|---|---|---|---|---|---|---|---|
| RW-001 | 2026-12-30 | [Histogram of Tweets](https://datalemur.com/questions/sql-histogram-tweets) | Easy (לפי דיווח המשתמש) | 1.7, X1, X5 | Solved באתר לפי דיווח המשתמש, PostgreSQL 14, 18:35 | רמז | זיהה אגרגציה על אגרגציה כאפשרות; ניסיון 1: חסר GROUP BY פנימי וכינויים הפוכים; ניסיון 2: תוקנה הלוגיקה, חסר כינוי פלט; ניסיון 3: התקבל | G-001: בדיקה עצמאית חוזרת |
| RW-002 | 2026-12-30 | [Data Science Skills](https://datalemur.com/questions/matching-skills) | Easy | 1.3, 3.4, X5, X7 | בדיקה לוגית | פתרון מודרך | זיהוי ספירה משתמעת בתנאי כל הכישורים; WHERE IN לבדו אינו מספיק | G-002 |
| RW-003 | 2026-12-30 | [Page With No Likes](https://datalemur.com/questions/sql-page-with-no-likes) | Easy | 3.1, X3, X4 | בדיקה לוגית | רמז | זיהוי עצמאי של LEFT JOIN; תיקון עמודת NULL ופלט; מיון הוסבר | בדיקת יישום חוזרת |
| RW-004 | 2026-12-30 | [Unfinished Parts](https://datalemur.com/questions/tesla-unfinished-parts) | Easy | 1.3, X4 | בדיקה לוגית | רמז | IS NULL נכון; הפלט תוקן לפי הסכמה | אין פער פעיל |
| RW-005 | 2026-12-30 | [Laptop vs. Mobile Viewership](https://datalemur.com/questions/laptop-mobile-viewership) | Easy | 1.4, X5, X10 | בדיקה לוגית של פתרונות מודרכים | פתרון מודרך | ספירה מותנית, CASE וערכי אוכלוסייה; אין אישור לפתרון עצמאי סופי | G-003 |
| RW-006 | 2026-12-30 | [Average Post Hiatus (Part 1)](https://datalemur.com/questions/sql-average-post-hiatus-1) | Easy | 1.2, 1.3, X7, X8, X10 | בדיקה לוגית | רמז | שלד עצמאי; פונקציות תאריך ו-MIN/MAX סופקו; המרה ל-DATE הוסברה | G-004 |
| RW-007 | 2026-12-30 | [Teams Power Users](https://datalemur.com/questions/teams-power-users) | Easy | 1.2, 6.1, X8 | בדיקה לוגית | רמז | Top N עצמאי; סינון חודש ושנה בסיוע | G-004 |
| RW-008 | 2026-12-30 | [Duplicate Job Listings](https://datalemur.com/questions/duplicate-job-listings) | Easy | 1.3, 1.6, X1, X4, X5 | בדיקה לוגית | פתרון מודרך | קיבוץ לפי שילוב עמודות; זיהוי חישוב מקדים ושינוי רמת פירוט; חלוקת החישובים בין שלבי CTE דרשה סיוע; תחביר WITH תקין | G-001 בעדיפות גבוהה |
| RW-009 | 2026-12-30 | [Cities With Completed Trades](https://datalemur.com/questions/completed-trades) | Easy | 1.2, 1.5, 6.1, X3 | בדיקה לוגית | עצמאי לאחר שאלת הבהרה כללית | חשד ראשוני בצורך בשני שלבים; פתרון נכון ללא CTE בהנחת מפתח משתמש ייחודי | ראיה להבחנה בין JOIN לחישוב מקדים; אין פער חדש |
| RW-010 | 2026-12-30 | [Average Review Ratings](https://datalemur.com/questions/sql-avg-review-ratings) | Easy | 1.2, X5, X8 | בדיקה לוגית | רמז | תחביר EXTRACT ו-ROUND סופק; בלבול בין חילוץ ערך להשוואה; מיון הושלם לאחר משוב | G-004 |
| RW-011 | 2026-12-31 | [Well Paid Employees](https://datalemur.com/questions/sql-well-paid-employees) | Easy | X3 | בדיקה לוגית | רמז | SELF JOIN זוהה; כיוון המפתח ותפקידי הכינויים דרשו סיוע | G-005 |
| RW-012 | 2026-12-31 | [Final Account Balance](https://datalemur.com/questions/final-account-balance) | Easy | 1.2, 1.4, X5 | בדיקה לוגית | פתרון מודרך | סכימה מותנית עם סימן, זיהוי תנאי וקיבוץ | G-003 |
| RW-013 | 2026-12-31 | [QuickBooks vs TurboTax](https://datalemur.com/questions/quickbooks-vs-turbotax) (תרגול לפי שחזור) | Easy | 1.4 | פתרון מודרך; דוגמה סינתטית לא הורצה | רמז ופתרון מלא | ספירה מותנית ו-LIKE לאחר קישור ל-RW-005; ביטוי ראשון עצמאי | G-003 |
| RW-014 | 2026-12-31 | [App Click-through Rate (CTR)](https://datalemur.com/questions/click-through-rate) | Easy | 1.4, 5.1, 5.2, X8, X10 | בדיקה לוגית; שם עמודת תאריך לא אומת | רמז ופתרון מלא | מונה ומכנה וקיבוץ עצמאיים; חסרו שנה, ROUND ו-100.0 | G-003, G-004 |
| RW-015 | 2026-12-31 | [Second Day Confirmation](https://datalemur.com/questions/second-day-confirmation) | Easy | 1.3, X3, X8, X10 | בדיקה לוגית והשוואה לפתרון הרשמי שסופק | רמז | תחביר הפרש ימים סופק; JOIN ותנאי אישור נכתבו עצמאית | G-004 |
| RW-016 | 2026-12-31 | [IBM db2 Product Analytics](https://datalemur.com/questions/sql-ibm-db2-product-analytics) | Easy | 1.5, 1.7, 7.1, X1, X3, X4, X5, X8 | בדיקה לוגית והשוואה לפתרון שסופק | פתרון מודרך | זוהו שתי ספירות ונבחר LEFT JOIN. נדרש סיוע במיקום התנאי, שנה ורבעון, תחום הכינוי וקיבוץ חיצוני | G-001, G-004, G-006 |
| RW-017 | 2026-12-31 | [Cards Issued Difference](https://datalemur.com/questions/cards-issued-difference) | Easy | 1.2 | בדיקה לוגית | רמז | הוצעו CASE ו־SUM. לאחר מתן MAX ו־MIN הקיבוץ, החיסור והמיון נכתבו עצמאית | לבדוק בחירת מדדים בתרגיל הבא מסוג זה |
| RW-018 | 2026-12-31 | [Compressed Mean](https://datalemur.com/questions/alibaba-compressed-mean) | Easy | 5.6, X5, X10 | קריאת פתרון בלבד | חשיפה לפתרון | לא הוגש ניסיון עצמאי. הוסברו משקל השכיחות, מכפלה בתוך SUM והמרה לעשרוני | G-007, G-008 |

**המשך** · אין שאלה פעילה. הבאה RW-019. ביקורת אחרי RW-020.

**אופן התיעוד** · מפרידים בין מידת הסיוע לבין בסיס האימות. חשיפה לפתרון אינה ניסיון עצמאי. משמרים את היסטוריית הניסיונות גם אחרי סגירת פער.
