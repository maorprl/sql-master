# SQL לראיונות Senior Data Analyst

תרגול עצמאי בסביבת GoogleSQL על נתוני `interview_shop_clean`. מתחילים בשאלה עסקית, מזהים מה מייצגת שורת תוצאה, בוחרים דרך חישוב ובודקים את התוצאה מול מקרה קצה.

**[מסלול הלימוד](LEARNING-PATH.md)** · [סכמה וכללי עבודה](SCHEMA.md) · [ביקורת רוחבית](CROSS-FAMILY-REVIEW.md) · [שיטת הביקורת](PEDAGOGICAL-REVIEW-METHODOLOGY.md)

[מתודולוגיית פתרון](SQL-PROBLEM-SOLVING.md) · [מפת מעבר מהמספור הקודם](MIGRATION.md)

179 שאלות בתשע משפחות. במסלול 127 שאלות ייחודיות (109 ליבה ו־18 שילוב) ועוד שלושה מימושים חוזרים. 52 שאלות חיזוק לבחירה. [שלב 2](stage-2/README.md) מוסיף שבע שאלות חדשות, ובסך הכול 134 שאלות ייחודיות במסלול המורחב ו־186 במאגר כולו.

## משפחות

| משפחה | שאלות | פתרונות | בקרה |
|---|---|---|---|
| 1 · אגרגציות | [47 שאלות](family-01-aggregations/QUESTIONS.md) | [47 ראשיים ו־20 מימושים נוספים](family-01-aggregations/SOLUTIONS.md) | [ביקורת](family-01-aggregations/PEDAGOGICAL-REVIEW.md) |
| 2 · השוואה והצמדה של מדדים מחושבים | [18 שאלות](family-02-reference-metrics/QUESTIONS.md) | [18 ראשיים ו־9 מימושים נוספים](family-02-reference-metrics/SOLUTIONS.md) | [ביקורת](family-02-reference-metrics/PEDAGOGICAL-REVIEW.md) |
| 3 · קיום והיעדר פעילות | [21 שאלות](family-03-existence/QUESTIONS.md) | [21 ראשיים ו־9 מימושים נוספים](family-03-existence/SOLUTIONS.md) | [ביקורת](family-03-existence/PEDAGOGICAL-REVIEW.md) |
| 4 · חישוב מדדים תוך שמירה על הרשומות | [14 שאלות](family-04-window-metrics/QUESTIONS.md) | [14 ראשיים ו־2 מימושים נוספים](family-04-window-metrics/SOLUTIONS.md) | [ביקורת](family-04-window-metrics/PEDAGOGICAL-REVIEW.md) |
| 5 · שיעורים ויחסים | [23 שאלות](family-05-ratios/QUESTIONS.md) | [23 ראשיים ו־4 מימושים נוספים](family-05-ratios/SOLUTIONS.md) | [ביקורת](family-05-ratios/PEDAGOGICAL-REVIEW.md) |
| 6 · דירוג ובחירת רשומות | [26 שאלות](family-06-ranking/QUESTIONS.md) | [26 ראשיים ו־6 מימושים נוספים](family-06-ranking/SOLUTIONS.md) | [ביקורת](family-06-ranking/PEDAGOGICAL-REVIEW.md) |
| 7 · השלמת אוכלוסייה | [10 שאלות](family-07-population/QUESTIONS.md) | [10 ראשיים ו־2 מימושים נוספים](family-07-population/SOLUTIONS.md) | [ביקורת](family-07-population/PEDAGOGICAL-REVIEW.md) |
| 8 · רצף אירועים | [10 שאלות](family-08-event-sequences/QUESTIONS.md) | [10 ראשיים ו־2 מימושים נוספים](family-08-event-sequences/SOLUTIONS.md) | [ביקורת](family-08-event-sequences/PEDAGOGICAL-REVIEW.md) |
| 9 · סדרות זמן | [10 שאלות](family-09-time-series/QUESTIONS.md) | [10 ראשיים ו־1 מימושים נוספים](family-09-time-series/SOLUTIONS.md) | [ביקורת](family-09-time-series/PEDAGOGICAL-REVIEW.md) |

## מפתח תתי־הפרקים

מספר תת־פרק ומזהה שאלה הם סימונים נפרדים. סדר הלימוד מופיע במסלול.

### משפחה 1 — אגרגציות

- **1.1** · [אגרגציות בסיסיות](family-01-aggregations/SOLUTIONS.md#section-1-1) · [שאלות 1, 2, 3, 4](family-01-aggregations/QUESTIONS.md#section-1-1)
- **1.2** · [אגרגציות מקובצות](family-01-aggregations/SOLUTIONS.md#section-1-2) · [שאלות 5, 6, 7, 8, 9](family-01-aggregations/QUESTIONS.md#section-1-2)
- **1.3** · [סינון רשומות וקבוצות](family-01-aggregations/SOLUTIONS.md#section-1-3) · [שאלות 10, 11, 12](family-01-aggregations/QUESTIONS.md#section-1-3)
- **1.4** · [אגרגציות מותנות](family-01-aggregations/SOLUTIONS.md#section-1-4) · [שאלות 13, 14, 15, 16, 17, 18, 19, 20](family-01-aggregations/QUESTIONS.md#section-1-4)
- **1.5** · [אגרגציות וחיבור טבלאות](family-01-aggregations/SOLUTIONS.md#section-1-5) · [שאלות 21, 22, 23, 24, 25, 26, 27](family-01-aggregations/QUESTIONS.md#section-1-5)
- **1.6** · [אגרגציה על אגרגציה עם תוצאה כללית](family-01-aggregations/SOLUTIONS.md#section-1-6) · [שאלות 28, 29, 30, 31, 32](family-01-aggregations/QUESTIONS.md#section-1-6)
- **1.7** · [אגרגציה על אגרגציה עם קיבוץ נוסף](family-01-aggregations/SOLUTIONS.md#section-1-7) · [שאלות 33, 34, 35, 36, 37, 38](family-01-aggregations/QUESTIONS.md#section-1-7)
- **1.8** · [אגרגציה מקדימה לפני חיבור](family-01-aggregations/SOLUTIONS.md#section-1-8) · [שאלות 39, 40, 41](family-01-aggregations/QUESTIONS.md#section-1-8)
- **1.9** · [שילוב חישובים בלתי תלויים](family-01-aggregations/SOLUTIONS.md#section-1-9) · [שאלות 42, 43, 44](family-01-aggregations/QUESTIONS.md#section-1-9)
- **1.10** · [תרגול מסכם והפניות למשפחה 5](family-01-aggregations/SOLUTIONS.md#section-1-10) · [שאלות 45, 46, 47](family-01-aggregations/QUESTIONS.md#section-1-10)

### משפחה 2 — השוואה והצמדה של מדדים מחושבים

- **2.1** · [סינון לפי מדד כללי](family-02-reference-metrics/SOLUTIONS.md#section-2-1) · [שאלות 1, 3, 22](family-02-reference-metrics/QUESTIONS.md#section-2-1)
- **2.2** · [הפרדת אוכלוסיית החישוב מאוכלוסיית התוצאה](family-02-reference-metrics/SOLUTIONS.md#section-2-2) · [שאלות 4, 5, 23](family-02-reference-metrics/QUESTIONS.md#section-2-2)
- **2.3** · [הצמדת מדד כללי לרשומות](family-02-reference-metrics/SOLUTIONS.md#section-2-3) · [שאלות 2](family-02-reference-metrics/QUESTIONS.md#section-2-3)
- **2.4** · [השוואה למדד המבוסס על אגרגציה קודמת](family-02-reference-metrics/SOLUTIONS.md#section-2-4) · [שאלות 6, 8, 7](family-02-reference-metrics/QUESTIONS.md#section-2-4)
- **2.5** · [השוואה למדד קבוצתי](family-02-reference-metrics/SOLUTIONS.md#section-2-5) · [שאלות 9, 10, 11](family-02-reference-metrics/QUESTIONS.md#section-2-5)
- **2.6** · [השוואה התלויה ברשומה הנוכחית](family-02-reference-metrics/SOLUTIONS.md#section-2-6) · [שאלות 12, 29](family-02-reference-metrics/QUESTIONS.md#section-2-6)
- **2.7** · [תרגול עצמאי משולב](family-02-reference-metrics/SOLUTIONS.md#section-2-7) · [שאלות 24, 26, 13](family-02-reference-metrics/QUESTIONS.md#section-2-7)

### משפחה 3 — קיום והיעדר פעילות

- **3.1** · [קיום והיעדר פעילות בסיסיים](family-03-existence/SOLUTIONS.md#section-3-1) · [שאלות 1, 2](family-03-existence/QUESTIONS.md#section-3-1)
- **3.2** · [קיום והיעדר פעילות העומדת בתנאי](family-03-existence/SOLUTIONS.md#section-3-2) · [שאלות 3, 4, 5](family-03-existence/QUESTIONS.md#section-3-2)
- **3.3** · [מפתחות חסרים וקשרים עקיפים](family-03-existence/SOLUTIONS.md#section-3-3) · [שאלות 6, 7, 8](family-03-existence/QUESTIONS.md#section-3-3)
- **3.4** · [שילוב מספר דרישות קיום](family-03-existence/SOLUTIONS.md#section-3-4) · [שאלות 9, 10, 11, 12](family-03-existence/QUESTIONS.md#section-3-4)
- **3.5** · [קיום והיעדר לפי תנאי מצטבר](family-03-existence/SOLUTIONS.md#section-3-5) · [שאלות 13, 14](family-03-existence/QUESTIONS.md#section-3-5)
- **3.6** · [פעולות בין אוכלוסיות](family-03-existence/SOLUTIONS.md#section-3-6) · [שאלות 15, 16, 17](family-03-existence/QUESTIONS.md#section-3-6)
- **3.7** · [תרגול עצמאי משולב](family-03-existence/SOLUTIONS.md#section-3-7) · [שאלות 18, 19, 20, 21](family-03-existence/QUESTIONS.md#section-3-7)

### משפחה 4 — חישוב מדדים תוך שמירה על הרשומות

- **4.1** · [הצמדת מדדים לרשומות](family-04-window-metrics/SOLUTIONS.md#section-4-1) · [שאלות 1, 2, 3, 4, 14](family-04-window-metrics/QUESTIONS.md#section-4-1)
- **4.2** · [סינון לפי מדדי חלון](family-04-window-metrics/SOLUTIONS.md#section-4-2) · [שאלות 5, 6, 10](family-04-window-metrics/QUESTIONS.md#section-4-2)
- **4.3** · [חלון לאחר אגרגציה מקדימה](family-04-window-metrics/SOLUTIONS.md#section-4-3) · [שאלות 7, 8, 15, 11](family-04-window-metrics/QUESTIONS.md#section-4-3)
- **4.4** · [חישובים מתקדמים](family-04-window-metrics/SOLUTIONS.md#section-4-4) · [שאלות 12, 13](family-04-window-metrics/QUESTIONS.md#section-4-4)

### משפחה 5 — שיעורים ויחסים

- **5.1** · [הגדרת המונה והמכנה](family-05-ratios/SOLUTIONS.md#section-5-1) · [שאלות 1, 2, 3, 21](family-05-ratios/QUESTIONS.md#section-5-1)
- **5.2** · [שיעורים לפי קבוצות ויחידות ספירה](family-05-ratios/SOLUTIONS.md#section-5-2) · [שאלות 13, 14, 15](family-05-ratios/QUESTIONS.md#section-5-2)
- **5.3** · [זכאות המבוססת על מדד מחושב](family-05-ratios/SOLUTIONS.md#section-5-3) · [שאלות 4, 5](family-05-ratios/QUESTIONS.md#section-5-3)
- **5.4** · [שימור אוכלוסיית המכנה](family-05-ratios/SOLUTIONS.md#section-5-4) · [שאלות 6, 7, 8, 16, 17](family-05-ratios/QUESTIONS.md#section-5-4)
- **5.5** · [יחסים בין מקורות ורמות פירוט](family-05-ratios/SOLUTIONS.md#section-5-5) · [שאלות 9, 10](family-05-ratios/QUESTIONS.md#section-5-5)
- **5.6** · [יחס כולל, ממוצע יחסים וממוצע משוקלל](family-05-ratios/SOLUTIONS.md#section-5-6) · [שאלות 11, 12](family-05-ratios/QUESTIONS.md#section-5-6)
- **5.7** · [תרגול עצמאי משולב](family-05-ratios/SOLUTIONS.md#section-5-7) · [שאלות 18, 19, 20, 22, 23](family-05-ratios/QUESTIONS.md#section-5-7)

### משפחה 6 — דירוג ובחירת רשומות

- **6.1** · [בחירת רשומות מכלל האוכלוסייה](family-06-ranking/SOLUTIONS.md#section-6-1) · [שאלות 1, 2](family-06-ranking/QUESTIONS.md#section-6-1)
- **6.2** · [דירוג וטיפול בשוויון](family-06-ranking/SOLUTIONS.md#section-6-2) · [שאלות 3, 4, 5](family-06-ranking/QUESTIONS.md#section-6-2)
- **6.3** · [דירוג ובחירה בתוך קבוצה](family-06-ranking/SOLUTIONS.md#section-6-3) · [שאלות 6, 7, 8](family-06-ranking/QUESTIONS.md#section-6-3)
- **6.4** · [בחירת רשומות לפי מיקום וסדר הסינון](family-06-ranking/SOLUTIONS.md#section-6-4) · [שאלות 9, 10, 11, 12, 13](family-06-ranking/QUESTIONS.md#section-6-4)
- **6.5** · [דירוג לפי מדד מחושב](family-06-ranking/SOLUTIONS.md#section-6-5) · [שאלות 14, 15, 16](family-06-ranking/QUESTIONS.md#section-6-5)
- **6.6** · [דירוג יחסי וחלוקה לקבוצות](family-06-ranking/SOLUTIONS.md#section-6-6) · [שאלות 17, 18, 19, 20](family-06-ranking/QUESTIONS.md#section-6-6)
- **6.7** · [בחירה לפי סדר עדיפויות עסקי](family-06-ranking/SOLUTIONS.md#section-6-7) · [שאלות 21, 22](family-06-ranking/QUESTIONS.md#section-6-7)
- **6.8** · [תרגול עצמאי משולב](family-06-ranking/SOLUTIONS.md#section-6-8) · [שאלות 23, 24, 25, 26](family-06-ranking/QUESTIONS.md#section-6-8)

### משפחה 7 — השלמת אוכלוסייה

- **7.1** · [שימור ישויות ללא פעילות](family-07-population/SOLUTIONS.md#section-7-1) · [שאלות 1, 2](family-07-population/QUESTIONS.md#section-7-1)
- **7.2** · [שימור קבוצות ומפתחות](family-07-population/SOLUTIONS.md#section-7-2) · [שאלות 3, 4](family-07-population/QUESTIONS.md#section-7-2)
- **7.3** · [לוח מלא ומכפלת ממדים](family-07-population/SOLUTIONS.md#section-7-3) · [שאלות 5, 6](family-07-population/QUESTIONS.md#section-7-3)
- **7.4** · [אוכלוסייה מוגבלת וכללים מובנים](family-07-population/SOLUTIONS.md#section-7-4) · [שאלות 7, 8](family-07-population/QUESTIONS.md#section-7-4)
- **7.5** · [שילוב מקורות על לוח מלא](family-07-population/SOLUTIONS.md#section-7-5) · [שאלות 9, 10](family-07-population/QUESTIONS.md#section-7-5)

### משפחה 8 — רצף אירועים

- **8.1** · [אירוע קודם ואירוע הבא](family-08-event-sequences/SOLUTIONS.md#section-8-1) · [שאלות 1, 2](family-08-event-sequences/QUESTIONS.md#section-8-1)
- **8.2** · [סינון לפני ואחרי מציאת השכן](family-08-event-sequences/SOLUTIONS.md#section-8-2) · [שאלות 3, 4](family-08-event-sequences/QUESTIONS.md#section-8-2)
- **8.3** · [ערכי קצה והיסטים](family-08-event-sequences/SOLUTIONS.md#section-8-3) · [שאלות 5, 6](family-08-event-sequences/QUESTIONS.md#section-8-3)
- **8.4** · [חלון על תוצאה של חלון קודם](family-08-event-sequences/SOLUTIONS.md#section-8-4) · [שאלות 7, 8](family-08-event-sequences/QUESTIONS.md#section-8-4)
- **8.5** · [תרגול עצמאי ברצפים](family-08-event-sequences/SOLUTIONS.md#section-8-5) · [שאלות 9, 10](family-08-event-sequences/QUESTIONS.md#section-8-5)

### משפחה 9 — סדרות זמן

- **9.1** · [השוואה לתקופה קודמת](family-09-time-series/SOLUTIONS.md#section-9-1) · [שאלות 1, 2](family-09-time-series/QUESTIONS.md#section-9-1)
- **9.2** · [צבירה וממוצע נע](family-09-time-series/SOLUTIONS.md#section-9-2) · [שאלות 3, 4](family-09-time-series/QUESTIONS.md#section-9-2)
- **9.3** · [מספר שורות לעומת מרחק בזמן](family-09-time-series/SOLUTIONS.md#section-9-3) · [שאלות 5, 6](family-09-time-series/QUESTIONS.md#section-9-3)
- **9.4** · [השוואה שנתית ואחוזונים](family-09-time-series/SOLUTIONS.md#section-9-4) · [שאלות 7, 8](family-09-time-series/QUESTIONS.md#section-9-4)
- **9.5** · [תכנון חישובים תלויים ודירוג](family-09-time-series/SOLUTIONS.md#section-9-5) · [שאלות 9, 10](family-09-time-series/QUESTIONS.md#section-9-5)

## איך מתרגלים

1. פתחו שאלה אחת מתוך המסלול. נסחו את יחידת הפלט, האוכלוסייה והחישובים הדרושים לפני כתיבת הקוד.
2. כתבו פתרון עצמאי. רק אחריו פתחו את אותו מזהה במסמך הפתרונות ובדקו את ההנחות ואת החלופות.
3. אם ההחלטה עדיין קשה, בחרו תרגיל חיזוק לפי המיפוי הרוחבי. לתרגול מעורב השתמשו בקישורים הממוספרים במסלול.

הבדיקות ההיסטוריות מתועדות בביקורת הרוחבית. התוספות החדשות לא הורצו ב־BigQuery.
