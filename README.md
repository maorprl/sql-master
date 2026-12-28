# SQL לראיונות Senior Data Analyst

תרגול עצמאי בסביבת GoogleSQL על נתוני `interview_shop_clean`. מתחילים בשאלה עסקית, מזהים מה מייצגת שורת תוצאה, בוחרים דרך חישוב ובודקים את התוצאה מול מקרה קצה.

**[מסלול הלימוד](LEARNING-PATH.md)** · [סכמה וכללי עבודה](SCHEMA.md) · [ביקורת רוחבית](CROSS-FAMILY-REVIEW.md) · [שיטת הביקורת](PEDAGOGICAL-REVIEW-METHODOLOGY.md)

בשמונה המשפחות 174 שאלות ו־226 פתרונות, מהם 52 חלופות. המסלול המומלץ כולל 95 שאלות ליבה ו־18 שאלות שילוב. 60 שאלות חיזוק זמינות לפי הצורך. למי שסיים עד 1.24, ממשיכים ב[הוצאה שנתית ממוצעת לקונה](family-01-aggregations/QUESTIONS.md#q27).

## [שלב 2 — תרגול משולב](stage-2/README.md)

18 שאלות השילוב מתוך ה־113 ועוד שבע השלמות חדשות בשלוש רמות. בסך הכול 120 שאלות ייחודיות במסלול עם ההשלמות, ו־181 כולל החיזוק.

## משפחות

| משפחה | שאלות | פתרונות ראשיים וחלופות | ביקורת |
|---|---:|---|---|
| 1 · אגרגציות | [47 שאלות](family-01-aggregations/QUESTIONS.md) | [47 ראשיים ו־20 חלופות](family-01-aggregations/SOLUTIONS.md) | [ביקורת](family-01-aggregations/PEDAGOGICAL-REVIEW.md) |
| 2 · השוואה והצמדת מדדים ברמות פירוט שונות | [28 שאלות](family-02-reference-metrics/QUESTIONS.md) | [28 ראשיים ו־8 חלופות](family-02-reference-metrics/SOLUTIONS.md) | [ביקורת](family-02-reference-metrics/PEDAGOGICAL-REVIEW.md) |
| 3 · קיום והיעדר פעילות | [21 שאלות](family-03-existence/QUESTIONS.md) | [21 ראשיים ו־9 חלופות](family-03-existence/SOLUTIONS.md) | [ביקורת](family-03-existence/PEDAGOGICAL-REVIEW.md) |
| 4 · שיעורים ויחסים | [22 שאלות](family-04-ratios/QUESTIONS.md) | [22 ראשיים ו־4 חלופות](family-04-ratios/SOLUTIONS.md) | [ביקורת](family-04-ratios/PEDAGOGICAL-REVIEW.md) |
| 5 · דירוג ובחירת רשומות | [26 שאלות](family-05-ranking/QUESTIONS.md) | [26 ראשיים ו־6 חלופות](family-05-ranking/SOLUTIONS.md) | [ביקורת](family-05-ranking/PEDAGOGICAL-REVIEW.md) |
| 6 · השלמת אוכלוסייה | [10 שאלות](family-06-population/QUESTIONS.md) | [10 ראשיים ו־2 חלופות](family-06-population/SOLUTIONS.md) | [ביקורת](family-06-population/PEDAGOGICAL-REVIEW.md) |
| 7 · רצף אירועים | [10 שאלות](family-07-event-sequences/QUESTIONS.md) | [10 ראשיים ו־2 חלופות](family-07-event-sequences/SOLUTIONS.md) | [ביקורת](family-07-event-sequences/PEDAGOGICAL-REVIEW.md) |
| 8 · סדרות זמן | [10 שאלות](family-08-time-series/QUESTIONS.md) | [10 ראשיים ו־1 חלופות](family-08-time-series/SOLUTIONS.md) | [ביקורת](family-08-time-series/PEDAGOGICAL-REVIEW.md) |

## מפתח 55 תתי־הפרקים

מספר תת־פרק ומזהה שאלה הם שני סימונים נפרדים. לדוגמה, תת־פרק 1.6 מתחיל בשאלה 1.25. לתרגול בלי רמזים פתחו את השאלות. לעיון לפי מיומנות פתחו את הפתרונות.

### משפחה 1 — אגרגציות

- **1.1** · [אגרגציות בסיסיות](family-01-aggregations/SOLUTIONS.md#section-1-1) · [שאלות 1, 2, 3, 39](family-01-aggregations/QUESTIONS.md#section-1-1)
- **1.2** · [אגרגציות מקובצות](family-01-aggregations/SOLUTIONS.md#section-1-2) · [שאלות 4, 5, 26, 6, 7](family-01-aggregations/QUESTIONS.md#section-1-2)
- **1.3** · [סינון רשומות וקבוצות](family-01-aggregations/SOLUTIONS.md#section-1-3) · [שאלות 8, 9, 41](family-01-aggregations/QUESTIONS.md#section-1-3)
- **1.4** · [אגרגציות מותנות](family-01-aggregations/SOLUTIONS.md#section-1-4) · [שאלות 10, 11, 12, 13, 14, 15, 16, 17](family-01-aggregations/QUESTIONS.md#section-1-4)
- **1.5** · [אגרגציות וחיבור טבלאות](family-01-aggregations/SOLUTIONS.md#section-1-5) · [שאלות 18, 19, 20, 21, 22, 23, 24](family-01-aggregations/QUESTIONS.md#section-1-5)
- **1.6** · [אגרגציה על אגרגציה עם תוצאה כללית](family-01-aggregations/SOLUTIONS.md#section-1-6) · [שאלות 27, 25, 40, 30, 44](family-01-aggregations/QUESTIONS.md#section-1-6)
- **1.7** · [אגרגציה על אגרגציה עם קיבוץ נוסף](family-01-aggregations/SOLUTIONS.md#section-1-7) · [שאלות 47, 28, 43, 29, 31, 32](family-01-aggregations/QUESTIONS.md#section-1-7)
- **1.8** · [אגרגציה מקדימה לפני חיבור](family-01-aggregations/SOLUTIONS.md#section-1-8) · [שאלות 33, 38, 34](family-01-aggregations/QUESTIONS.md#section-1-8)
- **1.9** · [שילוב חישובים בלתי תלויים](family-01-aggregations/SOLUTIONS.md#section-1-9) · [שאלות 35, 36, 37](family-01-aggregations/QUESTIONS.md#section-1-9)
- **1.10** · [תרגול מסכם והפניות למשפחה 4](family-01-aggregations/SOLUTIONS.md#section-1-10) · [שאלות 46, 42, 45](family-01-aggregations/QUESTIONS.md#section-1-10)

### משפחה 2 — השוואה והצמדה של מדדים ברמות פירוט שונות

- **2.1** · [השוואה למדד כללי](family-02-reference-metrics/SOLUTIONS.md#section-2-1) · [שאלות 1–3](family-02-reference-metrics/QUESTIONS.md#section-2-1)
- **2.2** · [הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה](family-02-reference-metrics/SOLUTIONS.md#section-2-2) · [שאלות 4–5](family-02-reference-metrics/QUESTIONS.md#section-2-2)
- **2.3** · [השוואה למדד המבוסס על אגרגציה קודמת](family-02-reference-metrics/SOLUTIONS.md#section-2-3) · [שאלות 6–8](family-02-reference-metrics/QUESTIONS.md#section-2-3)
- **2.4** · [השוואה למדד קבוצתי](family-02-reference-metrics/SOLUTIONS.md#section-2-4) · [שאלות 9–11](family-02-reference-metrics/QUESTIONS.md#section-2-4)
- **2.5** · [מדד ייחוס התלוי ברשומה הנוכחית](family-02-reference-metrics/SOLUTIONS.md#section-2-5) · [שאלות 12–13](family-02-reference-metrics/QUESTIONS.md#section-2-5)
- **2.6** · [פונקציות חלון בסיסיות](family-02-reference-metrics/SOLUTIONS.md#section-2-6) · [שאלות 14–18](family-02-reference-metrics/QUESTIONS.md#section-2-6)
- **2.7** · [שילוב מספר מדדי ייחוס וחישוב תרומה לשלם](family-02-reference-metrics/SOLUTIONS.md#section-2-7) · [שאלות 19–21](family-02-reference-metrics/QUESTIONS.md#section-2-7)
- **2.8** · [תרגול עצמאי משולב](family-02-reference-metrics/SOLUTIONS.md#section-2-8) · [שאלות 22–28](family-02-reference-metrics/QUESTIONS.md#section-2-8)

### משפחה 3 — קיום והיעדר פעילות

- **3.1** · [קיום והיעדר פעילות בסיסיים](family-03-existence/SOLUTIONS.md#section-3-1) · [שאלות 1–2](family-03-existence/QUESTIONS.md#section-3-1)
- **3.2** · [קיום והיעדר פעילות העומדת בתנאי](family-03-existence/SOLUTIONS.md#section-3-2) · [שאלות 3–5](family-03-existence/QUESTIONS.md#section-3-2)
- **3.3** · [מפתחות חסרים וקשרים עקיפים](family-03-existence/SOLUTIONS.md#section-3-3) · [שאלות 6–8](family-03-existence/QUESTIONS.md#section-3-3)
- **3.4** · [שילוב מספר דרישות קיום](family-03-existence/SOLUTIONS.md#section-3-4) · [שאלות 9–12](family-03-existence/QUESTIONS.md#section-3-4)
- **3.5** · [קיום והיעדר לפי תנאי מצטבר](family-03-existence/SOLUTIONS.md#section-3-5) · [שאלות 13–14](family-03-existence/QUESTIONS.md#section-3-5)
- **3.6** · [פעולות בין אוכלוסיות](family-03-existence/SOLUTIONS.md#section-3-6) · [שאלות 15–17](family-03-existence/QUESTIONS.md#section-3-6)
- **3.7** · [תרגול עצמאי משולב](family-03-existence/SOLUTIONS.md#section-3-7) · [שאלות 18–21](family-03-existence/QUESTIONS.md#section-3-7)

### משפחה 4 — שיעורים ויחסים

- **4.1** · [הגדרת אוכלוסיות המונה והמכנה](family-04-ratios/SOLUTIONS.md#section-4-1) · [שאלות 1–3](family-04-ratios/QUESTIONS.md#section-4-1)
- **4.2** · [זכאות המבוססת על מדד מחושב](family-04-ratios/SOLUTIONS.md#section-4-2) · [שאלות 4–5](family-04-ratios/QUESTIONS.md#section-4-2)
- **4.3** · [שימור אוכלוסיית הבסיס](family-04-ratios/SOLUTIONS.md#section-4-3) · [שאלות 6–8](family-04-ratios/QUESTIONS.md#section-4-3)
- **4.4** · [יחס בין מדדים ברמות פירוט ובמקורות שונים](family-04-ratios/SOLUTIONS.md#section-4-4) · [שאלות 9–10](family-04-ratios/QUESTIONS.md#section-4-4)
- **4.5** · [יחס כולל, ממוצע יחסים וממוצע משוקלל](family-04-ratios/SOLUTIONS.md#section-4-5) · [שאלות 11–12](family-04-ratios/QUESTIONS.md#section-4-5)
- **4.6** · [חישובים יחסיים לפי קבוצות](family-04-ratios/SOLUTIONS.md#section-4-6) · [שאלות 13–17](family-04-ratios/QUESTIONS.md#section-4-6)
- **4.7** · [תרגול עצמאי משולב](family-04-ratios/SOLUTIONS.md#section-4-7) · [שאלות 18–22](family-04-ratios/QUESTIONS.md#section-4-7)

### משפחה 5 — דירוג ובחירת רשומות

- **5.1** · [בחירת רשומות מכלל האוכלוסייה](family-05-ranking/SOLUTIONS.md#section-5-1) · [שאלות 1–2](family-05-ranking/QUESTIONS.md#section-5-1)
- **5.2** · [דירוג וטיפול בשוויון](family-05-ranking/SOLUTIONS.md#section-5-2) · [שאלות 3–5](family-05-ranking/QUESTIONS.md#section-5-2)
- **5.3** · [דירוג ובחירה בתוך קבוצה](family-05-ranking/SOLUTIONS.md#section-5-3) · [שאלות 6–8](family-05-ranking/QUESTIONS.md#section-5-3)
- **5.4** · [בחירת רשומות לפי מיקום וסדר הסינון](family-05-ranking/SOLUTIONS.md#section-5-4) · [שאלות 9–13](family-05-ranking/QUESTIONS.md#section-5-4)
- **5.5** · [דירוג לפי מדד מחושב](family-05-ranking/SOLUTIONS.md#section-5-5) · [שאלות 14–16](family-05-ranking/QUESTIONS.md#section-5-5)
- **5.6** · [דירוג יחסי וחלוקה לקבוצות](family-05-ranking/SOLUTIONS.md#section-5-6) · [שאלות 17–20](family-05-ranking/QUESTIONS.md#section-5-6)
- **5.7** · [בחירה לפי סדר עדיפויות עסקי](family-05-ranking/SOLUTIONS.md#section-5-7) · [שאלות 21–22](family-05-ranking/QUESTIONS.md#section-5-7)
- **5.8** · [תרגול עצמאי משולב](family-05-ranking/SOLUTIONS.md#section-5-8) · [שאלות 23–26](family-05-ranking/QUESTIONS.md#section-5-8)

### משפחה 6 — השלמת אוכלוסייה

- **6.1** · [שימור ישויות ללא פעילות](family-06-population/SOLUTIONS.md#section-6-1) · [שאלות 1–2](family-06-population/QUESTIONS.md#section-6-1)
- **6.2** · [שימור קבוצות ומפתחות](family-06-population/SOLUTIONS.md#section-6-2) · [שאלות 3–4](family-06-population/QUESTIONS.md#section-6-2)
- **6.3** · [לוח מלא ומכפלת ממדים](family-06-population/SOLUTIONS.md#section-6-3) · [שאלות 5–6](family-06-population/QUESTIONS.md#section-6-3)
- **6.4** · [אוכלוסייה מוגבלת וכללים מובנים](family-06-population/SOLUTIONS.md#section-6-4) · [שאלות 7–8](family-06-population/QUESTIONS.md#section-6-4)
- **6.5** · [שילוב מקורות על לוח מלא](family-06-population/SOLUTIONS.md#section-6-5) · [שאלות 9–10](family-06-population/QUESTIONS.md#section-6-5)

### משפחה 7 — רצף אירועים

- **7.1** · [אירוע קודם ואירוע הבא](family-07-event-sequences/SOLUTIONS.md#section-7-1) · [שאלות 1–2](family-07-event-sequences/QUESTIONS.md#section-7-1)
- **7.2** · [סינון לפני ואחרי מציאת השכן](family-07-event-sequences/SOLUTIONS.md#section-7-2) · [שאלות 3–4](family-07-event-sequences/QUESTIONS.md#section-7-2)
- **7.3** · [ערכי קצה והיסטים](family-07-event-sequences/SOLUTIONS.md#section-7-3) · [שאלות 5–6](family-07-event-sequences/QUESTIONS.md#section-7-3)
- **7.4** · [חלון על תוצאה של חלון קודם](family-07-event-sequences/SOLUTIONS.md#section-7-4) · [שאלות 7–8](family-07-event-sequences/QUESTIONS.md#section-7-4)
- **7.5** · [תרגול עצמאי ברצפים](family-07-event-sequences/SOLUTIONS.md#section-7-5) · [שאלות 9–10](family-07-event-sequences/QUESTIONS.md#section-7-5)

### משפחה 8 — סדרות זמן

- **8.1** · [השוואה לתקופה קודמת](family-08-time-series/SOLUTIONS.md#section-8-1) · [שאלות 1–2](family-08-time-series/QUESTIONS.md#section-8-1)
- **8.2** · [צבירה וממוצע נע](family-08-time-series/SOLUTIONS.md#section-8-2) · [שאלות 3–4](family-08-time-series/QUESTIONS.md#section-8-2)
- **8.3** · [מספר שורות לעומת מרחק בזמן](family-08-time-series/SOLUTIONS.md#section-8-3) · [שאלות 5–6](family-08-time-series/QUESTIONS.md#section-8-3)
- **8.4** · [השוואה שנתית ואחוזונים](family-08-time-series/SOLUTIONS.md#section-8-4) · [שאלות 7–8](family-08-time-series/QUESTIONS.md#section-8-4)
- **8.5** · [תכנון חישובים תלויים ודירוג](family-08-time-series/SOLUTIONS.md#section-8-5) · [שאלות 9–10](family-08-time-series/QUESTIONS.md#section-8-5)

## איך מתרגלים

1. פתחו שאלה אחת מתוך המסלול. נסחו את יחידת הפלט, האוכלוסייה והחישובים הדרושים לפני כתיבת הקוד.
2. כתבו פתרון עצמאי. רק אחריו פתחו את אותו מזהה במסמך הפתרונות ובדקו את ההנחות ואת החלופות.
3. אם ההחלטה עדיין קשה, בחרו תרגיל חיזוק לפי המיפוי הרוחבי. לתרגול מעורב השתמשו בקישורים הממוספרים במסלול.

המזהה מורכב ממספר משפחה וממספר מקומי. לדוגמה, 1.25 היא תמיד ״קונים חוזרים״. מספרים מקומיים בלי קידומת מתייחסים למשפחה הנוכחית. היסטוריית Git שומרת גרסאות קודמות.

התרגילים נועדו ללמידה. בדיקות SQL נעשו על נתונים סינתטיים לאחר המרה ל־DuckDB. לא בוצעה הרצה ישירה ב־BigQuery.
