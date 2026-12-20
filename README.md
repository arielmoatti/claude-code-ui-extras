<div dir="rtl">

# תוספות ממשק לקלוד קוד

שיפורים קטנים לחוויית השימוש בתוסף Claude Code ל-VSCode.
הפיצ'רים מסודרים מהחדש ביותר לישן (מי שחוזר לאחר תקופה יראה מיד מה חדש).

---

<blockquote dir="rtl">

💡 <b>משהו לא עובד? התצוגה לא מראה את השיפורים?</b> קודם כל תעשו <b>Reload Window</b>. כשקלוד קוד או VSCode מתעדכנים באמצע העבודה, התצוגה שרצה בזיכרון נשארת עם הגרסה הישנה עד ש-VSCode נטען מחדש. <code>Ctrl+Shift+P</code> ← <code>Developer: Reload Window</code> פותר את זה ברוב המקרים.

</blockquote>

<blockquote dir="rtl">

🛑 <b>גם לכם נמאס לקבל כל הזמן שאלון-משוב על התנהגות קלוד בסשן?</b> הניחו את הקטע הזה בשיחה עם קלוד והוא ידאג להשבית את זה לתמיד.

</blockquote>

<p align="right"><img src="screenshots/feedback-survey.png" alt="the session feedback survey banner sitting above the prompt box, with Bad / Fine / Good and a dismiss X in the corner"/></p>

</div>

<div dir="ltr">

```
Disable the Claude Code session feedback survey ("How is Claude doing this session?") permanently.

Edit my global settings file ~/.claude/settings.json and add these two top-level keys, without removing or changing anything already in the file:

  "feedbackSurveyRate": 0,
  "env": { "CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY": "1" }

Rules:
- If an "env" key already exists, merge the variable into it. Do not replace the existing object.
- If the file does not exist, create it containing only these keys.
- Do not touch any other setting, hook or permission in the file.
- When you are done, verify the file is still valid JSON and show me the final result.

Both keys are real. "feedbackSurveyRate" is documented in claude-code-settings.schema.json that ships with the VSCode extension ("Probability (0-1) that the session quality survey appears when eligible"). CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY is an internal switch the CLI checks before it builds the survey config for the UI: when it is set, the config is never sent to the webview and the banner is never rendered.

Then tell me to start a new session, because the setting is read when the CLI process starts.
```

</div>

<div dir="rtl">

> **שימו לב:** הפרומפט באנגלית בכוונה - כי קלוד צריך להבין את ההוראות ולבצע אותן.

<details dir="rtl">
<summary><b>למה הוא ממשיך לקפוץ, גם אחרי שעניתם וגם אחרי שסגרתם ב-✕</b></summary>
<br/>

<p dir="rtl">כי ה-✕ אינו ביטול. הוא נשלח כתשובה לכל דבר (<code dir="ltr">responded: "dismissed"</code>) ורק מאפס את הטיימר, ולכן לא משנה כמה פעמים עונים או סוגרים - השאלון חוזר. אין בבאנר עצמו שום מסלול של "אל תציג לי את זה שוב".</p>

<p dir="rtl">והתדירות לא כתובה בקוד התוסף. היא נמשכת מהשרת בכל הפעלה, וגם הפיצ'ר כולו מגודר בדגל שכבוי כברירת מחדל. לכן חלק מהמשתמשים לא רואים אותו כמעט אף פעם, ואצל אחרים הוא קופץ כל הזמן, בלי שאיש מהם עשה משהו שונה. אלה הערכים שנמדדו במכונה אחת מול ערכי ברירת המחדל שבקוד:</p>

<ul dir="rtl">
<li><b>הסתברות להופעה:</b> 0.005 בברירת המחדל, מול <b>0.25</b> בפועל - פי 50</li>
<li><b>המתנה בין הופעה להופעה:</b> ≈28 שעות בברירת המחדל, מול <b>12 שעות</b> בפועל</li>
<li><b>מתי מתחילים להיות כשירים:</b> 10 דקות ו-5 תורות בברירת המחדל, מול <b>5 דקות ו-3 תורות</b> בפועל</li>
</ul>

<p dir="rtl">בהסתברות של 25% בכל תור, הסיכוי שהשאלון יופיע תוך 5 תורות הוא 76%, ותוך 10 תורות 94%. כלומר בפועל הוא מופיע כמעט בוודאות בכל פעם שחלון 12 השעות מתגלגל.</p>

<p dir="rtl">שתי ההגדרות שבפרומפט חותכות אחרי שהקונפיג מהשרת כבר הגיע, ולכן הן מחזיקות בלי קשר למה שהשרת שולח. <b>אין טעם לערוך את הקאש המקומי</b> - הוא נמשך מחדש בכל פעם.</p>

</details>

---

## פיצ'רים

### &rlm;🆕 עובד גם במראה החדש של Claude Code (New Look)

<p dir="rtl">ל-Claude Code יש מראה חדש, שנדלק בהגדרה <code dir="ltr">Claude Code: New Look</code> ונכנס לתוקף אחרי Reload Window. החבילה מזהה לבד איזה מראה פעיל בכל חלון, ובמראה החדש מחזירה את מה שהוא לקח:</p>

<ul dir="rtl">
<li>המסגרת סביב ההודעות שלכם, גם על השורה שנשארת מוצמדת למעלה. הודעה ששלחתם בזמן ש-Claude עוד עובד מחכה בתור במסגרת המקווקות של התוסף, ומקבלת את המסגרת הצבעונית רק כשהיא נכנסת לעבודה.</li>
<li>כפתור Collapse / Expand על ההודעות, באותו עיצוב של Show more / Show less ומשמאל להם. הוא תמיד בצד ימין, גם בהודעה בעברית, ו-Expand מופיע בדיוק במקום שבו היה Collapse.</li>
<li>הודעה ארוכה מתקפלת לגובה שהגדרתם ב-<code>user_msg_max_height</code>, ולא ל-3 שורות. גם כשהיא מוצמדת למעלה, בזמן שגוללים בתשובה שלה, רואים ממנה יותר משתי שורות.</li>
<li>שעה מתחת לכל הודעה ולכל תשובה, ולא רק מתחת לאחרונה.</li>
<li>השיחה ברוחב מלא, בלי שבירת שורה באמצע הפאנל. תיבת ההקלדה נשארת ברוחב הרגיל, ממורכזת.</li>
<li>בלוקי קוד ברוחב שהגדרתם ב-<code>code_block_max_width</code>, עם כפתור ההעתקה בפינה שלהם.</li>
<li>כפתורי Show more / Show less בצד ימין.</li>
</ul>

<p dir="rtl">במראה הקלאסי שום דבר לא משתנה.</p>

### &rlm;חץ למעלה כבר לא מוחק את מה שכתבתם

<p dir="rtl">תיבת ההקלדה מחזירה פרומפטים קודמים כמו טרמינל: חץ למעלה, כשהסמן על התו הראשון בתיבה, מחליף את כל מה שבתוכה בפרומפט הקודם. בטיוטה ארוכה זו מלכודת. חץ למעלה בשורה העליונה מעביר קודם את הסמן לתחילת השורה, והחץ הבא מוחק הכל. Ctrl+Z לא מחזיר, וחץ למטה מחזיר רק אם הסמן בדיוק בסוף הטקסט.</p>

<p dir="rtl">עכשיו ההיסטוריה נפתחת רק מתיבה ריקה. כשיש טקסט בתיבה, החיצים רק מזיזים את הסמן. בפרומפט שהבאתם מההיסטוריה אפשר להמשיך לדפדף כל עוד לא שיניתם אותו, וברגע שערכתם אותו גם הוא מוגן. הרשימות של <code>/</code> ושל <code>@</code> ממשיכות לעבוד עם החיצים כרגיל.</p>

<p dir="rtl">כיבוי: <code dir="ltr">history_only_when_empty</code> ב-<code>ui.conf</code>.</p>

### &rlm;ההתראה על התקרבות למכסה כבר לא חוזרת בכל צ'אט

<p dir="rtl">הפס שמופיע מעל תיבת ההקלדה ומודיע שהתקרבתם למכסה - &rlm;<span dir="ltr">You’ve used 95% of your weekly limit</span> - נעלם.</p>

<p dir="rtl">ה-✕ שלו לא באמת מכבה אותו. הוא מסלק אותו מהשיחה הנוכחית בלבד, וכל צ'אט חדש מחזיר אותו, שוב ושוב, עד שהמכסה מתאפסת. אין בתוסף שום דרך לבטל אותו לתמיד.</p>

<p dir="rtl">ההודעה על מכסה שכבר נגמרה - &rlm;<span dir="ltr">You’ve hit your limit</span> - נשארת מוצגת. כשקלוד באמת נעצר, חשוב לראות למה.</p>

<p dir="rtl">כיבוי: <code dir="ltr">hide_usage_warning</code> ב-<code>ui.conf</code>.</p>

### &rlm;צ'אט חדש מכפתור New session נפתח עם הסמן כבר בתיבה

<p dir="rtl">לוחצים על <b>New session</b> (למשל ב-Session Manager) ומתחילים לכתוב. בלי להזיז את העכבר לתיבה, בלי קליק.</p>

<p dir="rtl">צ'אט שנפתח מהכפתור הזה נפתח כשאף אלמנט לא מחזיק במקלדת, וכל מה שמקלידים הולך לאיבוד עד שלוחצים בתוך התיבה. החבילה נותנת לתיבה את הפוקוס ברגע שהיא נוצרת. צ'אט שנפתח מהסמל של Claude או משורת הסטטוס מקבל פוקוס מהתוסף עצמו, ושם אין לחבילה מה לעשות.</p>

<p dir="rtl">לא קורה כשהחלון ממוזער, ולא כשאתם באמצע הקלדה בשדה אחר. כיבוי: <code dir="ltr">composer_autofocus</code> ב-<code>ui.conf</code>.</p>

### &rlm;קובץ PDF (וכל קובץ בינארי) נפתח בתוכנה הנכונה

<p dir="rtl">לחיצה על קישור לקובץ <b>PDF</b> בשיחה פתחה עד עכשיו ג'יבריש בעורך הטקסט של VSCode. הסיבה: הצ'אט שולח כל קישור לקובץ בבקשה שמכריחה עורך טקסט, וזו עוקפת כל תוסף שרשום לסיומת (כולל תוסף ה-PDF, גם כשהוא מותקן). עכשיו קובץ בינארי - PDF, תמונה, וורד, אקסל, זיפ, וידאו - נשלח בערוץ של קישורי אינטרנט, זה שמעביר לתוכנת ברירת המחדל של המערכת, ולכן PDF נפתח באקרובט, תמונה בצפיין התמונות וכן הלאה. קבצי טקסט וקוד ממשיכים להיפתח בעורך כרגיל.</p>

### העתקת קישור לקובץ כנתיב מלא (Copy Link)

<p dir="rtl">קליק ימני על קישור לקובץ בשיחה ואז <b>Copy Link</b> העתיק עד עכשיו את הקישור הגולמי - נתיב יחסי שאינו שמיש מחוץ ל-VSCode (אי אפשר להדביק אותו בסייר הקבצים). עכשיו מועתק <b>הנתיב המוחלט המלא</b> (כולל אות כונן), אחרי פענוח קידוד-URL והסרת סיומות שורה כמו <code dir="ltr">#L42</code> - מוכן להדבקה בסייר הקבצים, בטרמינל או בכל דיאלוג. קישורי אינטרנט מועתקים כרגיל.</p>

### קיפול פרומפטים לשורה אחת (Collapse / Expand)

<p dir="rtl">ריחוף על הודעת משתמש מציג כפתור <b>Collapse</b> - לחיצה מקפלת את ההודעה לשורה אחת. ריחוף על הודעה מקופלת מציג <b>Expand</b> שפותח אותה חזרה. כל הודעה בנפרד, בדיוק כמו ה-Show more / Show less הנייטיביים - רק עד הסוף.</p>

<ul dir="rtl">
<li><b>החזקת Alt הופכת את הפעולה לכל השיחה:</b> התווית מתחלפת חיה ל-<b>Collapse all</b> / <b>Expand all</b>, ולחיצה מקפלת (או פותחת) את כל הפרומפטים במכה אחת - השיחה הופכת לרשימה קומפקטית שקל לסרוק, עם כל שטח המסך פנוי לתשובות.</li>
<li>מצב הקיפול יציב לאורך השיחה - שורד רענוני תוכן ומעבר בין סשנים באותו חלון - עד שפותחים או עושים Reload.</li>
<li>הכפתור יושב בדיוק לצד ה-Show more / Show less הנייטיביים, על אותו קו.</li>
<li>פרומפט של שורה אחת לא מקבל כפתור - אין מה לקפל.</li>
<li>אגב, תוקן גם באג נייטיבי: בהודעות בעברית כפתור Show less היה קופץ לפינה השמאלית (ההפוכה) - עכשיו הוא נשאר בפינה הימנית, כמו Show more.</li>
<li>כיבוי: דגל <code dir="ltr">user_msg_minimize</code> ב-<code>ui.conf</code> (ברירת מחדל: דולק).</li>
</ul>

<table width="100%"><tr>
<td width="50%" valign="top"><img src="screenshots/collapse-hover.jpg" alt="Collapse button on hover, next to native Show more" width="100%"/></td>
<td width="50%" valign="top"><img src="screenshots/collapse-folded.jpg" alt="folded one-line prompt with Expand button" width="100%"/></td>
</tr><tr>
<td width="50%" valign="top"><img src="screenshots/collapse-expanded.jpg" alt="expanded message with Show less pinned right" width="100%"/></td>
<td width="50%" valign="top"><img src="screenshots/collapse-alt-all.jpg" alt="holding Alt switches the label to Collapse all" width="100%"/></td>
</tr></table>

### פירוט חלון הקונטקסט (קליק ימני)

<p dir="rtl">קליק ימני על ה-badge של הקונטקסט פותח <b>פירוט מלא של מה שצורך את חלון ההקשר</b>, לפי קטגוריה - בדיוק כמו <code dir="ltr">/context</code> הנייטיב, אבל ישירות מה-badge בלי לפתוח פאנל.</p>

<ul dir="rtl">
<li>פירוק לכל קטגוריה (System prompt, System tools, MCP/System tools deferred, Custom agents, Memory files, Skills, Messages, Autocompact buffer, ו-Free space) עם טוקנים ואחוז לכל אחת, ופס ניצול צבעוני.</li>
<li>רשימת קבצי ה-Memory (<code dir="ltr">/memory</code>) וה-Custom agents (<code dir="ltr">/agents</code>) עם צריכת הטוקנים של כל אחד.</li>
<li>שם המודל מוצג מרונדר (<code dir="ltr">Opus 4.8 (1M context)</code>), עם ה-id הגולמי ב-tooltip.</li>
<li>האחוזים בפירוק מחושבים מול חלון ה-autocompact (נקודת הדחיסה), בעוד ה-badge עצמו מודד מול תקרת המודל המלאה - לכן ייתכן הבדל בין השניים.</li>
</ul>

<p align="right"><img src="screenshots/context-breakdown.jpg" alt="context window breakdown popup" height="480"/></p>

### רוחב מותאם לבלוקי קוד + שבירה לשורות

<p dir="rtl">בלוקי קוד (ובלוקים להעתקה) מוגבלים לרוחב שניתן לכוונן - ברירת מחדל 50% מרוחב הצ'אט - ונשברים לשורות במקום גלילה אופקית מעצבנת. השבירה ויזואלית בלבד: הטקסט שמועתק נשאר שורה לוגית אחת לפסקה.</p>

<ul dir="rtl">
<li>הרוחב נקבע ע"י <code dir="ltr">code_block_max_width</code> ב-<code>ui.conf</code> (כל ערך CSS: <code dir="ltr">50%</code>, <code dir="ltr">65%</code>, <code dir="ltr">720px</code>; או <code dir="ltr">100%</code> / <code dir="ltr">none</code> לביטול). ברירת מחדל: <code dir="ltr">50%</code>.</li>
<li>כפתור ההעתקה עוקב אחרי הקצה הימני של הבלוק (לא נדבק לקצה החלון), עם מסגרת בעובי ובצבע של מסגרת הודעות היוזר.</li>
<li>ה-hover שחושף את הכפתור פעיל על כל רוחב השורה, גם מעל האזור הריק מימין לבלוק.</li>
<li>לקבלת copy נקי גם בתוכן (בלי שבירות שורה מלאכותיות) - <a href="#טיפ-גם-copy-נקי-לא-רק-תצוגה-נקייה">ראו את הפרומפט המומלץ למטה, תחת ההגדרות</a>.</li>
</ul>

### חיווי Context Window

<p dir="rtl">‏Badge קטן בפינה הימנית של אזור הקלט שמציג <b>כמה מחלון הקונטקסט של השיחה הנוכחית נצרך כרגע</b>. לכל חלון VSCode חיווי משלו, בהתאם לשיחה שלו.</p>

<ul dir="rtl">
<li>פורמט: <code dir="ltr">349.4k / 1.0M (35%)</code> - טוקנים שנצרכו / גודל החלון של המודל / אחוז</li>
<li>התקרה היא הגודל האמיתי של חלון המודל, כפי ש-Claude Code מדווח אותו</li>
<li>ריחוף על החיווי מראה כמה נשאר עד הדחיסה האוטומטית של השיחה, ובאיזו נקודה היא תקרה</li>
<li>צבעים לפי שימוש: ירוק (מתחת ל-30%), צהוב (30-39%), כתום (40-49%), אדום (50% ומעלה)</li>
<li>ניתן לכבות/להדליק עם דגל <code>show_context_window</code> ב-<code>ui.conf</code> (ברירת מחדל: דולק)</li>
</ul>

<p align="right"><img src="screenshots/context-window.jpg" alt="context window badge" height="110"/></p>

### חיווי API + עלות סשן (עודכן)

במצב הרגיל (מנוי Claude.ai) אין שום חיווי — נקי ושקט.
החיווי מופיע **רק** באחד משני המצבים:

<ul dir="rtl">
<li><b>Extra</b> (אדום) — עברת את המכסה השעתית במנוי. מוצג <code dir="ltr">Extra $X.XXX</code> עם עלות חריגה מצטברת מרגע ה-overage</li>
<li><b>API</b> (כתום) — מחובר עם מפתח API. מוצג <code>API</code> + עלות מצטברת של הסשן <code dir="ltr">$X.XXX</code>, תמיד גלוי</li>
</ul>

הזיהוי מתבצע בזמן ריצה דרך המסר `get_claude_state_response` שהתוסף שולח לכל חלון בנפרד — כך שכל חלון VSCode מציג את המצב הנכון שלו.

</div>

<table>
<tr>
<td width="70%" align="center"><img src="screenshots/sub-extra.jpg" alt="Extra usage overage" width="100%"/></td>
<td width="30%" align="right" dir="rtl"><b>Extra</b> (אדום)<br>עברת את המכסה השעתית — עלות חריגה מצטברת מרגע ה-overage</td>
</tr>
<tr>
<td width="70%" align="center"><img src="screenshots/api-cost.jpg" alt="API with cost" width="100%"/></td>
<td width="30%" align="right" dir="rtl"><b>API</b> (כתום)<br>מפתח API — עלות מצטברת של הסשן, מוצג תמיד</td>
</tr>
</table>

<div dir="rtl">

### ניווט בין הודעות (↑ ↓ ⤓)
שלושה כפתורים שמוזרקים לאזור הקלט:

<ul dir="rtl">
<li><b>↑</b> — קפיצה להודעת המשתמש הקודמת</li>
<li><b>↓</b> — קפיצה להודעת המשתמש הבאה</li>
<li><b>⤓</b> — גלילה לתחתית השיחה (אחרי כל ההודעות, כולל התגובה האחרונה)</li>
</ul>

הניווט עוצר בהודעה הראשונה / האחרונה — ללא לולאה.
מדגיש את ההודעה שאליה קפצת עם אנימציית פולס קצרה.

<p align="right"><img src="screenshots/navigation arrows.jpg" alt="navigation arrows" height="160"/></p>

### מסגרת להודעות משתמש

מסגרת עדינה סביב ההודעות שלך, כדי שתוכל לסרוק את השיחה ולהבדיל בקלות בין הפרומפטים שלך לתשובות של קלוד.
ניתן להדליק/לכבות עם קליק ימני על כפתורי הניווט ↑↓⤓.
צבע ברירת המחדל ניתן לשינוי בקובץ `ui.conf`.

<p align="right"><img src="screenshots/border.jpg" alt="border around user message" height="300"/></p>

### הרחבת הודעות משתמש (עודכן)
קלוד קוד מכווץ הודעות ארוכות לכ-3 שורות עם כפתור "הצג עוד". הפיצ'ר הזה מגדיל את הסף לכ-8 שורות (ניתן לכוונון עם <code dir="ltr">user_msg_max_height</code> ב-<code>ui.conf</code>), כך שהודעות בינוניות נראות במלואן בלי שום לחיצה. בנוסף, ההצללה וכפתור Show more מופיעים רק כשההודעה באמת נחתכת - ולא על הודעות שכבר מוצגות במלואן.

### היסטוריית שיחות (רב-שורתי)
קלוד קוד רגיל חותך את שמות השיחות בסיידבר לשורה אחת. הפיצ'ר הזה מאפשר לכל פריט להציג עד 3 שורות, כדי שתוכל לקרוא על מה דובר בשיחה.

<p align="right"><img src="screenshots/3 liner.jpg" alt="3 liner history" height="300"/></p>

### העתקה כ-Markdown
קליק ימני על טקסט מסומן בשיחה פותח תפריט עם שתי אפשרויות:

<ul dir="rtl">
<li><b>Copy</b><br>מעתיק עם עיצוב מלא, מתאים להדבקה ב-Word, Notion וכדומה</li>
<li><b>Copy as Markdown</b><br>ממיר את הטקסט ל-Markdown גולמי ומעתיק כטקסט רגיל</li>
</ul>

התפריט מופיע רק כשיש טקסט מסומן. בלי סימון — קליק ימני עובד כרגיל.

<p align="right"><img src="screenshots/copy as markdown.jpg" alt="copy as markdown" height="300"/></p>

---

## התקנה

### התקנה מהירה (הדבקה לתוך Claude Code)

העתיקו את הבלוק הבא והדביקו אותו לתוך Claude Code — הוא יעשה את השאר:

</div>

<div dir="ltr">

```
Install the Claude Code UI extras (UI enhancements).
Do all these steps:

Step 1 — Create a scripts directory in the current working directory (if it doesn't exist).

Step 2 — Download the install script from the repo and save it to scripts/:
  curl -o scripts/inject-ui.sh https://raw.githubusercontent.com/arielmoatti/claude-code-ui-extras/main/inject-ui.sh

Step 3 — Run the script once (`bash scripts/inject-ui.sh`). This patches the webview and registers a SessionStart hook in ~/.claude/settings.json so the injection re-applies after every extension update.

Step 4 — Ask me to do Reload Window (Ctrl+Shift+P → Developer: Reload Window).
```

</div>

<div dir="rtl">

> **שימו לב:** הפרומפט באנגלית בכוונה — כי קלוד צריך להבין את ההוראות ולבצע אותן.

הסקריפט יבצע:

<ul dir="rtl">
<li>הזרקת שיפורי ה-UI לתוך ה-<code>webview</code> של קלוד קוד</li>
<li>רישום <code>SessionStart</code> hook כדי שההזרקה תבוצע אוטומטית אחרי כל עדכון של התוסף</li>
</ul>

### התקנה ידנית

<ol dir="rtl">
<li>הורידו את <code dir="ltr">inject-ui.sh</code> לתיקיית <code dir="ltr">scripts/</code> בפרויקט</li>
<li>הריצו <code dir="ltr">bash scripts/inject-ui.sh</code></li>
<li>עשו Reload Window ב-VSCode (<code dir="ltr">Ctrl+Shift+P → Developer: Reload Window</code>)</li>
</ol>

### עדכונים

<p dir="rtl">החבילה מתעדכנת לבד. בכל פעם שפותחים צ'אט היא בודקת ברקע אם יצאה גרסה חדשה, ומורידה אותה. הגרסה החדשה נכנסת לפעולה בצ'אט הבא, וקלוד יגיד לכם מה התחדש ושצריך לעשות <b>Reload Window</b>.</p>

<ul dir="rtl">
<li><b>איזו גרסה מותקנת אצלי?</b> קליק ימני על מד הקונטקסט, והגרסה כתובה בתחתית החלון שנפתח.</li>
<li><b>שיניתם משהו בסקריפט בעצמכם?</b> עדכון מחליף את הסקריפט כולו. כדי לשמור על השינויים, כבו את העדכון האוטומטי עם <code dir="ltr">auto_update=false</code> בקובץ <code dir="ltr">ui.conf</code>.</li>
</ul>

---

## הגדרות

ערוך את `scripts/ui.conf` - הפרמטרים הנתמכים כוללים:

</div>

```
# צבע מסגרת הודעות משתמש (כל ערך CSS תקין)
border_color=rgba(249,131,131,0.5)

# הצגת badge של Context Window (true / false)
show_context_window=true

# רוחב מרבי לבלוקי קוד - הקופסה נשברת לשורות במקום גלילה אופקית
# (כל ערך CSS: 50%, 65%, 720px; או 100% / none לביטול). ברירת מחדל: 50%
code_block_max_width=50%

# כפתור Collapse/Expand על הודעות משתמש (true / false) - ברירת מחדל: דולק
user_msg_minimize=true

# גובה הכיווץ של הודעות משתמש ארוכות, בפיקסלים (ברירת מחדל: 175, בערך 8 שורות)
user_msg_max_height=175

# פוקוס אוטומטי לתיבת ההקלדה בצ'אט חדש (true / false) - ברירת מחדל: דולק
composer_autofocus=true

# היסטוריית פרומפטים בחצים רק מתיבה ריקה (true / false) - ברירת מחדל: דולק
history_only_when_empty=true

# הסתרת ההתראה על התקרבות למכסה (true / false) - ברירת מחדל: דולק
hide_usage_warning=true

# עדכון אוטומטי של החבילה (true / false) - ברירת מחדל: דולק
auto_update=true
```

<div dir="rtl">

לאחר מכן הרץ מחדש את `bash scripts/inject-ui.sh` וטען מחדש את VSCode.

### טיפ: גם copy נקי, לא רק תצוגה נקייה

ה-CSS מתקן את ה**תצוגה** לכולם - שבירה לשורות במקום גלילה אופקית. אבל אם הטקסט שמועתק מהבלוק נושא שבירות שורה מלאכותיות, הן נדבקות יחד איתו. כדי שגם ה**העתקה** תהיה נקייה, בקש מ-Claude לא לשבור פסקאות פרוזה בתוך בלוקים. הוסף את הפרומפט הבא ל-`~/.claude/CLAUDE.md` (תופס בכל סשן), או הדבק אותו בתחילת שיחה:

</div>

````
Inside fenced ``` blocks that hold prose/text for copy-paste (messages, emails, posts), do not hard-wrap: one paragraph per line, rely on soft-wrap, blank line between paragraphs. In blocks holding real code, JSON, tables, or lists, keep newlines exactly as written.
````

<div dir="rtl">

---

## הסרה

**הסרה אוטומטית (מומלץ).** הרצה אחת ב-PowerShell מסירה הכל בצורה חלקה - כל הבלוקים המוזרקים מכל גרסאות ה-webview, הסקריפטים שהותקנו, וה-hooks מ-`settings.json` - עם גיבוי לכל קובץ שנערך:

```powershell
irm https://raw.githubusercontent.com/arielmoatti/claude-code-ui-extras/main/uninstall.ps1 | iex
```

ואז Reload Window. הסקריפט גנרי (מסיר כל בלוק `Claude UI Extras ... Start/End`, אז הוא תקף גם לגרסאות עתידיות) ולא נוגע בחבילת ה-RTL הנפרדת. רוצה לבדוק לפני הרצה? פתח את [`uninstall.ps1`](uninstall.ps1).

**הסרה ידנית (אם מעדיפים).** מחק את הבלוק המוזרק מתוך `webview/index.js`, `webview/index.css` ו-`webview/newLook.css` (חפש `/* Claude UI Extras Patch Start */`), והסר את הרשומה מ-`SessionStart` hook ב-`~/.claude/settings.json`.

</div>

---

<details>
<summary>English version</summary>

> [!TIP]
> 💡 **Something not working? The UI isn't showing the patches?** First try **Reload Window**. When Claude Code or VSCode updates while you're working, the in-memory webview stays on the old version until VSCode reloads. `Ctrl+Shift+P` → `Developer: Reload Window` fixes it in most cases.

## Features

Ordered newest-first — when you come back after a while, the top of the list shows what's new.

### 🆕 ArrowUp no longer wipes what you typed

The prompt box recalls earlier prompts terminal-style: ArrowUp with the caret on the very first character replaces everything in the box with your previous prompt. On a long draft that is a trap. ArrowUp on the top line first moves the caret to the start of the line, and the next press wipes it all. Ctrl+Z does not bring it back, and ArrowDown only does if the caret sits exactly at the end of the text.

Now history opens only from an empty box. With text in the box, the arrows just move the caret. A prompt you recalled can still be browsed as long as you have not changed it; once you edit it, it is protected too. The `/` and `@` suggestion lists keep working with the arrows as usual.

Turn it off with `history_only_when_empty` in `ui.conf`.

### The "approaching your limit" banner stops coming back

The bar above the prompt box that warns you are nearing your quota — *You've used 95% of your weekly limit* — is gone.

Its ✕ never really turned it off. It clears the banner for the current chat only, and every new chat brings it straight back, over and over until the quota resets. The extension offers no way to dismiss it for good.

The message for a quota that has actually run out — *You've hit your limit* — is still shown. When Claude really stops, you want to know why.

Turn it off with `hide_usage_warning` in `ui.conf`.

### New session opens with the caret already in the box

Click **New session** (in the Session Manager, for example) and start typing. No moving the mouse over, no click.

A chat opened from that button starts with nothing holding the keyboard, so anything you type is lost until you click inside the box. The pack hands the box focus the moment it is created. A chat opened from the Claude icon or the status bar already gets focus from the extension itself, so there the pack has nothing to do.

It stays out of the way when the window is minimized, or when another field already holds the caret. Turn it off with `composer_autofocus` in `ui.conf`.

### PDFs (and every binary file) open in the right app

Clicking a **PDF** link in the conversation used to paint raw bytes into the VSCode text editor. The reason: the chat sends every file link through a request that *asks for the text editor*, which bypasses any custom editor registered for that extension - including an installed PDF viewer. Binary files - PDF, images, Word, Excel, zip, video - now travel the same channel as web links, the one that hands the target to the OS, so a PDF opens in your default PDF app, an image in your image viewer, and so on. Text and code files still open in the editor as before.

### Copy Link as full path

Right-clicking a file link in the conversation and choosing **Copy Link** used to copy the raw href - a workspace-relative path that's useless outside VSCode (you can't paste it into File Explorer). It now copies the **absolute path** (drive letter included), URL-decoded and stripped of `#L42` line suffixes - ready to paste into File Explorer, a terminal, or any dialog. Web links (`https://...`) are copied unchanged.

### Collapse / Expand prompts to one line

Hovering any user message reveals a **Collapse** button - a click folds that message to a single line. Hovering a folded message shows **Expand** to restore it. Per-message, just like the native Show more / Show less - only all the way.

- **Hold Alt to act on the whole chat:** the label switches live to **Collapse all** / **Expand all**, and one click folds (or expands) every prompt at once - turning the conversation into a compact, scannable list with the whole screen left for Claude's answers.
- The folded state is stable throughout the session - it survives content re-renders and session switches in the same window - until you expand or reload.
- The button sits right next to the native Show more / Show less, on the same baseline.
- Single-line prompts don't get the button (nothing to fold).
- Also fixes a native quirk: in RTL (Hebrew) messages the Show less button used to jump to the opposite (left) corner - it now stays in the right corner like Show more.
- Toggle via `user_msg_minimize` in `ui.conf` (default: on).

<table width="100%"><tr>
<td width="50%" valign="top"><img src="screenshots/collapse-hover.jpg" alt="Collapse button on hover, next to native Show more" width="100%"/></td>
<td width="50%" valign="top"><img src="screenshots/collapse-folded.jpg" alt="folded one-line prompt with Expand button" width="100%"/></td>
</tr><tr>
<td width="50%" valign="top"><img src="screenshots/collapse-expanded.jpg" alt="expanded message with Show less pinned right" width="100%"/></td>
<td width="50%" valign="top"><img src="screenshots/collapse-alt-all.jpg" alt="holding Alt switches the label to Collapse all" width="100%"/></td>
</tr></table>

### Context window breakdown (right-click)

Right-click the context badge to open a **full breakdown of what's filling the context window**, by category - the same data as the native `/context`, but inline on the badge without opening a panel.

- Per-category split (System prompt, System tools, MCP/System tools deferred, Custom agents, Memory files, Skills, Messages, Autocompact buffer, and Free space) with tokens and percentage, plus a colored usage bar.
- Lists your Memory files (`/memory`) and Custom agents (`/agents`) with each one's token cost.
- Model name is rendered friendly (`Opus 4.8 (1M context)`), with the raw id on hover.
- Breakdown percentages are measured against the auto-compact window (the compaction point), while the badge itself measures against the model's full cap - so the two can differ.

<p><img src="screenshots/context-breakdown.jpg" alt="context window breakdown popup" height="450"/></p>

### Configurable code-block width + soft-wrap

Code blocks (and copy blocks) are capped to a configurable width - default 50% of the chat - and soft-wrap instead of scrolling sideways. Wrapping is visual only: copied text stays one logical line per paragraph.

- Width is set by `code_block_max_width` in `ui.conf` (any CSS width: `50%`, `65%`, `720px`; or `100%` / `none` to disable). Default: `50%`.
- The copy button tracks the block's right edge (instead of sticking to the window edge), with a border matching the user-message border (thickness and color).
- The hover that reveals the button spans the full row, including the empty area to the right of the block.
- For clean copied content too (no artificial line breaks), [see the recommended prompt below, under Configuration](#tip-clean-copy-paste-not-just-clean-display).

### Context Window indicator

A small badge in the right corner of the input area showing **how much of the current conversation's context window is in use**. Each VSCode window has its own badge, reflecting its own session.

- Format: `349.4k / 1.0M (35%)` - used tokens / the model's context window / percentage
- The cap is the model's real context window, as Claude Code reports it
- Hover the badge to see how much is left before the conversation is auto-compacted, and at what point that happens
- Color thresholds: green (<30%), yellow (30-39%), orange (40-49%), red (≥50%)
- Toggle via `show_context_window` flag in `ui.conf` (default: on)

<p><img src="screenshots/context-window.jpg" alt="context window badge" height="90"/></p>

### API indicator + session cost (updated)

In regular mode (Claude.ai subscription) there's no indicator — clean and quiet.
The indicator appears **only** in one of two cases:

<table>
<tr>
<td width="30%"><b>Extra</b> (red) — exceeded hourly quota, shows overage cost since the moment it started</td>
<td width="70%" align="center"><img src="screenshots/sub-extra.jpg" alt="Extra usage overage" width="100%"/></td>
</tr>
<tr>
<td width="30%"><b>API</b> (orange) — connected via API key, cumulative session cost always visible</td>
<td width="70%" align="center"><img src="screenshots/api-cost.jpg" alt="API with cost" width="100%"/></td>
</tr>
</table>

Detection happens at runtime via `get_claude_state_response` — each VSCode window shows its own correct state.

### Message Navigation (↑ ↓ ⤓)
Three buttons injected into the input footer:
- **↑** — jump to previous user message
- **↓** — jump to next user message
- **⤓** — scroll to the absolute bottom of the conversation (past all messages, including the latest model response)
- Navigation stops at the first / last message — no looping
- Highlights the target message with a brief pulse animation

<p><img src="screenshots/navigation arrows.jpg" alt="navigation arrows" height="160"/></p>

### User Message Border
A subtle border around your messages, making it easy to visually separate your prompts from Claude's responses.
Toggle on/off with a right-click on the ↑↓⤓ navigation buttons.
Default color is configurable in `ui.conf`.

<p><img src="screenshots/border.jpg" alt="border around user message" height="300"/></p>

### User Message Expand (updated)
Claude Code collapses long user messages to ~3 lines with a "Show more" button. This fix raises the threshold to ~8 lines (tunable via `user_msg_max_height` in `ui.conf`), so short-to-medium messages are fully visible without any interaction. The fade and Show more button now also appear only when content is actually cut off - never on messages that are already fully visible.

### Session History (multi-line)
The Claude Code sidebar normally truncates session names to a single line. This fix expands each entry to up to 3 lines, so you can actually read what a session was about.

<p><img src="screenshots/3 liner.jpg" alt="3 liner history" height="300"/></p>

### Copy as Markdown
Right-click on any selected text in the conversation to get a context menu with two options:
- **Copy** — copies the selection as rich text (preserves formatting when pasting into Word, Notion, etc.)
- **Copy as Markdown** — converts the selection to raw Markdown (`**bold**`, `# heading`, `` `code` ``, etc.) and copies it as plain text

This menu only appears when text is selected. When nothing is selected, right-click behaves normally.

<p><img src="screenshots/copy as markdown.jpg" alt="copy as markdown" height="300"/></p>

---

## Install

### Quick install (paste into Claude Code)

Copy and paste the following into your Claude Code chat — it will handle everything:

```
Install the Claude Code UI extras (UI enhancements).
Do all these steps:

Step 1 — Create a scripts directory in the current working directory (if it doesn't exist).

Step 2 — Download the install script from the repo and save it to scripts/:
  curl -o scripts/inject-ui.sh https://raw.githubusercontent.com/arielmoatti/claude-code-ui-extras/main/inject-ui.sh

Step 3 — Run the script once (`bash scripts/inject-ui.sh`). This patches the webview and registers a SessionStart hook in ~/.claude/settings.json so the injection re-applies after every extension update.

Step 4 — Ask me to do Reload Window (Ctrl+Shift+P → Developer: Reload Window).
```

The script will:
- Inject the UI enhancements into Claude Code's webview
- Register a `SessionStart` hook so the injection is re-applied automatically after every Claude Code update

### Manual install

1. Download `inject-ui.sh` to your project's `scripts/` directory
2. Run `bash scripts/inject-ui.sh`
3. Reload VSCode window (`Ctrl+Shift+P → Developer: Reload Window`)

### Updates

The pack updates itself. Every time you open a chat it checks in the background for a new version and downloads it. The new version takes effect in the next chat, and Claude will tell you what's new and that you need to **Reload Window**.

- **Which version am I on?** Right-click the context badge - the version is at the bottom of the popup.
- **Changed the script yourself?** An update replaces the whole script. To keep your changes, turn auto-update off with `auto_update=false` in `ui.conf`.

---

## Configuration

Edit `scripts/ui.conf` - supported parameters include:

```
# User message border color (any valid CSS color)
border_color=rgba(249,131,131,0.5)

# Show Context Window badge (true / false)
show_context_window=true

# Max width of code blocks - the box soft-wraps instead of scrolling sideways
# (any CSS width: 50%, 65%, 720px; or 100% / none to disable). Default: 50%
code_block_max_width=50%

# Collapse/Expand button on user messages (true / false) - default: on
user_msg_minimize=true

# Collapse height of long user messages, in px (default: 175, ~8 lines)
user_msg_max_height=175

# Auto-focus the prompt box when a new chat opens (true / false) - default: on
composer_autofocus=true

# Arrow-key prompt history only from an empty box (true / false) - default: on
history_only_when_empty=true

# Hide the “approaching your limit” banner (true / false) - default: on
hide_usage_warning=true

# Update the pack automatically (true / false) - default: on
auto_update=true
```

Then re-run `bash scripts/inject-ui.sh` and reload VSCode.

### Tip: clean copy-paste, not just clean display

The CSS fixes the **display** for everyone (wrapping instead of a horizontal scrollbar). But if the text you copy from a block carries artificial line breaks, those come along with it. To get clean **copied** text too, ask Claude to stop hard-wrapping prose inside blocks. Add this prompt to `~/.claude/CLAUDE.md` (applies every session), or paste it at the start of a chat:

````
Inside fenced ``` blocks that hold prose/text for copy-paste (messages, emails, posts), do not hard-wrap: one paragraph per line, rely on soft-wrap, blank line between paragraphs. In blocks holding real code, JSON, tables, or lists, keep newlines exactly as written.
````

---

## Uninstall

**Automatic (recommended).** One PowerShell run removes everything cleanly - every injected block from all webview bundles, the installed scripts, and the hooks from `settings.json` - backing up every file it edits:

```powershell
irm https://raw.githubusercontent.com/arielmoatti/claude-code-ui-extras/main/uninstall.ps1 | iex
```

Then Reload Window. The script is generic (it strips any `Claude UI Extras ... Start/End` block, so it stays valid for future versions) and never touches the separate RTL pack. Want to inspect it first? See [`uninstall.ps1`](uninstall.ps1).

**Manual (if you prefer).** Delete the injected block from `webview/index.js`, `webview/index.css` and `webview/newLook.css` (look for `/* Claude UI Extras Patch Start */`), then remove the `SessionStart` hook from `~/.claude/settings.json`.

</details>
