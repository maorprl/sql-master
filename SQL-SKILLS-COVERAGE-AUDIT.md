# ביקורת כיסוי SQL לראיונות Senior Data Analyst

**החלטה מוצעת** · להשאיר תשע משפחות. להקדים את 7.1, להוסיף בדיקות קצרות ליד התרגילים שבהם מתקבלת ההחלטה לראשונה ולתרגל בנפרד נתונים לא נקיים. אין צורך לחזור להתחלה.

## איך נבדק הכיסוי

נקודת המוצא היא משימת אנליסט מקצה לקצה. מגדירים אוכלוסייה ויחידת ספירה, בודקים את נתוני המקור, מחברים, מחשבים, בוחרים רשומות לאורך זמן ומאמתים את התוצאה. זו מסגרת הערכה מוצעת לראיונות ולמבחני בית. המשקל של כל מיומנות תלוי בתפקיד. להשוואה חיצונית ראו [DataLemur](https://datalemur.com/blog/sql-interview-cheat-sheet), [חיבורים](https://datalemur.com/sql-tutorial/sql-joins-inner-outer-left-right) ו[ביצועי BigQuery](https://docs.cloud.google.com/bigquery/docs/best-practices-performance-compute).

נבדקו 179 זוגות של שאלות ופתרונות לפי מזהה, מול [המסלול](LEARNING-PATH.md), [הסכמה](SCHEMA.md) ו[שיטת הפתרון](SQL-PROBLEM-SOLVING.md). במסלול 127 שאלות שונות ועוד שלושה מימושים חוזרים בשלבים 39, 41 ו־48. 52 שאלות הן חיזוק לבחירה. שבע שאלות [ההרחבה](stage-2/QUESTIONS.md) נבדקו בנפרד. זו בדיקה סטטית של תוכן וקוד. לא הורצו שאילתות על נתוני המקור ולא נמדדה שליטה אישית.

**ישיר** פירושו שהדרישה העסקית בוחנת את ההחלטה. **משולב** פירושו שמשתמשים בה כחלק מתרגיל רחב. **חלופה** מציינת שהתחביר מופיע במימוש נוסף. **חסר** פירושו שלא נמצא תרגיל ייעודי בתשעה הבנקים. מספרי השלבים מתייחסים לסדר הקיים לפני שינויים. ההפניות במטריצה הן דוגמאות. הנספח מפרט את כל השאלות.

## ממצא מרכזי · שימור אוכלוסייה

בשלב 17, שאלה 1.27, תנאי השנה חל על ההזמנות משמאל. תנאי המחיר מימין חל בתוך הספירות, והזמנה אחת יכולה להשתתף בשתיהן. ב־7.1 תנאי השנה חל על ההזמנות מימין וכל לקוח חייב להישאר. ב־3.2 מחפשים דווקא את מי שאין לו התאמה. שלוש השאלות דורשות החלטות שונות.

לפני 7.1 יש תשעה פתרונות ראשיים במסלול עם LEFT JOIN. אלה 1.27, 1.41–1.45, 4.10, 5.6 ו־5.22. ב־1.44 אפשר לראות הגבלה בחיבור גם בחלופה, ובשלב 66 החלופה של 3.2 כבר מדגימה תנאי תאריך ב־ON. רק בשלב 107 מבודדים ספירה שנתית כולל אפסים בתרגיל פשוט.

**תיקון לסעיפים 2 ו־3 במתודולוגיה** · אחרי זיהוי התנאי שואלים ״אם אין אף אירוע שעומד בתנאי, האם הישות עדיין חייבת להופיע?״ אם כן, מגדירים מה נחשב התאמה ב־ON או מסננים את מקור האירועים לפני החיבור. אם מדדים אחרים צריכים גם אירועים מחוץ לתנאי, שוקלים תנאי בתוך המדד. WHERE פועל על תוצאת החיבור. תנאי על הצד הימני שדוחה NULL יסיר את השורה ללא התאמה.

| נתוני עובד | מספר שאילתות נדרש ברבעון | טעות שהמקרה חושף |
|---|---:|---|
| אין שאילתות כלל | 0 | COUNT(*) סופר את שורת העובד |
| שאילתה ביוני בלבד | 0 | הוספת OR query_id IS NULL ב־WHERE עדיין מאבדת אותו |
| שאילתה ב־1 ביולי ואחת ב־1 באוקטובר | 1 | גבול עליון צריך להוציא את אוקטובר |
| שתי שאילתות בספטמבר | 2 | יש לספור שאילתות לפני שסופרים עובדים |

בדיקת קבלה ל־RW-016 על נתוני הדוגמה הסינתטיים האלה בלבד — ארבעה עובדים, שניים בדלי אפס. סכום מספרי העובדים בכל הדליים חייב להיות ארבעה. סכום מכפלות גודל הדלי במספר העובדים חייב להיות שלוש. שני הסכומים בנפרד עשויים להסתיר טעות שיוך, לכן בודקים גם את רמת העובד.

## מטריצת מיומנויות

| החלטה או מיומנות | עומק וראיות | סדר ופעולה מוצעת |
|---|---|---|
| הגדרת שורת מקור, שורת פלט ומפתח | משולב ב־1.3, 1.5, 1.7 ובסכמה | לפני 1.3 לבקש דוגמה לשתי שורות מאותו לקוח |
| טווח זמן וחיתוך תנאים | משולב מ־1.1, ישיר ב־1.12 לבחירה | להפעיל את 1.12 אחרי 1.10 ולבקש להסביר WHERE מול HAVING |
| AND, OR, סוגריים ורשימת ערכים | 3.15 ו־3.16 בוחנות לוגיקה בין קבוצות. 3.8 משתמשת בשאילתה פנימית | חסרה בחירה פשוטה בין רשימת ערכים לבין כמה דרישות לאותה ישות |
| טקסט, LIKE, רווחים ואחידות אותיות | חסר | לפני 1.13 לסווג שמות מוצר עם גרסאות ורווחים ולבדוק התאמה שגויה |
| NULL כתכונת רשומה | ישיר ב־5.21 לבחירה | להקדים בדיקה מול מזהה חסר לפני החיבור הראשון |
| מפתחות 1:N ותרומת כל צד | משולב ב־1.21–1.24 | בשלב 13 לחזות כמה שורות יקבל לקוח עם שתי הזמנות |
| זיהוי מפתח מורכב | 7.6–7.7 משולב, N2 ישיר בהרחבה | להדגים התנגשות של אותו מזהה בשני סוגי נכסים |
| שמירת ישויות וספירת אפס | ישיר ב־7.1, שלב 107 | להעביר אחרי 1.22 ולפני 1.23, לשמור מזהה |
| אפס לעומת ממוצע חסר | ישיר ב־7.2 | להשאיר אחרי לימוד ממוצעים וחלונות |
| הכפלת מדד מהצד היחיד | ישיר ב־1.23–1.24, 1.39 | להשוות הזמנה עם שני פריטים לשתי הזמנות באותו סכום |
| שתי טבלאות בנות בלתי תלויות | ישיר ב־1.42–1.43 | סדר מתאים אחרי אגרגציה מוקדמת. לבדוק 2 פריטים כפול 3 תשלומים |
| קשר M:N | משולב ב־N2 בהרחבה | לבדוק בנפרד שיוך כפול ואחריות משותפת |
| השוואת עובד למנהל באותה טבלה | חסר תרגיל ישיר. N1 עוסק בקשרים דו־כיווניים | אחרי 1.21 לתרגל כיוון מזהים ומנהל ללא מנהל |
| התאמה לפי אי־שוויון או טווח | 7.7 תנאי חד־צדדי, 9.6 חלופה, N4 תוקף מלא | להשאיר בהרחבה ולבדוק חפיפה ובחירת הרשומה התקפה |
| קיום והיעדר | ישיר ב־3.1–3.2, שלבים 65–66 | לחזור על 7.1 מול 3.2 ולהשוות מי מופיע בפלט |
| דרישות מצטברות לאותה ישות | ישיר ב־3.11–3.12, 3.19 | להבחין בין אותה הזמנה לאותו לקוח. מתאים ל־RW-002 |
| איחוד, חיתוך והפרש | 3.15, 3.9, 3.10 ישיר עסקית. האופרטורים בחלופות, N1 משתמש באיחוד | לתרגל מימוש נוסף רק כשיש צורך בתחביר |
| צירוף יומני אירועים ללא איבוד חזרות | חסר. UNION ALL ב־1.33 מייצר קלט | להוסיף מקרה של שתי רכישות זהות למראה בשני מקורות |
| התאמת שני דוחות משני הכיוונים | חסר תרגיל התאמה מלא | לבקש רשומות רק בימין, רק בשמאל והפרשי סכום במשותפות |
| זיהוי כפילות עסקית | חסר תרגיל ממוקד בבסיס. N2 מטפל בשיוכים כפולים | RW-008 מתאים. לבדוק חברה עם שתי קבוצות כפולות |
| בחירת גרסה מייצגת | ישיר ב־6.21 וב־6.22 לבחירה | להבחין בין בחירת אירוע מועדף למחיקת כפילות טעינה |
| ספירה וסכימה מותנית | ישיר ב־1.13–1.16, 1.19 לפי לקוח לבחירה | להוסיף ל־1.19 סכום עם סימן לפי סוג תנועה כמו RW-012 |
| שינוי רמת פירוט וחישובי ביניים | ישיר ב־1.28–1.36 | להציג 1.33 לפני 1.28 למי שמתקשה להבין מה סופרים בשלב החיצוני |
| סיווג אחרי סיכום | ישיר ב־1.31, 1.36 | סדר מתאים. לבדוק לקוח שרק סכום הזמנותיו עובר את הסף |
| רף כללי, קבוצתי והיסטורי | ישיר במשפחה 2 וב־4.7–4.14 | להשאיר. לבדוק מי קובע את הרף ומי נכלל בפלט |
| הצמדת מדד בלי לצמצם שורות | ישיר ב־4.1–4.5 | להשוות ל־1.5 לפי מספר שורות צפוי |
| שילוב שני חישובים עצמאיים | ישיר ב־5.10 | להשאיר ולהסביר למה אין צורך בחיבור ברמת האירוע |
| יחסים ומכנה אפס | ישיר ב־5.17, משולב ב־5.2 | לבדוק ערוץ שיש בו ביקורים אבל אין סלים |
| משקולות וממוצע ממוצעים | ישיר ב־5.11–5.12 בשלבים 87–88 | להשתמש בשני חודשים בעלי נפח שונה |
| המרת טיפוסים, חלוקה ועיגול | חסר תרגיל ייעודי להמרה ולעיגול. SAFE_DIVIDE קיים | בצמוד ל־RW-014 להשוות 1 מתוך 3 ב־PostgreSQL וב־GoogleSQL |
| תאריך מול חותמת זמן וגבול יום | משולב ב־1.35, 5.11, 6.22 | להוסיף חציית חצות בהפרש דקות, להגדיר אזור זמן |
| חודש ושנה, חילוץ מול קיבוץ | ישיר ב־1.6–1.7. EXTRACT בחלופת 1.7 וברבעון 7.8 לבחירה | לבדוק ינואר בשתי שנים ולבחור בין מספר חודש לתחילת חודש |
| הפרש ימים והוספת יום | DATE_DIFF ב־8.2 בשלב 116. DATE_SUB בחלופת 9.6 | להקדים תרגול עם RW-006 ו־RW-015. חסר מקרה עצמאי של היום הבא |
| דירוג, תיקו ובחירה דטרמיניסטית | ישיר ב־6.1, 6.6–6.9 | 6.3–6.5 לבחירה. להפעיל אם ההבדל בין שלוש הגדרות הדירוג אינו ברור |
| מועד הסינון ביחס לדירוג | ישיר ב־6.11–6.12 | לשמור כזוג מול לקוח שהזמנתו הראשונה קטנה |
| רצף, הפסקות וחלוקה לתקופות | ישיר ב־8.1–8.10 | לבדוק שני אירועים באותו מועד ואירוע קודם מחוץ לשנה |
| לוח מלא וצירופי ממדים חסרים | ישיר ב־7.5–7.7 | להשאיר לפני משפחה 9 גם אם 7.1 הוקדמה |
| מצטבר, נע, שורות מול ימים | ישיר ב־9.3–9.6 | סדר מתאים. לבחון שבוע עם יום חסר |
| חציון ואחוזונים | 9.8 לבחירה, 6.18–6.19 למיקום יחסי | לתעדף 9.8 לתפקיד עם מדדי התפלגות |
| קבוצות הצטרפות ושימור | N5–N6 בהרחבה | להבחין בין נטישה לבין חסר בזמן מעקב |
| עמודות מקבילות ושינוי מבנה | 1.13 ו־1.19 מציגות מדדים במקביל. אין משימת UNPIVOT ייעודית | הרחבה לפי תפקיד. אין צורך לחייב PIVOT כשחישוב מותנה מספיק |
| אימות תוצאה מול מקור | בדיקות מופיעות בפתרונות, למשל 1.27 ו־7.1 | לפני פתיחת פתרון לנסח בדיקת שימור ספירה או סכום |
| ביקורת ביצועים ועלות | 1.42 מדגימה צמצום לפני חיבור. חסרה השוואה מדודה | במבחן בית ב־BigQuery להשוות נפח קריאה ומספר שורות ביניים תוך וידוא שקילות |

## תכנית תיקון לפי סדר עדיפות

1. **עכשיו, בתוך RW-016** · לחזות תוצאה לעובד שפעל רק ביוני. להשלים עצמאית את הספירה לעובד ואת ההיסטוגרמה. אין לסגור פער על סמך קריאת פתרון.
2. **במסלול הקיים** · אחרי 1.22 לתרגל את 7.1. בשלב המקורי להפוך אותה לחזרה קצרה מול 7.2. לשלב את 1.12 ואת 1.19 לפי הצורך. מספור השאלות נשמר.
3. **בתרגול מעורב** · להיעזר ב־RW-011 לכיוון חיבור, RW-013 לטקסט, RW-008 לכפילות עסקית, RW-014 לחלוקה ו־RW-015 לתאריכים. אלה תרגילים שכבר נראו. למדידת שליטה יש לתת וריאציה חדשה בלי כותרת נושא.
4. **השלמה חדשה אחת למבחן בית** · שני מקורות מכילים תשלומים. לכל שורה מקור, מזהה מקומי, מזהה עסקה משותף, זמן עדכון וסכום. תחילה לשמור את כל אירועי שני המקורות ולהוסיף מזהה מקור. אחר כך לבחור גרסה אחרונה לכל עסקה בכל מקור לפי זמן ומזהה מקומי שובר שוויון. לבסוף להציג לכל עסקה אם הופיעה רק במקור אחד, בשניהם באותו סכום או בשניהם בסכום שונה. לבדוק ששני תשלומים שונים באותו סכום נשמרו ושסכומי הדוח מתיישבים עם הגרסאות שנבחרו בכל מקור. כך אפשר לבחון איחוד, כפילויות והתאמה דו־צדדית במשימה אחת.

## נספח · אינדקס שאלות ופתרונות

העמודות הטכניות נוצרו בסריקה של קטעי SQL. הן מציגות מבנים נבחרים בלבד. העמודה האחרונה מציגה מבנים נוספים שנמצאו בקטעי קוד אחרי הפתרון הראשון, ללא המימושים החוזרים של משפחה 2. מקף פירושו שלא זוהה מבנה נוסף מהרשימה. הסריקה אינה קובעת את העומק הפדגוגי.

### משפחה 1 · 47 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [1.1 היקף הזמנות](family-01-aggregations/QUESTIONS.md#q1) | 1 | [SQL](family-01-aggregations/SOLUTIONS.md#q1)  | — |
| [1.2 הכנסה שנתית ושווי הזמנה ממוצע](family-01-aggregations/QUESTIONS.md#q2) | 2 | [SQL](family-01-aggregations/SOLUTIONS.md#q2)  | — |
| [1.3 מספר קונים](family-01-aggregations/QUESTIONS.md#q3) | 3 | [SQL](family-01-aggregations/SOLUTIONS.md#q3) DISTINCT | — |
| [1.4 היקף רכישות יקרות](family-01-aggregations/QUESTIONS.md#q4) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q4)  | — |
| [1.5 פעילות לקוחות](family-01-aggregations/QUESTIONS.md#q5) | 4 | [SQL](family-01-aggregations/SOLUTIONS.md#q5) GROUP BY | — |
| [1.6 הכנסות חודשיות](family-01-aggregations/QUESTIONS.md#q6) | 5 | [SQL](family-01-aggregations/SOLUTIONS.md#q6) DATE_TRUNC, GROUP BY | — |
| [1.7 פעילות חודשית לפי לקוח](family-01-aggregations/QUESTIONS.md#q7) | 6 | [SQL](family-01-aggregations/SOLUTIONS.md#q7) DATE_TRUNC, GROUP BY | EXTRACT |
| [1.8 פרופיל רכישות](family-01-aggregations/QUESTIONS.md#q8) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q8) GROUP BY | — |
| [1.9 כמות יחידות לפי מוצר](family-01-aggregations/QUESTIONS.md#q9) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q9) GROUP BY | — |
| [1.10 רשימת קונים חוזרים](family-01-aggregations/QUESTIONS.md#q10) | 7 | [SQL](family-01-aggregations/SOLUTIONS.md#q10) GROUP BY, HAVING | — |
| [1.11 קונים פעילים בעלי הוצאה גבוהה](family-01-aggregations/QUESTIONS.md#q11) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q11) GROUP BY, HAVING | — |
| [1.12 לקוחות עם שלוש הזמנות גדולות לפחות](family-01-aggregations/QUESTIONS.md#q12) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q12) GROUP BY, HAVING | COUNTIF, CASE |
| [1.13 התפלגות סכומי הזמנות](family-01-aggregations/QUESTIONS.md#q13) | 8 | [SQL](family-01-aggregations/SOLUTIONS.md#q13) COUNTIF | — |
| [1.14 קונים לפי סכום הזמנה](family-01-aggregations/QUESTIONS.md#q14) | 9 | [SQL](family-01-aggregations/SOLUTIONS.md#q14) DISTINCT, CASE | — |
| [1.15 הכנסות לפי סכום הזמנה](family-01-aggregations/QUESTIONS.md#q15) | 10 | [SQL](family-01-aggregations/SOLUTIONS.md#q15) CASE | — |
| [1.16 שווי לפי מדרגת הזמנה](family-01-aggregations/QUESTIONS.md#q16) | 11 | [SQL](family-01-aggregations/SOLUTIONS.md#q16)  | — |
| [1.17 שיעור הזמנות גדולות](family-01-aggregations/QUESTIONS.md#q17) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q17) SAFE_DIVIDE, COUNTIF | — |
| [1.18 מדרגות הזמנה חודשיות](family-01-aggregations/QUESTIONS.md#q18) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q18) DATE_TRUNC, COUNTIF, GROUP BY | — |
| [1.19 תוצאות ניסיונות תשלום](family-01-aggregations/QUESTIONS.md#q19) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q19) COUNTIF, GROUP BY | — |
| [1.20 קונים עם הזמנות גדולות](family-01-aggregations/QUESTIONS.md#q20) | 12 | [SQL](family-01-aggregations/SOLUTIONS.md#q20) COUNTIF, GROUP BY, HAVING | — |
| [1.21 הכנסה לפי ערוץ](family-01-aggregations/QUESTIONS.md#q21) | 13 | [SQL](family-01-aggregations/SOLUTIONS.md#q21) JOIN, GROUP BY | — |
| [1.22 יחידות שנרכשו לפי לקוח](family-01-aggregations/QUESTIONS.md#q22) | 14 | [SQL](family-01-aggregations/SOLUTIONS.md#q22) JOIN, GROUP BY | — |
| [1.23 מספר הזמנות המכילות פריטים](family-01-aggregations/QUESTIONS.md#q23) | 15 | [SQL](family-01-aggregations/SOLUTIONS.md#q23) DISTINCT, JOIN, GROUP BY | — |
| [1.24 סכום הזמנה וכמות יחידות](family-01-aggregations/QUESTIONS.md#q24) | 16 | [SQL](family-01-aggregations/SOLUTIONS.md#q24) JOIN, GROUP BY | — |
| [1.25 הזמנות לפי ערוץ גיוס](family-01-aggregations/QUESTIONS.md#q25) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q25) COUNTIF, JOIN, GROUP BY | — |
| [1.26 יחידות לפי קטגוריה](family-01-aggregations/QUESTIONS.md#q26) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q26) JOIN, GROUP BY | — |
| [1.27 הזמנות לפי מחיר יחידה](family-01-aggregations/QUESTIONS.md#q27) | 17 | [SQL](family-01-aggregations/SOLUTIONS.md#q27) DISTINCT, CASE, LEFT JOIN, GROUP BY | — |
| [1.28 הוצאה שנתית ממוצעת לקונה](family-01-aggregations/QUESTIONS.md#q28) | 18 | [SQL](family-01-aggregations/SOLUTIONS.md#q28) WITH, GROUP BY | — |
| [1.29 קונים חוזרים](family-01-aggregations/QUESTIONS.md#q29) | 19 | [SQL](family-01-aggregations/SOLUTIONS.md#q29) WITH, GROUP BY, COUNTIF | HAVING |
| [1.30 מספר קונים בעלי הוצאה גבוהה](family-01-aggregations/QUESTIONS.md#q30) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q30) WITH, GROUP BY, COUNTIF | HAVING |
| [1.31 פילוח קונים לפי הוצאה](family-01-aggregations/QUESTIONS.md#q31) | 20 | [SQL](family-01-aggregations/SOLUTIONS.md#q31) WITH, GROUP BY, COUNTIF | — |
| [1.32 מספר לקוחות ממוצע בחודש](family-01-aggregations/QUESTIONS.md#q32) | 21 | [SQL](family-01-aggregations/SOLUTIONS.md#q32) WITH, DATE_TRUNC, DISTINCT, GROUP BY | — |
| [1.33 קונים לפי מספר הזמנות מתוך סיכום נתון](family-01-aggregations/QUESTIONS.md#q33) | 22 | [SQL](family-01-aggregations/SOLUTIONS.md#q33) WITH, UNION ALL, GROUP BY | — |
| [1.34 התפלגות תדירות רכישה](family-01-aggregations/QUESTIONS.md#q34) | 23 | [SQL](family-01-aggregations/SOLUTIONS.md#q34) WITH, GROUP BY | — |
| [1.35 תדירות ביקורים של לקוחות](family-01-aggregations/QUESTIONS.md#q35) | 24 | [SQL](family-01-aggregations/SOLUTIONS.md#q35) WITH, GROUP BY | — |
| [1.36 התפלגות קונים לפי מדרגת הוצאה](family-01-aggregations/QUESTIONS.md#q36) | 25 | [SQL](family-01-aggregations/SOLUTIONS.md#q36) WITH, GROUP BY, CASE | — |
| [1.37 הוצאה ממוצעת לקונה לפי ערוץ](family-01-aggregations/QUESTIONS.md#q37) | 26 | [SQL](family-01-aggregations/SOLUTIONS.md#q37) WITH, JOIN, GROUP BY | — |
| [1.38 מדרגות הוצאה לפי ערוץ](family-01-aggregations/QUESTIONS.md#q38) | 27 | [SQL](family-01-aggregations/SOLUTIONS.md#q38) WITH, JOIN, GROUP BY, COUNTIF | — |
| [1.39 הכנסות ויחידות לפי לקוח](family-01-aggregations/QUESTIONS.md#q39) | 28 | [SQL](family-01-aggregations/SOLUTIONS.md#q39) WITH, GROUP BY, JOIN | — |
| [1.40 הזמנות מרובות יחידות והכנסותיהן](family-01-aggregations/QUESTIONS.md#q40) | 29 | [SQL](family-01-aggregations/SOLUTIONS.md#q40) WITH, GROUP BY, COALESCE, JOIN | — |
| [1.41 הוצאה על הזמנות עם פריטים יקרים](family-01-aggregations/QUESTIONS.md#q41) | 30 | [SQL](family-01-aggregations/SOLUTIONS.md#q41) WITH, COUNTIF, GROUP BY, CASE, LEFT JOIN | — |
| [1.42 יחידות וניסיונות תשלום להזמנה](family-01-aggregations/QUESTIONS.md#q42) | 31 | [SQL](family-01-aggregations/SOLUTIONS.md#q42) WITH, GROUP BY, COALESCE, LEFT JOIN | — |
| [1.43 יחידות ותוצאות תשלום להזמנה](family-01-aggregations/QUESTIONS.md#q43) | 32 | [SQL](family-01-aggregations/SOLUTIONS.md#q43) WITH, GROUP BY, COUNTIF, COALESCE, LEFT JOIN | — |
| [1.44 הוצאה שנתית וניסיונות תשלום כושלים](family-01-aggregations/QUESTIONS.md#q44) | 33 | [SQL](family-01-aggregations/SOLUTIONS.md#q44) WITH, GROUP BY, COALESCE, LEFT JOIN | — |
| [1.45 פעילות קונים והיקף מכירות לפי ערוץ](family-01-aggregations/QUESTIONS.md#q45) | 34 | [SQL](family-01-aggregations/SOLUTIONS.md#q45) WITH, GROUP BY, DISTINCT, COALESCE, JOIN, LEFT JOIN | — |
| [1.46 היקף פעילות תשלומים חודשי](family-01-aggregations/QUESTIONS.md#q46) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q46) DATE_TRUNC, SAFE_DIVIDE, COUNTIF, GROUP BY | — |
| [1.47 קונים פעילים ובעלי הוצאה גבוהה](family-01-aggregations/QUESTIONS.md#q47) | בחירה | [SQL](family-01-aggregations/SOLUTIONS.md#q47) WITH, JOIN, GROUP BY, SAFE_DIVIDE, COUNTIF | — |

### משפחה 2 · 18 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [2.1 הזמנות חריגות בגודלן](family-02-reference-metrics/QUESTIONS.md#q1) | 35 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q1)  | WITH, CROSS JOIN |
| [2.3 ממוצע הזמנה לקונה](family-02-reference-metrics/QUESTIONS.md#q3) | 36 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q3) GROUP BY, HAVING | — |
| [2.22 הזמנות מול הממוצע](family-02-reference-metrics/QUESTIONS.md#q22) | בחירה | [SQL](family-02-reference-metrics/SOLUTIONS.md#q22)  | WITH, CROSS JOIN |
| [2.4 רף מהשנה הקודמת](family-02-reference-metrics/QUESTIONS.md#q4) | 37 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q4)  | — |
| [2.5 דצמבר מול השנה כולה](family-02-reference-metrics/QUESTIONS.md#q5) | 38 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q5)  | — |
| [2.23 השוואת שווי בין שנים](family-02-reference-metrics/QUESTIONS.md#q23) | בחירה | [SQL](family-02-reference-metrics/SOLUTIONS.md#q23)  | WITH, CROSS JOIN |
| [2.2 פער מהממוצע השנתי](family-02-reference-metrics/QUESTIONS.md#q2) | 40 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q2) WITH, CROSS JOIN | — |
| [2.6 תדירות רכישה גבוהה](family-02-reference-metrics/QUESTIONS.md#q6) | 42 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q6) WITH, GROUP BY | — |
| [2.8 קונים קבועים מעל הממוצע](family-02-reference-metrics/QUESTIONS.md#q8) | 43 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q8) WITH, GROUP BY, HAVING | — |
| [2.7 הוצאה שנתית מול קוני השנה שעברה](family-02-reference-metrics/QUESTIONS.md#q7) | בחירה | [SQL](family-02-reference-metrics/SOLUTIONS.md#q7) WITH, GROUP BY, HAVING | EXTRACT |
| [2.9 הזמנות מעל הממוצע האישי](family-02-reference-metrics/QUESTIONS.md#q9) | 44 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q9) WITH, GROUP BY, JOIN | — |
| [2.10 שינוי מול ההיסטוריה האישית](family-02-reference-metrics/QUESTIONS.md#q10) | 45 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q10) WITH, GROUP BY, JOIN | — |
| [2.11 הוצאה חריגה בערוץ](family-02-reference-metrics/QUESTIONS.md#q11) | 46 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q11) WITH, JOIN, GROUP BY, DISTINCT | — |
| [2.12 מחירי קטלוג בתוך קטגוריה](family-02-reference-metrics/QUESTIONS.md#q12) | 47 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q12)  | — |
| [2.29 מחיר מוצר מול יתר מוצרי הקטגוריה](family-02-reference-metrics/QUESTIONS.md#q29) | 49 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q29) DISTINCT | — |
| [2.24 מחיר עסקה מול מחירון הקטגוריה](family-02-reference-metrics/QUESTIONS.md#q24) | 50 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q24) WITH, GROUP BY, JOIN | — |
| [2.26 קונים מעל ממוצע הערוץ](family-02-reference-metrics/QUESTIONS.md#q26) | 51 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q26) WITH, JOIN, GROUP BY, COUNTIF, DISTINCT | — |
| [2.13 שיא אישי חדש](family-02-reference-metrics/QUESTIONS.md#q13) | 97 | [SQL](family-02-reference-metrics/SOLUTIONS.md#q13) JOIN, GROUP BY, HAVING | WITH, OVER, ROWS |

### משפחה 3 · 21 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [3.1 לקוחות שקנו השנה](family-03-existence/QUESTIONS.md#q1) | 65 | [SQL](family-03-existence/SOLUTIONS.md#q1) EXISTS | DISTINCT |
| [3.2 לקוחות ללא הזמנות](family-03-existence/QUESTIONS.md#q2) | 66 | [SQL](family-03-existence/SOLUTIONS.md#q2) EXISTS | LEFT JOIN, IS NULL |
| [3.3 רכישה בסכום גבוה](family-03-existence/QUESTIONS.md#q3) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q3) EXISTS | — |
| [3.4 לקוחות ללא רכישה גדולה](family-03-existence/QUESTIONS.md#q4) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q4) EXISTS | — |
| [3.5 קונים של הזמנות קטנות בלבד](family-03-existence/QUESTIONS.md#q5) | 67 | [SQL](family-03-existence/SOLUTIONS.md#q5) EXISTS | GROUP BY, HAVING |
| [3.6 הזמנות ללא תשלום מוצלח](family-03-existence/QUESTIONS.md#q6) | 68 | [SQL](family-03-existence/SOLUTIONS.md#q6) EXISTS | — |
| [3.7 מוצרים שלא נמכרו](family-03-existence/QUESTIONS.md#q7) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q7) EXISTS, JOIN | — |
| [3.8 קונים של מוצר מסוים](family-03-existence/QUESTIONS.md#q8) | 69 | [SQL](family-03-existence/SOLUTIONS.md#q8) EXISTS | — |
| [3.9 לקוחות שחזרו לקנות](family-03-existence/QUESTIONS.md#q9) | 70 | [SQL](family-03-existence/SOLUTIONS.md#q9) EXISTS | INTERSECT DISTINCT |
| [3.10 קונים שלא חזרו](family-03-existence/QUESTIONS.md#q10) | 71 | [SQL](family-03-existence/SOLUTIONS.md#q10) EXISTS | EXCEPT DISTINCT |
| [3.11 קנייה משתי קטגוריות](family-03-existence/QUESTIONS.md#q11) | 72 | [SQL](family-03-existence/SOLUTIONS.md#q11) WITH, DISTINCT, JOIN, EXISTS | — |
| [3.12 שתי קטגוריות בסל אחד](family-03-existence/QUESTIONS.md#q12) | 73 | [SQL](family-03-existence/SOLUTIONS.md#q12) WITH, DISTINCT, JOIN, GROUP BY, HAVING, COUNTIF | EXISTS |
| [3.13 לקוחות עם סל רב יחידות](family-03-existence/QUESTIONS.md#q13) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q13) WITH, GROUP BY, HAVING, EXISTS, JOIN | — |
| [3.14 קונים ללא סל רב יחידות](family-03-existence/QUESTIONS.md#q14) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q14) WITH, GROUP BY, HAVING, EXISTS, JOIN | — |
| [3.15 ביקור או קנייה](family-03-existence/QUESTIONS.md#q15) | 74 | [SQL](family-03-existence/SOLUTIONS.md#q15) EXISTS | UNION DISTINCT |
| [3.16 פעילות מסוג אחד בלבד](family-03-existence/QUESTIONS.md#q16) | 75 | [SQL](family-03-existence/SOLUTIONS.md#q16) EXISTS | — |
| [3.17 ביקור ללא רכישה שנתית](family-03-existence/QUESTIONS.md#q17) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q17) EXISTS | — |
| [3.18 תקלת תשלום ללא רכישה](family-03-existence/QUESTIONS.md#q18) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q18) EXISTS | — |
| [3.19 קנייה מכל הקטגוריות](family-03-existence/QUESTIONS.md#q19) | 76 | [SQL](family-03-existence/SOLUTIONS.md#q19) JOIN, GROUP BY, HAVING, DISTINCT | WITH, CROSS JOIN, LEFT JOIN, IS NULL, EXISTS |
| [3.20 קנייה בלעדית של ספרים](family-03-existence/QUESTIONS.md#q20) | בחירה | [SQL](family-03-existence/SOLUTIONS.md#q20) WITH, DISTINCT, JOIN, EXISTS | — |
| [3.21 תשלום שהצליח וגם נכשל](family-03-existence/QUESTIONS.md#q21) | 77 | [SQL](family-03-existence/SOLUTIONS.md#q21) WITH, GROUP BY, HAVING, COUNTIF, EXISTS, JOIN | — |

### משפחה 4 · 14 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [4.1 הצמדת הממוצע הכללי לכל רשומה](family-04-window-metrics/QUESTIONS.md#q1) | 52 | [SQL](family-04-window-metrics/SOLUTIONS.md#q1) OVER | — |
| [4.2 הצמדת ממוצע הקבוצה לכל רשומה](family-04-window-metrics/QUESTIONS.md#q2) | 53 | [SQL](family-04-window-metrics/SOLUTIONS.md#q2) OVER | — |
| [4.3 הצמדת כמה מדדים מאותה קבוצה לכל רשומה](family-04-window-metrics/QUESTIONS.md#q3) | בחירה | [SQL](family-04-window-metrics/SOLUTIONS.md#q3) OVER | — |
| [4.4 הצמדת ספירה מותנית תוך שמירה על כל הרשומות](family-04-window-metrics/QUESTIONS.md#q4) | 54 | [SQL](family-04-window-metrics/SOLUTIONS.md#q4) CASE, OVER | — |
| [4.5 הצמדת ממוצע לפי מאפיין מטבלה אחרת](family-04-window-metrics/QUESTIONS.md#q5) | 55 | [SQL](family-04-window-metrics/SOLUTIONS.md#q5) OVER, JOIN | — |
| [4.6 הצמדת ממוצע הסכומים לקבוצות שעברו סף ספירה](family-04-window-metrics/QUESTIONS.md#q6) | 56 | [SQL](family-04-window-metrics/SOLUTIONS.md#q6) WITH, GROUP BY, HAVING, OVER | — |
| [4.7 סינון רשומות לפי ממוצע הקבוצה שאליה הן שייכות](family-04-window-metrics/QUESTIONS.md#q7) | 57 | [SQL](family-04-window-metrics/SOLUTIONS.md#q7) QUALIFY, OVER | WITH, JOIN, GROUP BY |
| [4.8 סינון תקופה קצרה לפי ממוצע הקבוצה בתקופה רחבה יותר](family-04-window-metrics/QUESTIONS.md#q8) | 58 | [SQL](family-04-window-metrics/SOLUTIONS.md#q8) WITH, OVER | — |
| [4.9 סינון לפי שני ממוצעים בחלוקות שונות](family-04-window-metrics/QUESTIONS.md#q9) | 59 | [SQL](family-04-window-metrics/SOLUTIONS.md#q9) JOIN, QUALIFY, OVER | — |
| [4.10 סינון לפי ממוצע הסכומים לאחר השלמת ערכים חסרים באפס](family-04-window-metrics/QUESTIONS.md#q10) | 60 | [SQL](family-04-window-metrics/SOLUTIONS.md#q10) WITH, COALESCE, LEFT JOIN, GROUP BY, QUALIFY, OVER | — |
| [4.11 סינון סכומים לפי הממוצע בתוך כל קבוצה](family-04-window-metrics/QUESTIONS.md#q11) | 61 | [SQL](family-04-window-metrics/SOLUTIONS.md#q11) WITH, JOIN, GROUP BY, QUALIFY, OVER | — |
| [4.12 סינון סכומים לפי ממוצע הקבוצה והממוצע הכללי](family-04-window-metrics/QUESTIONS.md#q12) | 62 | [SQL](family-04-window-metrics/SOLUTIONS.md#q12) WITH, JOIN, GROUP BY, QUALIFY, OVER | — |
| [4.13 סינון לפי ממוצע הקבוצה וממוצע כללי מתקופה אחרת](family-04-window-metrics/QUESTIONS.md#q13) | 63 | [SQL](family-04-window-metrics/SOLUTIONS.md#q13) QUALIFY, OVER | — |
| [4.14 סינון לפי ממוצע יתר הרשומות בקבוצה](family-04-window-metrics/QUESTIONS.md#q14) | 64 | [SQL](family-04-window-metrics/SOLUTIONS.md#q14) WITH, OVER, SAFE_DIVIDE | — |

### משפחה 5 · 23 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [5.1 ביקורים עם הוספה לסל](family-05-ratios/QUESTIONS.md#q1) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q1) SAFE_DIVIDE | — |
| [5.2 מעבר מסל לקופה](family-05-ratios/QUESTIONS.md#q2) | 78 | [SQL](family-05-ratios/SOLUTIONS.md#q2) SAFE_DIVIDE | — |
| [5.3 מבקרים שקנו](family-05-ratios/QUESTIONS.md#q3) | 79 | [SQL](family-05-ratios/SOLUTIONS.md#q3) DISTINCT, SAFE_DIVIDE | WITH, GROUP BY |
| [5.21 חלק הניסיונות שלא נקשרו להזמנה](family-05-ratios/QUESTIONS.md#q21) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q21) COUNTIF, IS NULL, SAFE_DIVIDE | — |
| [5.13 המרות לפי ערוץ](family-05-ratios/QUESTIONS.md#q13) | 80 | [SQL](family-05-ratios/SOLUTIONS.md#q13) COUNTIF, SAFE_DIVIDE, JOIN, GROUP BY | — |
| [5.14 כישלונות תשלום בערוצי גיוס](family-05-ratios/QUESTIONS.md#q14) | 81 | [SQL](family-05-ratios/SOLUTIONS.md#q14) COUNTIF, SAFE_DIVIDE, JOIN, GROUP BY | — |
| [5.15 לקוחות עם כישלון תשלום](family-05-ratios/QUESTIONS.md#q15) | 82 | [SQL](family-05-ratios/SOLUTIONS.md#q15) DISTINCT, SAFE_DIVIDE, JOIN, GROUP BY | WITH, COUNTIF |
| [5.4 קונים בתדירות גבוהה](family-05-ratios/QUESTIONS.md#q4) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q4) WITH, GROUP BY, COUNTIF, SAFE_DIVIDE | — |
| [5.5 הוצאה גבוהה בקרב קונים חוזרים](family-05-ratios/QUESTIONS.md#q5) | 83 | [SQL](family-05-ratios/SOLUTIONS.md#q5) WITH, GROUP BY, HAVING, COUNTIF, SAFE_DIVIDE | — |
| [5.6 רכישה בקרב נרשמי ינואר](family-05-ratios/QUESTIONS.md#q6) | 84 | [SQL](family-05-ratios/SOLUTIONS.md#q6) SAFE_DIVIDE, LEFT JOIN, DISTINCT | — |
| [5.7 חזרת קונים משנה לשנה](family-05-ratios/QUESTIONS.md#q7) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q7) WITH, DISTINCT, SAFE_DIVIDE, LEFT JOIN | COUNTIF, GROUP BY |
| [5.8 הכנסה לנרשם](family-05-ratios/QUESTIONS.md#q8) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q8) COALESCE, SAFE_DIVIDE, LEFT JOIN, GROUP BY | — |
| [5.16 שיעור רכישה בערוצים](family-05-ratios/QUESTIONS.md#q16) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q16) SAFE_DIVIDE, LEFT JOIN, DISTINCT, GROUP BY | — |
| [5.17 המרת סלים בערוצים פעילים](family-05-ratios/QUESTIONS.md#q17) | 85 | [SQL](family-05-ratios/SOLUTIONS.md#q17) COUNTIF, SAFE_DIVIDE, JOIN, GROUP BY | — |
| [5.9 יחידות להזמנה](family-05-ratios/QUESTIONS.md#q9) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q9) COALESCE, DISTINCT, SAFE_DIVIDE, LEFT JOIN | WITH, GROUP BY |
| [5.10 עומס תשלומים ביחס למכירות](family-05-ratios/QUESTIONS.md#q10) | 86 | [SQL](family-05-ratios/SOLUTIONS.md#q10) WITH, SAFE_DIVIDE, CROSS JOIN | — |
| [5.11 חודש טיפוסי לעומת הביקור הטיפוסי](family-05-ratios/QUESTIONS.md#q11) | 87 | [SQL](family-05-ratios/SOLUTIONS.md#q11) WITH, DATE_TRUNC, GROUP BY, SAFE_DIVIDE | — |
| [5.12 מחיר ליחידה שנמכרה](family-05-ratios/QUESTIONS.md#q12) | 88 | [SQL](family-05-ratios/SOLUTIONS.md#q12) SAFE_DIVIDE, JOIN | — |
| [5.18 הזמנות עם מוצרי ספרים](family-05-ratios/QUESTIONS.md#q18) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q18) SAFE_DIVIDE, LEFT JOIN, DISTINCT, JOIN | — |
| [5.19 רכישות נוספות לאחר שנת הבסיס](family-05-ratios/QUESTIONS.md#q19) | בחירה | [SQL](family-05-ratios/SOLUTIONS.md#q19) WITH, COUNTIF, GROUP BY, SAFE_DIVIDE | — |
| [5.20 שינוי בהכנסה השנתית](family-05-ratios/QUESTIONS.md#q20) | 89 | [SQL](family-05-ratios/SOLUTIONS.md#q20) WITH, JOIN, GROUP BY, SAFE_DIVIDE | — |
| [5.22 קונים מקטגוריות שונות](family-05-ratios/QUESTIONS.md#q22) | 90 | [SQL](family-05-ratios/SOLUTIONS.md#q22) WITH, DISTINCT, JOIN, LEFT JOIN, GROUP BY, COUNTIF, SAFE_DIVIDE | — |
| [5.23 תרומת מוצר לקטגוריה](family-05-ratios/QUESTIONS.md#q23) | 91 | [SQL](family-05-ratios/SOLUTIONS.md#q23) WITH, JOIN, GROUP BY, SAFE_DIVIDE, OVER | — |

### משפחה 6 · 26 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [6.1 עשר ההזמנות הגדולות](family-06-ranking/QUESTIONS.md#q1) | 92 | [SQL](family-06-ranking/SOLUTIONS.md#q1) LIMIT | — |
| [6.2 כל הזמנות השיא](family-06-ranking/QUESTIONS.md#q2) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q2)  | QUALIFY, RANK, OVER |
| [6.3 מספר סידורי להזמנות](family-06-ranking/QUESTIONS.md#q3) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q3) ROW_NUMBER, OVER | — |
| [6.4 מיקום בתחרות](family-06-ranking/QUESTIONS.md#q4) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q4) RANK, OVER | — |
| [6.5 מדרגות שווי](family-06-ranking/QUESTIONS.md#q5) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q5) DENSE_RANK, OVER | — |
| [6.6 שלוש הזמנות לכל לקוח](family-06-ranking/QUESTIONS.md#q6) | 93 | [SQL](family-06-ranking/SOLUTIONS.md#q6) QUALIFY, ROW_NUMBER, OVER | WITH |
| [6.7 שלוש הראשונות וכל השוות](family-06-ranking/QUESTIONS.md#q7) | 94 | [SQL](family-06-ranking/SOLUTIONS.md#q7) QUALIFY, RANK, OVER | — |
| [6.8 שלוש מדרגות ההוצאה הגבוהות](family-06-ranking/QUESTIONS.md#q8) | 95 | [SQL](family-06-ranking/SOLUTIONS.md#q8) QUALIFY, DENSE_RANK, OVER | — |
| [6.9 ההזמנה האחרונה בשנה](family-06-ranking/QUESTIONS.md#q9) | 96 | [SQL](family-06-ranking/SOLUTIONS.md#q9) QUALIFY, ROW_NUMBER, OVER | — |
| [6.10 הרכישה השנייה](family-06-ranking/QUESTIONS.md#q10) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q10) QUALIFY, ROW_NUMBER, OVER | — |
| [6.11 הרכישה הגדולה הראשונה](family-06-ranking/QUESTIONS.md#q11) | 98 | [SQL](family-06-ranking/SOLUTIONS.md#q11) QUALIFY, ROW_NUMBER, OVER | — |
| [6.12 קנייה גדולה כבר בהתחלה](family-06-ranking/QUESTIONS.md#q12) | 99 | [SQL](family-06-ranking/SOLUTIONS.md#q12) QUALIFY, ROW_NUMBER, OVER | WITH |
| [6.13 הסכום השני בגובהו](family-06-ranking/QUESTIONS.md#q13) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q13) QUALIFY, DENSE_RANK, OVER | — |
| [6.14 הקונים המובילים](family-06-ranking/QUESTIONS.md#q14) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q14) GROUP BY, LIMIT | — |
| [6.15 מובילי ערוצי הגיוס](family-06-ranking/QUESTIONS.md#q15) | 100 | [SQL](family-06-ranking/SOLUTIONS.md#q15) WITH, JOIN, GROUP BY, QUALIFY, RANK, OVER | DISTINCT |
| [6.16 ערוצים לפי הצלחה בקופה](family-06-ranking/QUESTIONS.md#q16) | 101 | [SQL](family-06-ranking/SOLUTIONS.md#q16) WITH, SAFE_DIVIDE, JOIN, GROUP BY, HAVING, DENSE_RANK, OVER | — |
| [6.17 ארבע קבוצות קונים](family-06-ranking/QUESTIONS.md#q17) | 102 | [SQL](family-06-ranking/SOLUTIONS.md#q17) WITH, GROUP BY, NTILE, OVER | — |
| [6.18 מיקום יחסי בהוצאה](family-06-ranking/QUESTIONS.md#q18) | 103 | [SQL](family-06-ranking/SOLUTIONS.md#q18) WITH, GROUP BY, PERCENT_RANK, OVER | — |
| [6.19 שיעור הקונים עד כל סכום](family-06-ranking/QUESTIONS.md#q19) | 104 | [SQL](family-06-ranking/SOLUTIONS.md#q19) WITH, GROUP BY, CUME_DIST, OVER | — |
| [6.20 העשירון המוביל](family-06-ranking/QUESTIONS.md#q20) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q20) WITH, GROUP BY, QUALIFY, ROW_NUMBER, OVER | NTILE |
| [6.21 ניסיון התשלום המייצג](family-06-ranking/QUESTIONS.md#q21) | 105 | [SQL](family-06-ranking/SOLUTIONS.md#q21) QUALIFY, ROW_NUMBER, OVER, CASE | — |
| [6.22 ביקור מייצג ליום](family-06-ranking/QUESTIONS.md#q22) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q22) QUALIFY, ROW_NUMBER, OVER | — |
| [6.23 מוצרים מובילים לפי קטגוריה](family-06-ranking/QUESTIONS.md#q23) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q23) WITH, JOIN, GROUP BY, QUALIFY, ROW_NUMBER, OVER | — |
| [6.24 הזמנה אחרונה שלא שולמה בהצלחה](family-06-ranking/QUESTIONS.md#q24) | 106 | [SQL](family-06-ranking/SOLUTIONS.md#q24) WITH, QUALIFY, ROW_NUMBER, OVER, EXISTS | — |
| [6.25 הקונים המובילים מבין הפעילים](family-06-ranking/QUESTIONS.md#q25) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q25) WITH, JOIN, GROUP BY, HAVING, QUALIFY, ROW_NUMBER, OVER | — |
| [6.26 פעילים מתוך מובילי הערוץ](family-06-ranking/QUESTIONS.md#q26) | בחירה | [SQL](family-06-ranking/SOLUTIONS.md#q26) WITH, JOIN, GROUP BY, QUALIFY, ROW_NUMBER, OVER | — |

### משפחה 7 · 10 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [7.1 פעילות שנתית לכל לקוח](family-07-population/QUESTIONS.md#q1) | 107 | [SQL](family-07-population/SOLUTIONS.md#q1) LEFT JOIN, GROUP BY | — |
| [7.2 שווי הזמנה בקרב לקוחות רשומים](family-07-population/QUESTIONS.md#q2) | 108 | [SQL](family-07-population/SOLUTIONS.md#q2) COALESCE, LEFT JOIN, GROUP BY | — |
| [7.3 לקוחות ללא רכישה מול לקוחות קונים](family-07-population/QUESTIONS.md#q3) | 109 | [SQL](family-07-population/SOLUTIONS.md#q3) WITH, DISTINCT, COUNTIF, IS NULL, LEFT JOIN, GROUP BY | EXISTS |
| [7.4 תמונת הקטלוג](family-07-population/QUESTIONS.md#q4) | בחירה | [SQL](family-07-population/SOLUTIONS.md#q4) WITH, JOIN, GROUP BY, COALESCE, LEFT JOIN | — |
| [7.5 דוח הכנסה חודשי מלא](family-07-population/QUESTIONS.md#q5) | 110 | [SQL](family-07-population/SOLUTIONS.md#q5) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN | — |
| [7.6 כל ערוץ בכל חודש](family-07-population/QUESTIONS.md#q6) | 111 | [SQL](family-07-population/SOLUTIONS.md#q6) WITH, DISTINCT, GENERATE_DATE_ARRAY, DATE_TRUNC, JOIN, GROUP BY, COALESCE, CROSS JOIN, LEFT JOIN | — |
| [7.7 חודשי פעילות אפשריים](family-07-population/QUESTIONS.md#q7) | 112 | [SQL](family-07-population/SOLUTIONS.md#q7) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, JOIN, LEFT JOIN | — |
| [7.8 יעדים רבעוניים ומכירות](family-07-population/QUESTIONS.md#q8) | בחירה | [SQL](family-07-population/SOLUTIONS.md#q8) WITH, EXTRACT, GROUP BY, COALESCE, LEFT JOIN | — |
| [7.9 המרה בכל ערוץ וחודש](family-07-population/QUESTIONS.md#q9) | 113 | [SQL](family-07-population/SOLUTIONS.md#q9) WITH, DISTINCT, GENERATE_DATE_ARRAY, DATE_TRUNC, JOIN, GROUP BY, COALESCE, SAFE_DIVIDE, CROSS JOIN, LEFT JOIN | — |
| [7.10 קניות ותקלות בחודש](family-07-population/QUESTIONS.md#q10) | 114 | [SQL](family-07-population/SOLUTIONS.md#q10) WITH, GENERATE_DATE_ARRAY, JOIN, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN | — |

### משפחה 8 · 10 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [8.1 מחיר הקנייה הקודמת](family-08-event-sequences/QUESTIONS.md#q1) | 115 | [SQL](family-08-event-sequences/SOLUTIONS.md#q1) LAG, OVER | — |
| [8.2 ימים עד הרכישה הבאה](family-08-event-sequences/QUESTIONS.md#q2) | 116 | [SQL](family-08-event-sequences/SOLUTIONS.md#q2) DATE_DIFF, LEAD, OVER | — |
| [8.3 קנייה קודמת מעבר לגבול השנה](family-08-event-sequences/QUESTIONS.md#q3) | 117 | [SQL](family-08-event-sequences/SOLUTIONS.md#q3) WITH, LAG, OVER | QUALIFY |
| [8.4 ירידה בשווי ההזמנה](family-08-event-sequences/QUESTIONS.md#q4) | בחירה | [SQL](family-08-event-sequences/SOLUTIONS.md#q4) QUALIFY, LAG, OVER | — |
| [8.5 הקנייה הפותחת והמסיימת](family-08-event-sequences/QUESTIONS.md#q5) | 118 | [SQL](family-08-event-sequences/SOLUTIONS.md#q5) FIRST_VALUE, OVER, LAST_VALUE, ROWS | — |
| [8.6 שלוש קניות בעלייה](family-08-event-sequences/QUESTIONS.md#q6) | בחירה | [SQL](family-08-event-sequences/SOLUTIONS.md#q6) WITH, LAG, OVER | — |
| [8.7 חזרה אחרי הפסקה](family-08-event-sequences/QUESTIONS.md#q7) | 119 | [SQL](family-08-event-sequences/SOLUTIONS.md#q7) WITH, LAG, OVER, IS NULL, DATE_DIFF | — |
| [8.8 מספר תקופת הקנייה](family-08-event-sequences/QUESTIONS.md#q8) | 120 | [SQL](family-08-event-sequences/SOLUTIONS.md#q8) WITH, LAG, OVER, IS NULL, DATE_DIFF, ROWS | — |
| [8.9 סיכום תקופות קנייה](family-08-event-sequences/QUESTIONS.md#q9) | 121 | [SQL](family-08-event-sequences/SOLUTIONS.md#q9) WITH, LAG, OVER, IS NULL, DATE_DIFF, ROWS, GROUP BY | — |
| [8.10 התאוששות מיידית מכישלון תשלום](family-08-event-sequences/QUESTIONS.md#q10) | 122 | [SQL](family-08-event-sequences/SOLUTIONS.md#q10) WITH, LEAD, OVER | — |

### משפחה 9 · 10 שאלות

| שאלה | שלב | פתרון ראשי | מבנים נוספים |
|---|---|---|---|
| [9.1 הכנסה מול החודש הקודם](family-09-time-series/QUESTIONS.md#q1) | 123 | [SQL](family-09-time-series/SOLUTIONS.md#q1) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN, LAG, OVER | — |
| [9.2 שיעור שינוי חודשי](family-09-time-series/QUESTIONS.md#q2) | בחירה | [SQL](family-09-time-series/SOLUTIONS.md#q2) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN, LAG, OVER, SAFE_DIVIDE | — |
| [9.3 הכנסה מצטברת לערוץ](family-09-time-series/QUESTIONS.md#q3) | 124 | [SQL](family-09-time-series/SOLUTIONS.md#q3) WITH, DISTINCT, GENERATE_DATE_ARRAY, DATE_TRUNC, JOIN, GROUP BY, COALESCE, CROSS JOIN, LEFT JOIN, OVER, ROWS | — |
| [9.4 ממוצע של שלושה חודשים](family-09-time-series/QUESTIONS.md#q4) | 125 | [SQL](family-09-time-series/SOLUTIONS.md#q4) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN, OVER, ROWS | — |
| [9.5 שבעת ימי המכירה האחרונים](family-09-time-series/QUESTIONS.md#q5) | 126 | [SQL](family-09-time-series/SOLUTIONS.md#q5) WITH, GROUP BY, OVER, ROWS | — |
| [9.6 שבעת הימים הקלנדריים האחרונים](family-09-time-series/QUESTIONS.md#q6) | 127 | [SQL](family-09-time-series/SOLUTIONS.md#q6) WITH, GROUP BY, OVER, RANGE | JOIN, DATE_SUB |
| [9.7 שינוי מול החודש המקביל](family-09-time-series/QUESTIONS.md#q7) | 128 | [SQL](family-09-time-series/SOLUTIONS.md#q7) WITH, GENERATE_DATE_ARRAY, DATE_TRUNC, GROUP BY, COALESCE, LEFT JOIN, LAG, OVER | — |
| [9.8 שני מדדי אמצע חודשיים](family-09-time-series/QUESTIONS.md#q8) | בחירה | [SQL](family-09-time-series/SOLUTIONS.md#q8) WITH, GENERATE_DATE_ARRAY, DISTINCT, DATE_TRUNC, PERCENTILE_CONT, OVER, PERCENTILE_DISC, LEFT JOIN | — |
| [9.9 ערוצים מובילים בממוצע נע](family-09-time-series/QUESTIONS.md#q9) | 129 | [SQL](family-09-time-series/SOLUTIONS.md#q9) WITH, DISTINCT, GENERATE_DATE_ARRAY, DATE_TRUNC, JOIN, GROUP BY, COALESCE, CROSS JOIN, LEFT JOIN, OVER, ROWS, QUALIFY, RANK | — |
| [9.10 ערוצים עם הגידול הגדול ביותר בהכנסה לביקור](family-09-time-series/QUESTIONS.md#q10) | 130 | [SQL](family-09-time-series/SOLUTIONS.md#q10) WITH, DISTINCT, GENERATE_DATE_ARRAY, DATE_TRUNC, JOIN, GROUP BY, COALESCE, CROSS JOIN, LEFT JOIN, SAFE_DIVIDE, LAG, OVER, QUALIFY, RANK | — |
