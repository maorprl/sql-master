# SQL לראיונות Senior Data Analyst

תרגול עצמאי בסביבת GoogleSQL על נתוני `interview_shop_clean`. מתחילים בשאלה עסקית, מזהים מה מייצגת שורת תוצאה, בוחרים דרך חישוב ובודקים את התוצאה מול מקרה קצה.

**[מסלול הלימוד](LEARNING-PATH.md)** · [סכמה וכללי עבודה](SCHEMA.md) · [ביקורת רוחבית](CROSS-FAMILY-REVIEW.md) · [שיטת הביקורת](PEDAGOGICAL-REVIEW-METHODOLOGY.md)

במאגר 143 שאלות ו־190 פתרונות, מהם 47 חלופות. המסלול המומלץ כולל 68 שאלות ליבה ו־12 שאלות שילוב. 63 שאלות חיזוק זמינות לפי הצורך. למי שסיים עד 1.24, ממשיכים ב[קונים חוזרים](family-01-aggregations/QUESTIONS.md#q25).

## משפחות

| משפחה | שאלות | פתרונות ראשיים וחלופות | ביקורת |
|---|---:|---|---|
| 1 · אגרגציות | [46 שאלות](family-01-aggregations/QUESTIONS.md) | [46 ראשיים ו־20 חלופות](family-01-aggregations/SOLUTIONS.md) | [ביקורת](family-01-aggregations/PEDAGOGICAL-REVIEW.md) |
| 2 · השוואה והצמדת מדדים ברמות פירוט שונות | [28 שאלות](family-02-reference-metrics/QUESTIONS.md) | [28 ראשיים ו־8 חלופות](family-02-reference-metrics/SOLUTIONS.md) | [ביקורת](family-02-reference-metrics/PEDAGOGICAL-REVIEW.md) |
| 3 · קיום והיעדר פעילות | [21 שאלות](family-03-existence/QUESTIONS.md) | [21 ראשיים ו־9 חלופות](family-03-existence/SOLUTIONS.md) | [ביקורת](family-03-existence/PEDAGOGICAL-REVIEW.md) |
| 4 · שיעורים ויחסים | [22 שאלות](family-04-ratios/QUESTIONS.md) | [22 ראשיים ו־4 חלופות](family-04-ratios/SOLUTIONS.md) | [ביקורת](family-04-ratios/PEDAGOGICAL-REVIEW.md) |
| 5 · דירוג ובחירת רשומות | [26 שאלות](family-05-ranking/QUESTIONS.md) | [26 ראשיים ו־6 חלופות](family-05-ranking/SOLUTIONS.md) | [ביקורת](family-05-ranking/PEDAGOGICAL-REVIEW.md) |

## איך מתרגלים

1. פתחו שאלה אחת מתוך המסלול. נסחו את יחידת הפלט, האוכלוסייה והחישובים הדרושים לפני כתיבת הקוד.
2. כתבו פתרון עצמאי. רק אחריו פתחו את אותו מזהה במסמך הפתרונות ובדקו את ההנחות ואת החלופות.
3. אם ההחלטה עדיין קשה, בחרו תרגיל חיזוק לפי המיפוי הרוחבי. לתרגול מעורב השתמשו בקישורים הממוספרים במסלול.

המזהה מורכב ממספר משפחה וממספר מקומי. לדוגמה, 1.25 היא תמיד ״קונים חוזרים״. מספרים מקומיים בלי קידומת מתייחסים למשפחה הנוכחית. היסטוריית Git שומרת גרסאות קודמות.

התרגילים נועדו ללמידה. בדיקות SQL נעשו על נתונים סינתטיים לאחר המרה ל־DuckDB. לא בוצעה הרצה ישירה ב־BigQuery.
