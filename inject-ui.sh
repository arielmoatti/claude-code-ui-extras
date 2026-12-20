#!/bin/bash
# ── Ensure common binaries are on PATH ────────────────────────────────────
# The SessionStart hook on Windows can invoke bash with a minimal PATH that
# misses curl / node. Add Git-Bash + Node defaults so auto-update works.
for d in "/c/Program Files/Git/usr/bin" "/c/Program Files/Git/mingw64/bin" "/c/Program Files/nodejs" "/usr/bin"; do
  [ -d "$d" ] && case ":$PATH:" in *":$d:"*);; *) PATH="$PATH:$d";; esac
done
export PATH

# ── Changelog (most recent first) ─────────────────────────────────────────
# Single source of truth for version + notes. To release: prepend ONE entry to
# all three arrays. VERSION/UPDATE_NOTE derive from the newest entry, and every
# bump triggers auto-update. The in-webview banner shows only the last 3 entries
# flagged MAJOR=1 (substantial, user-facing fixes); cosmetic/meta tweaks
# (MAJOR=0) still bump the version but stay OUT of the banner. Keep notes free of
# " \ | &  - ASCII apostrophes are auto-swapped to U+2019 so they can't break
# the JS strings. Notes are benefit-only and capped at 3 rendered lines - see
# PROJECTS.md in the repo for the authoring rule.
COMPATIBLE_EXT_VERSION="2.1.353"
CHANGELOG_VERS=(  "1.42.1" "1.42.0" "1.41.1" "1.41.0" "1.40.0" "1.39.0" "1.38.0" "1.37.0" "1.36.0" "1.35.0" "1.34.0" "1.33.0" "1.32.0" "1.30.0" "1.29.0" "1.28.0" "1.27.0" "1.26.0" "1.25.0" "1.24.0" "1.23.0" "1.22.0" "1.21.0" "1.20.0" "1.19.0" "1.18.0" "1.17.1" "1.17.0" "1.16.0" "1.15.0" "1.14.0" "1.13.0" "1.12.0" "1.11.0" "1.10.0" "1.9.0" "1.8.0" "1.7.0" "1.6.0" "1.5.0" )
CHANGELOG_MAJOR=( "0"      "0"      "0"      "1"      "1"      "1"      "0"     "0"      "1"     "0"   "0"      "0"      "1"   "0"    "1"      "1"      "1"      "1"      "0"      "1"      "1"      "0"      "1"      "1"      "0"      "1"      "0"      "0"      "0"      "1"      "0"      "0"      "1"      "1"      "0"      "0"     "0"     "0"     "1"     "1"     )
CHANGELOG_NOTES=(
  "במראה החדש: תיבת הכתיבה נשארת שלמה, עם פינות מעוגלות, גם כשאזהרת המכסה מוסתרת."
  "במראה החדש: הודעה שמחכה בתור נשארת במסגרת המקווקות של התוסף, ו-Collapse ו-Expand יושבים תמיד בימין, באותה נקודה."
  "במראה החדש: Collapse ו-Expand ליד Show more ובאותו עיצוב, והודעה ארוכה מתקפלת לגובה שהגדרתם."
  "החבילה עובדת גם במראה החדש של Claude Code: המסגרת, Collapse, שעה על כל הודעה ורוחב מלא."
  "הכפתור שקופץ לתחתית השיחה עובד שוב, גם בגרסה החדשה של Claude Code."
  "מד הקונטקסט מציג את גודל החלון האמיתי, ובריחוף כמה נשאר עד דחיסה אוטומטית."
  "הצבע למתגים והטיפול בהודעות מערכת ירדו. התוסף עושה את שניהם בעצמו."
  "הודעה שמוצגת במלואה כבר לא מקבלת הצללה וכפתור Show more מיותר."
  "חץ למעלה כבר לא מחליף טיוטה שכתבתם בפרומפט הקודם. ההיסטוריה נפתחת רק מתיבה ריקה."
  "השעה שלנו מתחת להודעות ירדה. התוסף מציג עכשיו שעה משלו לכל הודעה, והיא נשארת נכונה גם אחרי Reload."
  "כפתור המזעור שלנו בתיבת השאלות ירד. אנתרופיק הוסיפו כפתור קיפול משלהם, ליד ה-✕, והוא עושה את אותו דבר יותר טוב."
  "ההתראה על התקרבות למכסה כבר לא חוזרת בכל צ'אט חדש. ההודעה על מכסה שנגמרה נשארת."
  "צ'אט חדש נפתח עם הסמן כבר בתיבת ההקלדה. אפשר להתחיל לכתוב מיד, בלי להזיז את העכבר לשם."
  "החבילה מתקינה את עצמה גם ב-Cursor, ב-Insiders וב-Remote SSH, לא רק ב-VSCode היציב."
  "שתי החבילות נטענות יחד באמינות, בלי כמה Reload. וקובץ ההגדרות שלכם כבר לא בסכנת דריסה."
  "מתחת לכל הודעה מופיעה השעה: מתי שלחתם ומתי קלוד סיים. נוח בגלילה אחורה בשיחה ארוכה."
  "מתג דלוק בתפריט ההגדרות מקבל צבע בולט, אז רואים במבט אחד מה פעיל ומה לא."
  "קליק על קישור ל-PDF, תמונה או וידאו פותח אותו בתוכנה הנכונה, לא כג'יבריש בעורך."
  "מד הקונטקסט מתריע מוקדם יותר: ארבע מדרגות צבע במקום שלוש."
  "הודעות מערכת אוטומטיות כבר לא נראות כמו פרומפט שכתבתם. שקטות ומעומעמות."
  "Copy Link על קישור לקובץ מעתיק נתיב מלא, מוכן להדבקה בסייר הקבצים או בטרמינל."
  "תווית ה-Alt על כפתור הקיפול מתעדכנת אמינות, גם אחרי השימוש הראשון."
  "קיפול הודעות עובד פר-הודעה, עם Alt+קליק לקיפול הכל."
  "עדכונים מגיעים אליכם תוך דקות במקום יממה, עם הודעה בצ'אט כשצריך Reload."
  "שורת הגרסה מציגה גם את גרסת חבילת העברית."
  "ריחוף על הודעה מציג כפתור שמקפל את כל ההודעות לשורה אחת."
  "הבאנר לא קופץ יותר על גרסאות ישנות."
  "מד הקונטקסט מזהה נכון את Fable 5 ואת חלון ה-1M."
  "עודכנה בדיקת התאימות ל-Claude Code 2.1.169."
  "כפתור מזעור בתיבת השאלה מקפל אותה לשורה, כדי לקרוא את התשובה שמאחוריה."
  "הבאנר קופץ רק כשיש שיפור מהותי חדש, לא בכל בליטת גרסה."
  "הוסר טלאי שכבר לא נחוץ, אנתרופיק תיקנו את הבאג."
  "בלוקי קוד ברוחב מתאים ובלי גלילה אופקית."
  "קליק ימני על מד הקונטקסט מציג פירוט מלא של הניצול."
  "הבאנר מציג רק שיפורים מהותיים, לא שינויים קוסמטיים."
  "הבאנר מציג כמה גרסאות אחורה, לא רק את הנוכחית."
  "קליק ימני על מד הקונטקסט מציג את מספר הגרסה הרצה."
  "הודעות עדכון מופיעות כבאנר בתוך הצ'אט."
  "אתחול הצ'אט כבר לא נתקע אחרי שינה."
  "ההזרקה נטענת מיד ואמינה אחרי שינה או פתיחה מחדש."
)
VERSION="${CHANGELOG_VERS[0]}"
UPDATE_NOTE="${CHANGELOG_NOTES[0]}"

# Build a JS array literal of the last 3 MAJOR entries for the banner.
# Apostrophes -> U+2019 so the single-quoted JS strings can't break; notes hold
# no  " \ | &  so this is safe as a sed replacement string.
CHANGELOG_JS="["; _sep=""; _shown=0
for _i in "${!CHANGELOG_VERS[@]}"; do
  [ "$_shown" -ge 3 ] && break
  [ "${CHANGELOG_MAJOR[$_i]}" = "1" ] || continue
  _v="${CHANGELOG_VERS[$_i]}"; _n="${CHANGELOG_NOTES[$_i]//\'/’}"
  CHANGELOG_JS="$CHANGELOG_JS$_sep{v:'$_v',n:'$_n'}"; _sep=","; _shown=$((_shown+1))
done
CHANGELOG_JS="$CHANGELOG_JS]"
REMOTE_URL="https://raw.githubusercontent.com/arielmoatti/claude-code-ui-extras/main/inject-ui.sh"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONF_FILE="$SCRIPT_DIR/ui.conf"
CSS_START="/* Claude UI Extras Patch Start */"
CSS_END="/* Claude UI Extras Patch End */"
JS_START="/* Claude UI Extras JS Start */"
JS_END="/* Claude UI Extras JS End */"

# Read border color from config or use default (soft coral, 50% opacity)
BORDER_COLOR="rgba(249,131,131,0.5)"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^border_color=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && BORDER_COLOR="$val"
fi

# Read context window flag (default: true)
SHOW_CONTEXT_WINDOW="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^show_context_window=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && SHOW_CONTEXT_WINDOW="$val"
fi

# Read rate_limit_event diagnostic logging flag (default: false)
RATE_LIMIT_DIAG="false"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^rate_limit_diag=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && RATE_LIMIT_DIAG="$val"
fi

# Read usage-warning suppression flag (default: true). Hides the advisory
# "You've used 95% of your weekly limit" banner, which cannot be dismissed for
# good: the extension remembers the X in a plain in-memory Set on the session
# object (dismissedRateLimitKeys), so every new chat starts with an empty set
# and the banner returns. The hard "You've hit your limit" message is NOT
# hidden - see the JS block for why the split is done there and not in CSS.
HIDE_USAGE_WARNING="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^hide_usage_warning=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && HIDE_USAGE_WARNING="$val"
fi

# Read auto-update flag (default: true). Kill-switch for users who want to pin.
AUTO_UPDATE="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^auto_update=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && AUTO_UPDATE="$val"
fi

# Read code-block max width (default: 50%). Caps the width of code/copy blocks
# so they soft-wrap instead of stretching across the full chat and showing a
# horizontal scrollbar. Any CSS width value (50%, 65%, 720px); set to 100% or
# none to disable the cap (full width).
CODE_BLOCK_MAX_WIDTH="50%"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^code_block_max_width=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && CODE_BLOCK_MAX_WIDTH="$val"
fi

# NOTE: the question_minimize flag (our − button on the AskUserQuestion panel)
# was removed in v1.34.0 - see the NOTE next to the user-message collapse block
# in the JS section. Reading the flag is gone too; a leftover question_minimize=
# line in an old ui.conf is simply ignored.

# Read user-message collapse height in px (default: 175, ~8 lines; native is 60).
# Used BOTH as the displayed max-height (CSS) and as the overflow-decision
# threshold (bundle patch below) - keeping the two aligned is what prevents the
# "fade + Show more on a fully-visible message" glitch.
USER_MSG_MAX_H="175"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^user_msg_max_height=' "$CONF_FILE" | cut -d= -f2- | tr -cd '0-9')"
  [ -n "$val" ] && USER_MSG_MAX_H="$val"
fi

# Read user-message minimize flag (default: true). Adds a hover "minimize"
# button on every user message that folds it to a single line; hovering the
# folded line shows "expand" to restore.
USER_MSG_MINIMIZE="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^user_msg_minimize=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && USER_MSG_MINIMIZE="$val"
fi

# NOTE: the show_message_time flag (our clock under every message) was removed
# in v1.35.0 - see the NOTE where the time-stamp block used to sit in the JS
# section. A leftover show_message_time= line in an old ui.conf is ignored.

# Read composer-autofocus flag (default: true). Gives the keyboard to the
# prompt box when a new chat opens, which the extension stopped doing reliably.
# See the JS block for the full why.
COMPOSER_AUTOFOCUS="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^composer_autofocus=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && COMPOSER_AUTOFOCUS="$val"
fi

# Read arrow-key history guard flag (default: true). The prompt box recalls
# earlier prompts terminal-style on ArrowUp, replacing whatever is in the box;
# with this on, history can only be entered from an EMPTY box. See the JS block.
HISTORY_ONLY_WHEN_EMPTY="true"
if [ -f "$CONF_FILE" ]; then
  val="$(grep '^history_only_when_empty=' "$CONF_FILE" | cut -d= -f2-)"
  [ -n "$val" ] && HISTORY_ONLY_WHEN_EMPTY="$val"
fi

# ── Signature for the fast path ───────────────────────────────────────
# Short hash of THIS script + the ui.conf values that affect output. It is
# written as a marker line into each patched file; if the marker is already
# present, the per-extension loop skips the whole rebuild (see "Fast path").
# Any edit to the script or the config changes the hash, which invalidates
# the marker and forces a one-time re-patch. Falls back to "always rebuild"
# if md5sum is unavailable.
UI_SIG=""
if command -v md5sum >/dev/null 2>&1; then
  UI_SIG="$(md5sum "${BASH_SOURCE[0]}" 2>/dev/null | cut -c1-10)-$(printf '%s|%s|%s|%s|%s|%s|%s|%s|%s' "$BORDER_COLOR" "$SHOW_CONTEXT_WINDOW" "$RATE_LIMIT_DIAG" "$CODE_BLOCK_MAX_WIDTH" "$USER_MSG_MAX_H" "$USER_MSG_MINIMIZE" "$COMPOSER_AUTOFOCUS" "$HIDE_USAGE_WARNING" "$HISTORY_ONLY_WHEN_EMPTY" | md5sum 2>/dev/null | cut -c1-6)"
fi
UI_MARKER="Claude UI Extras sig:$UI_SIG"

# ── Cross-package patch lock ─────────────────────────────────────────────
# The UI pack and the Hebrew RTL pack are BOTH SessionStart hooks, they fire
# at the same instant, and they patch the SAME index.js / index.css. Each one
# strips only its own marker block and appends its own, so two concurrent runs
# are a textbook lost update: both read the file, both build their temp from
# that same snapshot, and whoever mv-s last silently drops the other pack.
# That is the long-standing "one pack loaded, the other did not, reload a few
# times until both stick" symptom. One lock shared by both scripts serialises
# them. mkdir is the primitive because it is atomic, and HOME is the one path
# both scripts agree on wherever each happens to be installed.
#
# Fails OPEN. If the lock cannot be taken inside the ceiling we patch anyway -
# a SessionStart hook must never hold up the session. Worst case is the old
# behaviour, never worse than it.
PATCH_LOCK="$HOME/.claude/.cc-webview-patch.lock"
LOCK_HELD=false
mkdir -p "$HOME/.claude" 2>/dev/null
_lock_try=0
while [ "$_lock_try" -lt 50 ]; do          # 50 x 0.2s = 10s ceiling
  if mkdir "$PATCH_LOCK" 2>/dev/null; then LOCK_HELD=true; break; fi
  # Break a lock orphaned by a killed run (older than 60s).
  _lock_age=$(( $(date +%s) - $(stat -c %Y "$PATCH_LOCK" 2>/dev/null || date +%s) ))
  if [ "$_lock_age" -gt 60 ]; then rm -rf "$PATCH_LOCK" 2>/dev/null; continue; fi
  sleep 0.2
  _lock_try=$((_lock_try+1))
done
[ "$LOCK_HELD" = true ] && trap 'rm -rf "$PATCH_LOCK" 2>/dev/null' EXIT

FOUND=false
# Scan every host that keeps its own copy of the extension:
#   .vscode           stable, local install
#   .vscode-insiders  Insiders build
#   .vscode-server    Remote SSH / Codespaces / Dev Containers
#   .cursor           Cursor
#   .antigravity      Antigravity
# Each root is optional - the [ -f "$css" ] guard below skips whatever is not
# there, so a single-host machine is unaffected. The fork roots are best
# effort: they are not tested here, they just stop a fork user from silently
# getting one pack and not the other.
for dir in "$HOME"/.vscode{,-insiders,-server}/extensions/anthropic.claude-code-*/webview \
           "$HOME"/{.cursor,.antigravity}/extensions/anthropic.claude-code-*/webview; do
  css="$dir/index.css"
  js="$dir/index.js"
  [ -f "$css" ] || continue
  # The extension ships a second stylesheet, newLook.css, and loads it INSTEAD
  # of index.css while its "New Look" setting is on (one or the other, never
  # both). Patch every stylesheet that is there, so a window picks up the patch
  # whichever look it loads. Builds without newLook.css only have index.css.
  css_files=("$css")
  [ -f "$dir/newLook.css" ] && css_files+=("$dir/newLook.css")
  FOUND=true

  # ── Fast path ────────────────────────────────────────────────────────
  # If both files already carry the current signature marker, there is
  # nothing to do. Skip WITHOUT building the 4.8MB temp + ~5 sed passes
  # (~6s of wall-clock per session, far worse cold after sleep). A blocking
  # SessionStart hook is the #1 cause of the extension's "Subprocess
  # initialization did not complete within 60000ms" timeout, so a
  # near-instant no-op here matters: two greps (~0.05s) replace the whole
  # rebuild.
  _css_current=true
  for _c in "${css_files[@]}"; do
    grep -qF "$UI_MARKER" "$_c" 2>/dev/null || { _css_current=false; break; }
  done
  if [ -n "$UI_SIG" ] && [ "$_css_current" = true ] \
       && { [ ! -f "$js" ] || grep -qF "$UI_MARKER" "$js" 2>/dev/null; }; then
    echo "CLAUDE_UI_OK (already current): $dir"
    continue
  fi

  CHANGED=false


  # ── CSS ──────────────────────────────────────────────────────────────
  # Build the desired file in a SAME-DIR temp, then atomically swap it in
  # ONLY if it differs from what's already on disk. Two reasons:
  #   (a) no "unpatched window" — the old code did `strip in place` then
  #       `append`, leaving a brief moment where the file had no patch. If
  #       the webview read during that gap it loaded raw, unstyled UI.
  #   (b) a no-op resume is now truly no-op — when the file is already
  #       current we DON'T rewrite it at all. So a Reload after sleep loads
  #       the already-patched file instead of racing this hook's rewrite.
  # The SAME block goes into every stylesheet (index.css and newLook.css). The
  # rules for the new look are scoped to body[data-look=new], which the
  # extension sets only when that look is on, so they stay inert in index.css.
  for css in "${css_files[@]}"; do
  csstmp="$css.uiextras.tmp.$$"
  sed '/\/\* Claude UI Extras Patch Start \*\//,/\/\* Claude UI Extras Patch End \*\//d' "$css" > "$csstmp"
  # Trim trailing blank lines so the rebuild is byte-deterministic. Without
  # this, the heredoc's leading blank line stacks one extra newline per run,
  # and the cmp-skip below would never converge (file grows 1 byte/run).
  sed -i -e :a -e '/^[[:space:]]*$/{$d;N;ba}' "$csstmp"

  # NOTE: the v1.27.0 settings-switch colour (two trackOn_ rules) was removed in
  # v1.38.0. The extension fixed it upstream: --app-accent-color, which paints
  # the ON track, now resolves to --app-button-background (the theme's button
  # colour) instead of the near-black --vscode-inputOption-activeBorder - the
  # very token our rule switched to, so the rule had stopped changing anything.
  # Verified in 2.1.309. The rules are kept in git history (tag v1.37.0 and
  # earlier) in case the token ever regresses.
  # NOTE: the v1.21.0/v1.24.0 harness-message rules (cc-harness-msg: no border,
  # dimmed, not sticky, no Rewind bar) were removed in v1.38.0 together with the
  # tagging in the collapse scan. The webview now parses task notifications,
  # wrapped system notices and slash-command output into their own content types
  # (Z3: taskNotification / wrappedNotice / slashCommandResult) and renders them
  # as a quiet row or not at all - never through the prompt bubble - so the tag
  # never matched anything. Verified in 2.1.309 and live on 2.1.310 (a
  # background-task notification rendered nothing). Kept in git history.
  cat >> "$csstmp" << CSSPATCH

$CSS_START
/* $UI_MARKER */
[class*="userMessage_"]{border:2px solid $BORDER_COLOR !important;}
[class*="sessionItem_"]{height:auto !important;min-height:28px !important;align-items:flex-start !important;padding-top:4px !important;padding-bottom:4px !important;}
[class*="sessionName_"]{white-space:normal !important;display:-webkit-box !important;-webkit-line-clamp:3 !important;-webkit-box-orient:vertical !important;overflow:hidden !important;}
[class*="userMessage_"] [class*="content_"][class*="collapsed_"]{max-height:${USER_MSG_MAX_H}px !important;}
/* Cap code/copy blocks to a configurable width (default 50%) + soft-wrap: visual wrap only (copy stays one logical line per paragraph), no horizontal scroll, box doesn't span the full chat. Cap the <pre> but keep the WRAPPER full width, so hovering anywhere across the full row still reveals the copy button (the hover lives on the wrapper). Position the button at the block's right edge via calc(100% - width) so it tracks the cap instead of sitting at the window edge. padding-top reserves a strip so the button doesn't cover the first line. Border matches the user-message border ($BORDER_COLOR). Wrapper/button classes are hashed per build, so match by prefix. */
[class*="codeBlockWrapper_"] pre{white-space:pre-wrap !important;overflow-wrap:anywhere !important;overflow-x:visible !important;padding-top:36px !important;max-width:$CODE_BLOCK_MAX_WIDTH !important;}
[class*="codeBlockWrapper_"] code{white-space:pre-wrap !important;overflow-wrap:anywhere !important;}
[class*="codeBlockWrapper_"] [class*="copyButton_"]{right:calc(100% - $CODE_BLOCK_MAX_WIDTH + 20px) !important;border:2px solid $BORDER_COLOR !important;}
/* User-message "Collapse": hovering any multi-line user message reveals a "Collapse" button (styled and anchored like the native Show more - the button lives INSIDE the position:relative expandableContainer so both share the same bottom anchor). Click folds THAT message to a single clipped line via the cc-msg-min class on its userMessage box - per-message, like the native Show more/less; Alt+click applies to ALL prompts at once. React re-renders wipe DOM classes, so the fold state lives in a JS-side set keyed by a hash of the message text and the 300ms scan re-applies the class (see the JS block). While folded we hide the native gradient + Show more/less + attachments. The fold rule doubles an attribute selector to reach specificity (0,4,0): with a single one it ties/loses to our own 175px collapsed rule above (0,3,0) - both !important - and collapsed messages then refuse to fold (the v1.18.0-dev bug). When the native Show more (collapsed) or Show less (expanded) occupies the corner, our button shifts left of it via :has(); otherwise it takes the corner. Sub-part classes are hashed per build, matched by prefix. */
.cc-msg-minbtn{display:none;position:absolute;bottom:0;right:0;margin:4px;padding:8px;border:none;border-radius:4px;cursor:pointer;font-size:.85em;align-items:center;color:var(--app-menu-background);background-color:var(--app-menu-foreground);opacity:.9;z-index:5;white-space:nowrap;}
.cc-msg-minbtn:hover{opacity:1;transform:scale(1.05);}
[class*="userMessage_"]:hover .cc-msg-minbtn{display:flex;}
[class*="userMessage_"]:has([class*="content_"][class*="collapsed_"]) .cc-msg-minbtn,[class*="userMessage_"]:has([class*="collapseButton_"]) .cc-msg-minbtn{right:88px;}
[class*="userMessage_"].cc-msg-min .cc-msg-minbtn{right:0 !important;padding:2px 8px;margin:1px 4px;}  /* folded box is one line (~20px); slim the button so it fits inside instead of bleeding over the border */
[class*="userMessage_"].cc-msg-min [class*="content_"][class*="content_"]{max-height:1.5em !important;overflow:hidden !important;}
[class*="userMessage_"].cc-msg-min [class*="truncationGradient_"],[class*="userMessage_"].cc-msg-min [class*="buttonContainer_"],[class*="userMessage_"].cc-msg-min [class*="userMessageAttachments_"]{display:none !important;}
/* Native RTL quirk fix: Show less is an in-flow flex child (justify-content:flex-end), so in RTL prose flex-end resolves to the LEFT corner while the absolute Show more sits right - the two buttons end up at opposite corners. Forcing LTR on the button row pins both to the right. */
[class*="userMessage_"] [class*="buttonContainer_"]{direction:ltr !important;}
/* Advisory usage-limit banner. The class is put on by the JS scan below, which is the whole point: the SAME banner component renders both the advisory warning and the hard "you've hit your limit" stop, and only the text tells them apart - so this cannot be a :has([class*="usageLink_"]) rule, which would swallow the hard stop too. The banner class is hashed per build and is shared with the settings-error and browser-connection banners, hence the .cc-usage-warn qualifier rather than a bare prefix match. */
[class*="banner_"].cc-usage-warn{display:none !important;}
/* ── New look (newLook.css) ── Scoped to body[data-look=new]: the extension sets that attribute only while its New Look setting is on, so none of this touches the classic look. */
/* Edge to edge, like the classic look. The new look caps the chat column at --app-column (960px) and every paragraph, list and summary at --app-measure (54 characters), so text wrapped at about two thirds of a wide panel. */
body[data-look=new]{--app-column:100vw;--app-measure:100vw;}
/* ...with the classic side room around the conversation: 20px on each side (the classic stylesheet's value). Once the column cap is gone, the new look falls back to 16px on the left and 6px on the right, where it nets out the scrollbar. */
body[data-look=new] [class*="chatContainer_"]>[class*="stickyMode_"]{--chat-margin:20px;padding-left:20px;padding-right:20px;}
/* ...but the prompt box keeps the classic size: at most 680px wide, centered (the classic stylesheet's own value). The column override above would stretch it edge to edge. */
body[data-look=new] [class*="chatContainer_"]>[class*="inputContainer_"]{max-width:680px;margin-left:auto;margin-right:auto;}
/* Time stamps on every prompt and every reply. The new look keeps them in the page at opacity 0 until the pointer is over the message, except on the newest reply. Only the resting state is forced: under the pointer the extension moves the stamp of a pinned prompt around and hides it on purpose while the prompt is open. */
body[data-look=new] [class*="userMessageContainer_"]:not(:hover):not(:focus-within)>[data-message-stamp],body[data-look=new] [data-reply-stamp]{opacity:1 !important;}
/* With the reply time always shown, keep its room in the row of reply buttons (copy, bookmark) at all times. The extension only reserves it under the pointer, so the buttons slid sideways on hover. */
body[data-look=new] [class*="timelineMessage_"]>[data-reply-stamp]~[class*="assistantActions_"]{padding-right:var(--time-room) !important;}
/* Code / copy blocks. The new look draws the frame and the dark well on the wrapper, not on the pre, so capping the pre (as for the classic look) left a full-width frame around a half-width block, with the copy button stranded in the middle. Cap the wrapper instead and put the button back in its corner. The new look has its own header row for the button, so the classic 36px strip above the code goes; the right padding keeps a wrapped first line from running under the button. */
body[data-look=new] [class*="codeBlockWrapper_"]{max-width:$CODE_BLOCK_MAX_WIDTH !important;}
body[data-look=new] [class*="codeBlockWrapper_"] pre{max-width:none !important;padding-top:calc(8px + var(--head-height,0px)) !important;}
body[data-look=new] [class*="codeBlockWrapper_"] pre>code{padding-right:28px !important;}
body[data-look=new] [class*="codeBlockWrapper_"] [class*="copyButton_"]{right:5px !important;}
/* In a reply the copy button is not absolute: it sits in the block's grid, position:relative, placed in the corner by the grid itself. Any right offset there pushes it 5px off its spot at rest, and the extension switches its positioning under the pointer, so it jumped sideways on hover. No offset here. */
body[data-look=new] [class*="timelineMessage_"]>[class*="root_"] [class*="codeBlockWrapper_"]>[class*="copyButton_"]{right:auto !important;}
/* Collapse / Expand: the same look as the native Show more / Show less of the new look (the prompt card fill, a thin inner outline, small type, the extension's caret: up to collapse, down to expand), and when those are there, in their row on their left (placed by the JS block). The values are the extension's own for those buttons. A folded prompt is one line high, so the button slims down there. */
body[data-look=new] .cc-msg-minbtn{min-height:max(24px,var(--vscode-chat-font-size,13px)*1.5 + 3px);margin:0 4px -3px 0;padding:0 4px 0 7px;gap:2px;border-radius:var(--corner-radius-medium);background-color:var(--app-input-background);box-shadow:inset 0 0 0 1px var(--app-fill-border);color:var(--app-primary-foreground);font-size:var(--app-font-size-meta);font-weight:400;opacity:1;transition:none;}
body[data-look=new] .cc-msg-minbtn:hover{background-image:linear-gradient(var(--app-fill-hover) 0 0);color:var(--app-ink-strong);transform:none;opacity:1;}
body[data-look=new] .cc-msg-minbtn>svg{margin-inline:1px;rotate:-90deg;}
body[data-look=new] .cc-msg-minbtn.cc-msg-minbtn-on>svg{rotate:90deg;}
body[data-look=new] [class*="buttonContainer_"]>.cc-msg-minbtn{position:static;pointer-events:auto;}
body[data-look=new] [class*="userMessage_"].cc-msg-min .cc-msg-minbtn{min-height:0;padding:0 4px 0 7px;margin:0 4px;}
/* Outside that row the button sits in the card's right corner, where the extension keeps its own Fork or rewind arrow (about 24px wide, shown on hover). On a short or folded prompt the two met and the arrow covered the label, so step left of it. */
body[data-look=new] [class*="expandableContainer_"]>.cc-msg-minbtn{right:22px !important;}
/* A folded prompt keeps its Expand where its Collapse was (set by the JS block), and its one line stops short of it, so a right-to-left line does not start under the button. */
body[data-look=new] [class*="userMessage_"].cc-msg-min [class*="content_"][class*="content_"]{padding-right:var(--cc-fold-room,0px) !important;}
/* Long prompts keep the collapsed height from ui.conf (user_msg_max_height), rounded down to whole lines. The new look cuts them to 3 lines in the conversation (an !important rule that outranks the classic one above) and to 2 lines in the copy pinned at the top. */
body[data-look=new] [class*="userMessage_"] [class*="content_"][class*="collapsed_"]{max-height:round(down,${USER_MSG_MAX_H}px,1lh) !important;}
body[data-look=new] [class*="collapsed_"] [data-prompt-words]{display:block !important;-webkit-line-clamp:unset !important;line-clamp:none !important;max-height:none !important;}
body[data-look=new] [data-pinned-line] [data-clamp]{display:block;-webkit-line-clamp:unset;line-clamp:none;max-height:round(down,${USER_MSG_MAX_H}px,1lh);}
/* The frame also on the one-line copy of the prompt that stays pinned at the top while its reply scrolls. */
body[data-look=new] [class*="userMessageContainer_"]>[data-pinned-line]{border:2px solid $BORDER_COLOR !important;}
/* A prompt sent while Claude is still working waits in the queue, and the new look draws it with a thin dashed grey edge until it runs (the extension's own values below). Our colored frame covered that state, so a waiting prompt keeps the dashed edge, and the frame comes back once the prompt runs. The queue state lives on the outer message row: no data-transcript-message yet, and no data-ran. The inner container carries neither attribute either, so the rule names the outer row by its message_ class. */
body[data-look=new] :is([class^="message_"],[class*=" message_"])[class*="userMessageContainer_"]:not([data-transcript-message]):not([data-ran]) [class*="userMessage_"]{border:1px dashed color-mix(in srgb,var(--app-control-border) 70%,transparent) !important;}
$CSS_END
CSSPATCH
  if cmp -s "$csstmp" "$css"; then
    rm -f "$csstmp"
  else
    mv -f "$csstmp" "$css"
    CHANGED=true
  fi
  done

  # ── JS ───────────────────────────────────────────────────────────────
  if [ -f "$js" ]; then
    jstmp="$js.uiextras.tmp.$$"
    sed -e '/\/\* Claude UI Extras Shim Start \*\//,/\/\* Claude UI Extras Shim End \*\//d' \
        -e '/\/\* Claude UI Extras JS Start \*\//,/\/\* Claude UI Extras JS End \*\//d' "$js" > "$jstmp"
    # Trim trailing blank lines (see CSS note above) for a deterministic rebuild.
    sed -i -e :a -e '/^[[:space:]]*$/{$d;N;ba}' "$jstmp"

    # ── Align the collapse DECISION with the displayed height ──────────
    # The user-message expandable component receives maxHeight:60 (px) and uses
    # it BOTH as the inline display cap AND as the "is overflowing?" threshold
    # (scrollHeight > maxHeight -> collapsed class + fade gradient + Show more).
    # Our CSS only overrides the DISPLAY cap, so every message between 60px and
    # the CSS cap rendered fully yet still wore a pointless fade + Show more.
    # Patch the call sites to read our runtime global, with the conf value baked
    # in as the fallback for renders that happen before our appended block runs.
    # Two shapes, because the prop order is not ours to rely on: older bundles
    # passed it last (",maxHeight:60}", one call site), newer ones pass it first
    # ("F(<comp>,{maxHeight:60,children:...", two call sites - regular prompts
    # and slash-command prompts, both inside the userMessage box). The first
    # shape silently stopped matching when the order flipped, and the fade came
    # back on every message taller than about 3 lines. maxHeight:60 appears
    # nowhere else in the bundle.
    # Idempotent: the patched text contains neither shape any more. If a future
    # bundle changes the literal again, the sed no-ops and behavior falls back
    # to the display-only override (CSS) - degraded but never broken.
    sed -i -E 's@\(([A-Za-z_$][A-Za-z0-9_$]*),\{maxHeight:60,@(\1,{maxHeight:window.__ccUserMsgMaxH||'"$USER_MSG_MAX_H"',@g; s@,maxHeight:60\}@,maxHeight:window.__ccUserMsgMaxH||'"$USER_MSG_MAX_H"'}@g' "$jstmp"

    # ── New look: the same collapse decision ────────────────────────────
    # In the new look the expandable prompt does not compare scrollHeight with
    # maxHeight at all: it counts lines (blank lines included) and collapses
    # anything over 4.5 lines (5.5 with code blocks), ending
    # "return p>4.5||p+<codeblocks>.length*<k>/<lineHeight>>5.5}". So a prompt
    # that fit the conf'd height still wore Show more. Derive the line count
    # from the same height instead: whole lines that fit, plus the same half
    # line of slack. Identifiers matched generically; idempotent (the patched
    # text no longer has the literals); if the shape changes, the sed no-ops
    # and the new look keeps its own threshold.
    sed -i -E 's@return ([A-Za-z_$][A-Za-z0-9_$]*)>4\.5\|\|\1\+([A-Za-z_$][A-Za-z0-9_$]*)\.length\*([A-Za-z_$][A-Za-z0-9_$]*)/([A-Za-z_$][A-Za-z0-9_$]*)>5\.5\}@return \1>Math.floor((window.__ccUserMsgMaxH||'"$USER_MSG_MAX_H"')/\4)+.5||\1+\2.length*\3/\4>Math.floor((window.__ccUserMsgMaxH||'"$USER_MSG_MAX_H"')/\4)+1.5}@' "$jstmp"

    # ── Copy Link -> absolute path ──────────────────────────────────────
    # The link context menu's "Copy Link" writes the RAW href to the clipboard.
    # For relative file links (the only kind that both renders and opens) that
    # is a workspace-relative path - useless outside VSCode (File Explorer,
    # terminal). Patch the one handler (unique shape in the bundle: a no-arg
    # function whose whole body is writeText(<id>),<id>() - verified single
    # match on 2.1.175) to route through window.__ccResolveHref (defined in the
    # appended block below), which expands relative hrefs against the session
    # cwd into an absolute backslash path. Identifiers are matched generically
    # so minifier renames don't break it; if the shape ever changes the sed
    # no-ops and Copy Link falls back to native (degraded, never broken).
    # Idempotent: the patched body starts writeText(window. which no longer
    # matches the <id>),<id>() shape.
    sed -i -E 's@function ([A-Za-z_$][A-Za-z0-9_$]*)\(\)\{navigator\.clipboard\.writeText\(([A-Za-z_$][A-Za-z0-9_$]*)\),([A-Za-z_$][A-Za-z0-9_$]*)\(\)\}@function \1(){navigator.clipboard.writeText(window.__ccResolveHref?window.__ccResolveHref(\2):\2),\3()}@' "$jstmp"

    cat >> "$jstmp" << 'JSPATCH'

/* Claude UI Extras JS Start */
/* __UI_SIG__ */
;(function(){
  var BORDER_COLOR='__BORDER_COLOR__';
  var BORDER_KEY='claude-ui-extras-border';
  var navIdx=-1;
  var UI_VERSION='__UI_VERSION__';

  /* Billing badge + cost display.
     Source: get_claude_state_response (once on load) → account type
             result io_message (after each response)  → total_cost_usd
             rate_limit_event                         → isUsingOverage (SUB only) */
  var billingLabel='…';
  var isApiMode=false;
  var lastTotalCost=0;       /* last known cumulative session cost */
  var overageBaseline=null;  /* cost at moment overage started; null = not in overage */

  /* get_claude_state_response — determines API vs SUB per window.
     API mode: show "API" badge + $ cost. SUB mode: hide billing badge entirely
     (most users are on SUB — the label is noise); cost badge stays hidden unless overage. */
  window.addEventListener('message',function(e){
    var d=e.data;
    if(!d||d.type!=='from-extension')return;
    var resp=d.message&&d.message.response;
    if(!resp||resp.type!=='get_claude_state_response')return;
    var acct=resp.config&&resp.config.account;
    isApiMode=(acct&&acct.tokenSource==='apiKeyHelper')||false;
    billingLabel=isApiMode?'API':'';
    var b=document.getElementById('claude-ui-billing-badge');
    if(b){
      if(isApiMode){
        b.textContent='API';
        b.style.color='#e8a84f';
        b.style.borderColor='#e8a84f';
        b.style.display='inline-flex';
      } else {
        b.style.display='none';
      }
    }
    /* Show cost badge for API mode, or if SUB with active overage */
    var c=document.getElementById('claude-ui-cost-badge');
    if(c)c.style.display=(isApiMode||overageBaseline!==null)?'inline-flex':'none';
  });

  /* rate_limit_event — detects Extra Usage start/end (SUB mode only).
     v2.1.118+ schema: `status` ("allowed"/"rejected"/…) + `rateLimitType` with
     new `overage` value. The old `utilization>=1` check stopped firing.
     Triggers: either explicit `overage` type, OR `five_hour` + `rejected`.
     DIAG flag: __RATE_LIMIT_DIAG__ — console.logs every event until we confirm the new schema live, then flip off. */
  var RATE_LIMIT_DIAG=__RATE_LIMIT_DIAG__;
  window.addEventListener('message',function(e){
    var d=e.data;
    if(!d||d.type!=='from-extension')return;
    var msg=d.message;
    if(!msg||msg.type!=='io_message')return;
    var m=msg.message;
    if(!m||m.type!=='rate_limit_event')return;
    var info=m.rate_limit_info;
    if(RATE_LIMIT_DIAG)console.log('[claude-ui-extras] rate_limit_event',JSON.stringify(info));
    if(!info||isApiMode)return;
    var c=document.getElementById('claude-ui-cost-badge');
    var inOverage=info.rateLimitType==='overage'||
                  (info.rateLimitType==='five_hour'&&info.status==='rejected');
    if(inOverage&&overageBaseline===null){
      /* Entered overage — capture baseline and show extra cost badge */
      overageBaseline=lastTotalCost;
      if(c){c.style.display='inline-flex';c.style.color='#e05c5c';c.style.borderColor='#e05c5c';c.textContent='extra $0.000';}
    } else if(info.status==='allowed'&&overageBaseline!==null){
      /* Window reset — clear overage */
      overageBaseline=null;
      if(c)c.style.display='none';
    }
  });

  /* result io_message — fired after every response, contains cumulative session cost */
  window.addEventListener('message',function(e){
    var d=e.data;
    if(!d||d.type!=='from-extension')return;
    var msg=d.message;
    if(!msg||msg.type!=='io_message')return;
    var m=msg.message;
    if(!m||m.type!=='result'||typeof m.total_cost_usd!=='number')return;
    lastTotalCost=m.total_cost_usd;
    var c=document.getElementById('claude-ui-cost-badge');
    if(!c)return;
    if(isApiMode){
      c.textContent='$'+m.total_cost_usd.toFixed(3);
    } else if(overageBaseline!==null){
      c.textContent='extra $'+(m.total_cost_usd-overageBaseline).toFixed(3);
    }
  });

  /* Context window badge — per-chat, independent of cost.
     Model captured from assistant io_messages; token usage from result io_message. */
  var SHOW_CONTEXT='__SHOW_CONTEXT_WINDOW__'==='true';
  var currentModel='';

  function fmtTokens(n){
    if(n>=1000000)return (n/1000000).toFixed(1)+'M';
    if(n>=1000)return (n/1000).toFixed(1)+'k';
    return String(n);
  }
  function fmtCap(n){
    if(n>=1000000)return (n/1000000).toFixed(1)+'M';
    return (n/1000)+'k';
  }

  /* Assistant io_message — fired ONCE per API call. message.usage = that call's actual
     context size. Direct display (no max tracking) — assistant usage is accurate and grows
     monotonically as the conversation grows. Duplicate events (streaming partial + final)
     are filtered by comparing against the last displayed value.
     Sub-agent calls (parent_tool_use_id set) are skipped: their usage is the sub-agent's
     own context, not this chat's, and it made the badge jump while one ran.
     The cap is the model's REAL context window, read from the result io_message
     (modelUsage[<model>].contextWindow - the figure the extension's own indicator uses).
     The name-based guess only covers the first turn of a chat, before any result. */
  if(SHOW_CONTEXT){
    var lastCtxRaw=-1;
    var winByModel={};   /* model id without [..] suffix -> context window */
    function normModel(s){return String(s||'').toLowerCase().replace(/\[[^\]]*\]$/,'');}
    function capFor(model,raw){
      var w=winByModel[normModel(model)];
      if(w)return w;
      /* Fallback guess: Opus/Fable are 1M; a [1m] tag is 1M; usage >200K = 1M */
      return (/opus|fable/i.test(model)||/\[1m\]/i.test(model)||raw>200000)?1000000:200000;
    }
    function renderCtx(){
      if(lastCtxRaw<0)return;
      var x=document.getElementById('claude-ui-context-badge');
      if(!x)return;
      var raw=lastCtxRaw, cap=capFor(currentModel,raw);
      var pct=Math.round(raw*100/cap);
      x.textContent=fmtTokens(raw)+' / '+fmtCap(cap)+' ('+pct+'%)';
      var col=pct>=50?'#f14c4c':pct>=40?'#e8ab3a':pct>=30?'#e8d24f':'#3dc9b0';
      x.style.color=col;
      x.style.borderColor=col;
    }
    window.addEventListener('message',function(e){
      var d=e.data;
      if(!d||d.type!=='from-extension')return;
      var msg=d.message;
      if(!msg||msg.type!=='io_message')return;
      var m=msg.message;
      if(!m)return;
      if(m.type==='result'&&m.modelUsage){
        for(var k in m.modelUsage){
          var mu=m.modelUsage[k], w=mu&&mu.contextWindow;
          if(w>0){
            winByModel[normModel(k)]=w;
            if(mu.canonicalModel)winByModel[normModel(mu.canonicalModel)]=w;
          }
        }
        renderCtx();
        return;
      }
      if(m.type!=='assistant'||m.parent_tool_use_id)return;
      var aMsg=m.message;
      if(!aMsg||!aMsg.usage)return;
      if(aMsg.model)currentModel=aMsg.model;
      var u=aMsg.usage;
      /* Exclude output_tokens — they're not in the current window yet, they roll into the
         NEXT call's cache_read. Including them double-counts between turns. */
      var raw=(u.input_tokens||0)+(u.cache_read_input_tokens||0)+(u.cache_creation_input_tokens||0);
      if(raw===0)return;
      if(raw===lastCtxRaw)return; /* dedupe identical streaming events */
      lastCtxRaw=raw;
      renderCtx();
    });
  }

  /* Hover tooltip on the context badge: how much is left before auto-compact.
     The point where Claude Code compacts is not the model's full window - it is
     the window minus the autocompact buffer, and an autoCompactWindow setting
     moves it. The CLI's own get_context_usage answer already carries it: its
     "Free space" category is exactly what is left until auto-compact, and
     rawMaxTokens minus the "Autocompact buffer" category is where it fires.
     Fetched on hover (throttled), not per turn, so it costs nothing unless
     someone looks. */
  var ctxTipAt=0;
  function refreshCtxTip(el){
    if(Date.now()-ctxTipAt<5000)return;
    ctxTipAt=Date.now();
    fetchContextUsage(function(u){
      var t='Context window usage (per-chat)';
      if(u&&u.categories){
        var free=null, buf=null;
        u.categories.forEach(function(c){
          if(c.name==='Free space')free=c.tokens;
          else if(c.name==='Autocompact buffer')buf=c.tokens;
        });
        if(free!=null&&buf!=null&&u.rawMaxTokens)t+='\n'+fmtTokens(free)+' left until auto-compact (at '+fmtTokens(u.rawMaxTokens-buf)+')';
        else if(free!=null)t+='\n'+fmtTokens(free)+' free';
      }
      el.title=t+'\nRight-click: full breakdown';
    });
  }


  function getBorder(){ return localStorage.getItem(BORDER_KEY)!=='false'; }
  function setBorder(on){ localStorage.setItem(BORDER_KEY,String(on)); applyBorder(); }

  function applyBorder(){
    var ID='claude-ui-extras-border-style';
    var el=document.getElementById(ID);
    if(!getBorder()){
      if(!el){el=document.createElement('style');el.id=ID;document.head.appendChild(el);}
      el.textContent='[class*="userMessage_"]{border:none !important;}';
    } else { if(el)el.remove(); }
  }

  function navigate(dir){
    var msgs=Array.from(document.querySelectorAll('[class*="message_"][class*="userMessageContainer_"]'));
    if(!msgs.length)return;
    if(navIdx<0||navIdx>=msgs.length) navIdx=dir===-1?msgs.length-1:0;
    else { navIdx+=dir; if(navIdx<0)navIdx=0; if(navIdx>=msgs.length)navIdx=msgs.length-1; }
    var t=msgs[navIdx];
    t.scrollIntoView({behavior:'smooth',block:'center'});
    t.classList.remove('claude-ui-highlight');
    void t.offsetWidth;
    t.classList.add('claude-ui-highlight');
    t.addEventListener('animationend',function(){t.classList.remove('claude-ui-highlight');},{once:true});
  }

  /* Shared "UI Extras vX.Y.Z" line. withSep adds a top separator (used when it
     sits under the border toggle); standalone in the context-badge popup.
     If the Hebrew RTL pack is installed it publishes its version to a window
     global (cross-pack handshake, read lazily here at click time) - append it
     so one right-click answers "what is running" for both packs. */
  function versionLineEl(withSep){
    var v=document.createElement('div');
    var vt='UI Extras v'+UI_VERSION;
    try{if(window.__ccRtlVersion)vt+=' | Hebrew RTL v'+window.__ccRtlVersion;}catch(e){}
    v.textContent=vt;
    v.style.cssText=(withSep?'border-top:1px solid var(--vscode-menu-separatorBackground,#454545);padding-top:6px;':'')+'opacity:0.6;font-size:11px;white-space:nowrap;cursor:default;';
    return v;
  }

  /* ── Context-usage breakdown (right-click the context badge) ──
     Fires the same get_context_usage RPC the native /context panel uses, through
     the vscode-api handle + channelId captured by the top-of-bundle shim. Degrades
     gracefully to just the version line (with a reason) if the data isn't reachable. */
  var CTX_PALETTE=['#e8a84f','#4f9cf2','#4fc97a','#e8d24f','#b07ff2','#f2674f','#4fd2e8','#e85fb0','#9ad14f','#b58a6a'];

  /* Render a raw model id (claude-opus-4-8[1m]) into a friendly name (Opus 4.8 (1M context)).
     The picker's marketing labels live in the CLI, not the webview, so we format the id
     ourselves - version-resilient, with graceful fallback to the raw id on no match. */
  function prettyModel(id){
    if(!id)return '';
    var s=String(id), is1m=/\[1m\]/i.test(s), base=s.replace(/\[1m\]/i,'');
    var m=base.match(/(opus|sonnet|haiku|fable)-(\d+)(?:-(\d+))?/i), name;
    if(m){var fam=m[1].charAt(0).toUpperCase()+m[1].slice(1).toLowerCase();name=fam+' '+m[2]+(m[3]?'.'+m[3]:'');}
    else{name=base.replace(/^claude-/,'');}
    return name+(is1m?' (1M context)':'');
  }

  function fetchContextUsage(cb){
    var api=window.__ccVscodeApi, ch=window.__ccChannelId;
    if(!api){cb(null,'no-api');return;}
    if(ch==null){cb(null,'no-channel');return;}
    var id=Math.random().toString(36).slice(2), done=false;
    function onMsg(e){
      var d=e.data, m=(d&&d.type==='from-extension')?d.message:d;
      if(!m||m.requestId!==id)return;
      done=true; window.removeEventListener('message',onMsg);
      window.__ccDbgResp=m; /* for console inspection while developing */
      var rsp=m.response;
      if(rsp&&rsp.type==='error'){cb(null,'error');return;}
      cb(rsp&&rsp.usage?rsp.usage:null, (rsp&&rsp.error)?'error':null);
    }
    window.addEventListener('message',onMsg);
    setTimeout(function(){if(!done){window.removeEventListener('message',onMsg);cb(null,'timeout');}},5000);
    try{api.postMessage({type:'request',channelId:ch,requestId:id,request:{type:'get_context_usage'}});}
    catch(err){window.removeEventListener('message',onMsg);cb(null,'post-failed');}
  }

  function ctxRow(dotColor,name,tokensTxt,pctTxt){
    var row=document.createElement('div');
    row.style.cssText='display:flex;align-items:center;gap:8px;padding:1px 0;';
    var dot=document.createElement('span');
    dot.style.cssText='width:9px;height:9px;border-radius:2px;flex-shrink:0;'+(dotColor?('background:'+dotColor+';'):'background:transparent;border:1px solid #777;');
    var nm=document.createElement('span'); nm.textContent=name;
    nm.style.cssText='flex:1;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;';
    var tk=document.createElement('span'); tk.textContent=tokensTxt;
    tk.style.cssText='min-width:48px;text-align:right;opacity:0.9;';
    var pc=document.createElement('span'); pc.textContent=pctTxt||'';
    pc.style.cssText='min-width:50px;text-align:right;opacity:0.6;';
    row.appendChild(dot);row.appendChild(nm);row.appendChild(tk);row.appendChild(pc);
    return row;
  }

  function ctxSection(c,title,hint,items){
    if(!items||!items.length)return;
    var h=document.createElement('div');
    h.style.cssText='margin-top:8px;padding-top:6px;border-top:1px solid var(--vscode-menu-separatorBackground,#454545);font-size:10px;letter-spacing:0.04em;opacity:0.55;';
    h.textContent=title+(hint?('   '+hint):'');
    c.appendChild(h);
    items.forEach(function(it){ c.appendChild(ctxRow(null,it.name,fmtTokens(it.tokens),'')); });
  }

  function renderCtxBreakdown(c,u){
    c.textContent=''; c.style.opacity='1';
    var max=u.rawMaxTokens||1;
    var h1=document.createElement('div'); h1.textContent=prettyModel(u.model);
    h1.title=u.model||''; /* raw id on hover */
    h1.style.cssText='font-weight:700;margin-bottom:8px;';
    c.appendChild(h1);
    var cats=(u.categories||[]).filter(function(x){return x.tokens>0;});
    var nonFree=cats.filter(function(x){return x.name!=='Free space';});
    var bar=document.createElement('div');
    bar.style.cssText='display:flex;height:6px;border-radius:3px;overflow:hidden;margin-bottom:8px;background:#3a3a3a;';
    nonFree.forEach(function(x,i){
      var seg=document.createElement('div');
      seg.style.cssText='height:100%;width:'+(x.tokens/max*100)+'%;background:'+CTX_PALETTE[i%CTX_PALETTE.length]+';';
      seg.title=x.name+': '+fmtTokens(x.tokens);
      bar.appendChild(seg);
    });
    c.appendChild(bar);
    cats.forEach(function(x){
      var free=x.name==='Free space';
      var idx=nonFree.indexOf(x);
      var p=x.tokens*100/max;
      var ptxt=(p<0.1?'<0.1':p.toFixed(1))+'%';
      var nm=free?'Free space (until auto-compact)':x.name;
      c.appendChild(ctxRow(free?null:CTX_PALETTE[idx%CTX_PALETTE.length], nm, fmtTokens(x.tokens), ptxt));
    });
    var byTok=function(a,b){return (b.tokens||0)-(a.tokens||0);};
    if(u.memoryFiles&&u.memoryFiles.length){
      ctxSection(c,'MEMORY FILES','/memory', u.memoryFiles.slice().sort(byTok).slice(0,5).map(function(m){
        var pth=m.path||''; var base=pth.split(/[\\\/]/).pop()||pth;
        return {name:base, tokens:m.tokens};
      }));
    }
    if(u.agents&&u.agents.length){
      ctxSection(c,'CUSTOM AGENTS','/agents', u.agents.slice().sort(byTok).slice(0,5).map(function(a){
        return {name:a.name||a.id||a.path||'agent', tokens:a.tokens};
      }));
    }
  }

  /* Right-click on the context badge -> full context-usage breakdown (+ version). */
  function showVersionPopup(e){
    e.preventDefault(); e.stopPropagation();
    var ex=document.querySelector('.claude-ui-version-popup');
    if(ex){ex.remove();return;}
    var p=document.createElement('div');
    p.className='claude-ui-version-popup';
    var a=document.getElementById('claude-ui-context-badge');
    var r=a?a.getBoundingClientRect():{top:60,left:window.innerWidth-80};
    p.style.cssText='position:fixed;bottom:'+(window.innerHeight-r.top+6)+'px;left:'+r.left+'px;width:320px;max-height:72vh;overflow-y:auto;background:var(--vscode-menu-background,#2d2d2d);border:1px solid var(--vscode-menu-border,#454545);border-radius:8px;padding:10px 12px;z-index:9999;color:var(--vscode-foreground,#ccc);font-size:12px;box-shadow:0 6px 20px rgba(0,0,0,0.45);';
    var body=document.createElement('div');
    body.textContent='Loading context usage…';
    body.style.cssText='opacity:0.65;';
    p.appendChild(body);
    p.appendChild(versionLineEl(true));
    document.body.appendChild(p);
    function reposition(){
      var rr=p.getBoundingClientRect();
      if(rr.right>window.innerWidth-4)p.style.left=(window.innerWidth-rr.width-4)+'px';
      if(rr.left<4)p.style.left='4px';
    }
    reposition();
    setTimeout(function(){
      document.addEventListener('mousedown',function fn(ev){
        if(!p.contains(ev.target)){p.remove();document.removeEventListener('mousedown',fn,true);}
      },true);
    },0);
    fetchContextUsage(function(u,err){
      if(!document.body.contains(p))return;
      if(!u){
        body.style.opacity='0.65';
        body.textContent = err==='no-channel'
          ? 'Context breakdown unavailable - send a message first (no active request seen yet).'
          : 'Context breakdown unavailable ('+(err||'no data')+').';
        reposition(); return;
      }
      renderCtxBreakdown(body,u);
      reposition();
    });
  }

  function showToggle(e){
    e.preventDefault(); e.stopPropagation();
    var ex=document.querySelector('.claude-ui-border-popup');
    if(ex){ex.remove();return;}
    var p=document.createElement('div');
    p.className='claude-ui-border-popup';
    var nav=document.getElementById('claude-ui-nav');
    var navRect=nav?nav.getBoundingClientRect():{bottom:60,left:window.innerWidth-80};
    p.style.cssText='position:fixed;bottom:'+(window.innerHeight-navRect.top+6)+'px;left:'+navRect.left+'px;background:var(--vscode-menu-background,#2d2d2d);border:1px solid var(--vscode-menu-border,#454545);border-radius:6px;padding:6px 10px;display:flex;flex-direction:column;gap:6px;z-index:9999;font-size:12px;color:var(--vscode-foreground,#ccc);white-space:nowrap;';
    var on=getBorder();
    var row=document.createElement('div');
    row.style.cssText='display:flex;align-items:center;gap:8px;cursor:pointer;';
    var sw=document.createElement('span');
    sw.style.cssText='position:relative;display:inline-block;width:28px;height:16px;flex-shrink:0;';
    var track=document.createElement('span');
    track.style.cssText='position:absolute;inset:0;border-radius:8px;background:'+(on?BORDER_COLOR:'#555')+';transition:background 0.2s;';
    var thumb=document.createElement('span');
    thumb.style.cssText='position:absolute;top:2px;left:'+(on?'14px':'2px')+';width:12px;height:12px;border-radius:50%;background:#fff;transition:left 0.2s;';
    sw.appendChild(track); sw.appendChild(thumb);
    var lbl=document.createElement('span'); lbl.textContent='User message border';
    row.appendChild(sw); row.appendChild(lbl);
    p.appendChild(row);
    p.appendChild(versionLineEl(true));
    document.body.appendChild(p);
    row.addEventListener('click',function(ev){
      ev.preventDefault(); ev.stopPropagation();
      var v=!getBorder(); setBorder(v);
      track.style.background=v?BORDER_COLOR:'#555';
      thumb.style.left=v?'14px':'2px';
    });
    setTimeout(function(){
      document.addEventListener('mousedown',function fn(ev){
        if(!p.contains(ev.target)){p.remove();document.removeEventListener('mousedown',fn,true);}
      },true);
    },0);
  }

  function injectNav(){
    if(document.getElementById('claude-ui-nav'))return;
    var footer=document.querySelector('[class*="inputFooter_"]');
    if(!footer)return;
    var addBtn=footer.querySelector('[class*="addButtonContainer_"]');
    if(!addBtn)return;

    if(!document.getElementById('claude-ui-nav-style')){
      var st=document.createElement('style');
      st.id='claude-ui-nav-style';
      st.textContent=
        '@keyframes claude-ui-pulse{0%{outline:3px solid '+BORDER_COLOR+';outline-offset:2px;}100%{outline:3px solid transparent;outline-offset:6px;}}'+
        '.claude-ui-highlight{animation:claude-ui-pulse 0.6s ease-out;}'+
        '#claude-ui-nav{display:flex;align-items:center;gap:2px;margin-right:4px;}'+
        '#claude-ui-nav button{background:none;border:none;cursor:pointer;padding:4px;border-radius:4px;color:var(--vscode-foreground,#ccc);opacity:0.7;display:flex;align-items:center;}'+
        '#claude-ui-nav button:hover{opacity:1;background:var(--vscode-toolbar-hoverBackground,rgba(255,255,255,0.1));}'+
        '#claude-ui-nav button svg{width:14px;height:14px;}';
      document.head.appendChild(st);
    }

    var nav=document.createElement('div'); nav.id='claude-ui-nav';
    nav.addEventListener('mousedown',function(e){e.preventDefault();});

    var UP='<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 15.75l7.5-7.5 7.5 7.5"/></svg>';
    var DN='<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 8.25l-7.5 7.5-7.5-7.5"/></svg>';
    var END='<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 8.25l-7.5 7.5-7.5-7.5"/><line x1="4.5" y1="19.5" x2="19.5" y2="19.5" stroke-linecap="round"/></svg>';

    var up=document.createElement('button'); up.title='Previous message (↑)'; up.innerHTML=UP;
    up.addEventListener('click',function(e){e.preventDefault();e.stopPropagation();navigate(-1);});
    up.addEventListener('contextmenu',showToggle);

    var dn=document.createElement('button'); dn.title='Next message (↓)'; dn.innerHTML=DN;
    dn.addEventListener('click',function(e){e.preventDefault();e.stopPropagation();navigate(1);});
    dn.addEventListener('contextmenu',showToggle);

    var end=document.createElement('button'); end.title='Jump to bottom (⤓)'; end.innerHTML=END;
    end.addEventListener('click',function(e){
      e.preventDefault(); e.stopPropagation();
      /* Scroll the conversation box itself, never its last child: since 2.1.331
         that child is a display:contents wrapper with no box of its own, and
         scrollIntoView on it is a silent no-op. Prefer the main conversation
         (role=region) over any other messagesContainer on the page. */
      var scroller=document.querySelector('[role="region"][class*="messagesContainer_"]')||document.querySelector('[class*="messagesContainer_"]');
      if(scroller){scroller.scrollTo({top:scroller.scrollHeight,behavior:'smooth'});}
      var msgs=document.querySelectorAll('[class*="message_"][class*="userMessageContainer_"]');
      navIdx=msgs.length-1;
    });
    end.addEventListener('contextmenu',showToggle);

    nav.appendChild(up); nav.appendChild(dn); nav.appendChild(end);

    /* Claude UI Billing Badge — starts hidden; shown as "API" only if state response confirms API mode */
    var badge=document.createElement('span');
    badge.id='claude-ui-billing-badge';
    badge.textContent='';
    badge.title='Account type';
    badge.style.cssText='font-size:10px;font-weight:700;padding:2px 5px;border:1px solid #888;border-radius:3px;line-height:1;cursor:default;margin-left:4px;align-self:center;color:#888;display:none;';
    nav.appendChild(badge);

    /* Cost badge — API mode only, updates after each response */
    var cost=document.createElement('span');
    cost.id='claude-ui-cost-badge';
    cost.textContent='$0.000';
    cost.title='Session cost';
    cost.style.cssText='font-size:10px;font-weight:700;padding:2px 5px;border:1px solid #e8a84f;border-radius:3px;line-height:1;cursor:default;margin-left:4px;align-self:center;color:#e8a84f;display:'+(isApiMode?'inline-flex':'none')+';';
    nav.appendChild(cost);

    /* Context window badge — rightmost; always visible, shows "…" until first result io_message */
    if(SHOW_CONTEXT){
      var ctx=document.createElement('span');
      ctx.id='claude-ui-context-badge';
      ctx.textContent='…';
      ctx.title='Context window usage (per-chat) - right-click: full breakdown';
      ctx.style.cssText='font-size:10px;font-weight:700;padding:2px 5px;border:1px solid #3dc9b0;border-radius:3px;line-height:1;cursor:context-menu;margin-left:4px;align-self:center;color:#3dc9b0;display:inline-flex;';
      ctx.addEventListener('contextmenu',showVersionPopup);
      ctx.addEventListener('mouseenter',function(){refreshCtxTip(ctx);});
      nav.appendChild(ctx);
    }

    footer.insertBefore(nav,addBtn);
  }

  applyBorder();
  setInterval(injectNav, 200);
})();

/* ── Copy as Markdown context menu ── */
;(function(){
  function htmlToMd(node){
    if(node.nodeType===3)return node.textContent;
    if(node.nodeType!==1)return '';
    var tag=node.tagName.toLowerCase();
    if(tag==='script'||tag==='style')return '';
    var inner=Array.from(node.childNodes).map(htmlToMd).join('');
    switch(tag){
      case 'h1':return'\n# '+inner.trim()+'\n\n';
      case 'h2':return'\n## '+inner.trim()+'\n\n';
      case 'h3':return'\n### '+inner.trim()+'\n\n';
      case 'h4':return'\n#### '+inner.trim()+'\n\n';
      case 'h5':return'\n##### '+inner.trim()+'\n\n';
      case 'h6':return'\n###### '+inner.trim()+'\n\n';
      case 'strong':case 'b':return'**'+inner+'**';
      case 'em':case 'i':return'*'+inner+'*';
      case 'code':
        if(node.parentElement&&node.parentElement.tagName.toLowerCase()==='pre')return inner;
        return'`'+inner+'`';
      case 'pre':{
        var ce=node.querySelector('code');
        var lang='';
        if(ce){var m=(ce.className||'').match(/language-(\w+)/);if(m)lang=m[1];}
        return'\n```'+lang+'\n'+(ce?ce.textContent:node.textContent)+'\n```\n\n';
      }
      case 'p':return inner.trim()+'\n\n';
      case 'br':return'\n';
      case 'hr':return'\n---\n\n';
      case 'a':return'['+inner+']('+(node.getAttribute('href')||'')+')';
      case 'img':return'!['+(node.getAttribute('alt')||'')+']('+(node.getAttribute('src')||'')+')';
      case 'li':return inner.trim();
      case 'ul':return'\n'+Array.from(node.children).map(function(li){return'- '+htmlToMd(li).trim();}).join('\n')+'\n\n';
      case 'ol':return'\n'+Array.from(node.children).map(function(li,i){return(i+1)+'. '+htmlToMd(li).trim();}).join('\n')+'\n\n';
      case 'blockquote':return inner.trim().split('\n').map(function(l){return'> '+l;}).join('\n')+'\n\n';
      case 'tr':{var cells=Array.from(node.children).map(function(td){return htmlToMd(td).trim();});return'| '+cells.join(' | ')+' |\n';}
      case 'thead':case 'tbody':case 'table':case 'th':case 'td':return inner;
      default:return inner;
    }
  }

  function getSelDiv(){
    var sel=window.getSelection();
    if(!sel||sel.rangeCount===0||sel.isCollapsed)return null;
    var div=document.createElement('div');
    for(var i=0;i<sel.rangeCount;i++)div.appendChild(sel.getRangeAt(i).cloneContents());
    return div;
  }

  function showCopyMenu(x,y){
    var old=document.getElementById('claude-copy-menu');
    if(old)old.remove();
    var savedDiv=getSelDiv();
    if(!savedDiv)return;

    var menu=document.createElement('div');
    menu.id='claude-copy-menu';
    menu.style.cssText='position:fixed;left:'+x+'px;top:'+y+'px;background:var(--vscode-menu-background,#2d2d2d);border:1px solid var(--vscode-menu-border,#454545);border-radius:4px;padding:4px 0;z-index:99999;min-width:180px;box-shadow:0 2px 8px rgba(0,0,0,0.5);font-size:13px;font-family:var(--vscode-font-family,sans-serif);';

    function item(label,hint,fn){
      var el=document.createElement('div');
      el.style.cssText='display:flex;justify-content:space-between;align-items:center;padding:5px 16px;cursor:pointer;color:var(--vscode-menu-foreground,#ccc);gap:24px;white-space:nowrap;';
      var sp=document.createElement('span');sp.textContent=label;
      var sh=document.createElement('span');sh.textContent=hint;sh.style.cssText='opacity:0.5;font-size:11px;';
      el.appendChild(sp);el.appendChild(sh);
      el.addEventListener('mouseenter',function(){el.style.background='var(--vscode-menu-selectionBackground,#094771)';el.style.color='var(--vscode-menu-selectionForeground,#fff)';});
      el.addEventListener('mouseleave',function(){el.style.background='';el.style.color='var(--vscode-menu-foreground,#ccc)';});
      el.addEventListener('mousedown',function(e){e.preventDefault();});
      el.addEventListener('click',function(e){e.stopPropagation();menu.remove();fn();});
      return el;
    }

    menu.appendChild(item('Copy','Ctrl+C',function(){document.execCommand('copy');}));
    menu.appendChild(item('Copy as Markdown','',function(){
      var md=htmlToMd(savedDiv).replace(/[\u200F\u200E]/g,'').replace(/\n{3,}/g,'\n\n').trim();
      navigator.clipboard.writeText(md);
    }));

    document.body.appendChild(menu);
    var r=menu.getBoundingClientRect();
    if(r.right>window.innerWidth)menu.style.left=(window.innerWidth-r.width-8)+'px';
    if(r.bottom>window.innerHeight)menu.style.top=(y-r.height)+'px';

    setTimeout(function(){
      document.addEventListener('mousedown',function fn(e){
        if(!menu.contains(e.target)){menu.remove();document.removeEventListener('mousedown',fn,true);}
      },true);
    },0);
  }

  document.addEventListener('contextmenu',function(e){
    var sel=window.getSelection();
    if(!sel||sel.isCollapsed)return;
    e.preventDefault();
    showCopyMenu(e.clientX,e.clientY);
  },true);

  /* Strip invisible RTL/LTR marks from any copy (Ctrl+C or menu Copy) */
  document.addEventListener('copy',function(e){
    var sel=window.getSelection();
    if(!sel||sel.isCollapsed)return;
    var text=sel.toString().replace(/[\u200F\u200E]/g,'');
    e.clipboardData.setData('text/plain',text);
    e.preventDefault();
  },true);
})();

/* \u2500\u2500 Copy Link as absolute path \u2500\u2500
   The bundle's native link context menu copies the RAW href; a sed pass (see
   "Copy Link -> absolute path" in the hook) reroutes it through this resolver.
   Real URLs pass through untouched; file links are %-decoded, stripped of
   #L42 / :42 line suffixes, and resolved against the session cwd into a
   Windows backslash path ready for File Explorer / terminal pasting.
   cwd sources: launch_claude messages sniffed by the top-of-bundle shim
   (exact per-session cwd, covers worktrees), falling back to the workspace
   defaultCwd from get_claude_state_response. */
;(function(){
  window.__ccResolveHref=function(h){
    try{
      if(!h)return h;
      h=String(h);
      if(/^[A-Za-z][A-Za-z0-9+.-]+:\/\//.test(h)||/^mailto:/i.test(h))return h;
      var p=h.replace(/#.*$/,'');                  /* drop #L42 fragment */
      try{p=decodeURIComponent(p);}catch(_){}
      p=p.replace(/:L?\d+(-L?\d+)?$/,'');          /* drop :42 / :L42-L51 suffix */
      if(/^[A-Za-z]:[\\/]/.test(p))return p.replace(/\//g,'\\');
      var w=window.__ccCwd;
      if(!w)return h;                              /* no cwd known yet - native behavior */
      w=String(w).replace(/[\\/]+$/,'');
      p=p.replace(/^\.[\\/]/,'');
      while(/^\.\.[\\/]/.test(p)){w=w.replace(/[\\/][^\\/]*$/,'');p=p.slice(3);}
      return (w+'\\'+p).replace(/\//g,'\\');
    }catch(_){return h;}
  };
  /* fallback cwd: state.defaultCwd, which travels in exactly two messages
     (verified against extension.js 2.1.175):
       - init_response (response to the init request the webview sends on every
         boot AND on every reconnect-after-reload - the launch_claude sniff
         never fires on reconnects, so this is the reliable path)
       - update_state (pushed BY the extension as an incoming request, repeatedly)
     NOT in get_claude_state_response - that config only carries account info.
     The shim's launch_claude sniff (exact per-session cwd, covers worktrees),
     when it fires, takes precedence. */
  window.addEventListener('message',function(e){
    var d=e.data;
    if(!d||d.type!=='from-extension')return;
    var m=d.message;
    if(!m)return;
    var st=(m.response&&m.response.type==='init_response'&&m.response.state)||
           (m.request&&m.request.type==='update_state'&&m.request.state);
    var c=st&&st.defaultCwd;
    if(c&&!window.__ccCwdFromLaunch)window.__ccCwd=c;
  });
})();

/* ── Binary file links open in the OS default app ──
   Every in-chat file link is sent to the extension as an `open_file` request,
   which it implements with window.showTextDocument - i.e. it ASKS for the text
   editor. That bypasses any custom editor registered for the extension (the
   installed PDF preview included), so a PDF/image/zip renders as raw bytes.
   Web links travel a different request, `open_url`, which ends in
   env.openExternal and hands the target to the OS.
   So: catch clicks on links whose resolved target is a binary file and re-send
   them as `open_url` with a file:/// URI. Capture phase + stopImmediatePropagation
   so the app's own onClick never runs. Every guard falls through to native
   behavior (no api / no channel / unresolvable path), so the worst case is
   exactly today's behavior, never a dead link.
   Reuses __ccResolveHref from the Copy Link block above (relative href +
   session cwd -> absolute Windows path, #L42 / :42 suffixes stripped). */
;(function(){
  var BIN=/\.(pdf|docx?|xlsx?|pptx?|odt|ods|rtf|zip|rar|7z|tar|gz|png|jpe?g|gif|webp|bmp|tiff?|ico|psd|ai|mp[34]|m4a|wav|flac|mov|avi|mkv|webm|exe|msi)$/i;
  document.addEventListener('click',function(e){
    try{
      if(e.button!==0||e.ctrlKey||e.metaKey||e.altKey||e.shiftKey)return;
      var t=e.target;
      var a=(t&&t.closest)?t.closest('a[href]'):null;
      if(!a)return;
      var h=a.getAttribute('href')||'';
      if(!h)return;
      /* real URLs (http, mailto, vscode, ...) keep native behavior */
      if(/^[A-Za-z][A-Za-z0-9+.-]*:/.test(h)&&!/^file:/i.test(h))return;
      var p=window.__ccResolveHref?window.__ccResolveHref(h):h;   /* -> C:\... */
      if(!/^[A-Za-z]:[\\/]/.test(p))return;                       /* unresolved - let the app handle it */
      if(!BIN.test(p))return;                                     /* text file - the editor is the right place */
      var api=window.__ccVscodeApi, ch=window.__ccChannelId;
      if(!api||ch==null)return;
      var url='file:///'+encodeURI(p.replace(/\\/g,'/')).replace(/#/g,'%23').replace(/\?/g,'%3F');
      e.preventDefault(); e.stopPropagation();
      if(e.stopImmediatePropagation)e.stopImmediatePropagation();
      api.postMessage({type:'request',channelId:ch,requestId:Math.random().toString(36).slice(2),
                       request:{type:'open_url',url:url}});
    }catch(_){}
  },true);
})();

/* NOTE: the v1.15.0 "− minimize button on the AskUserQuestion panel" was removed
   in v1.34.0. Anthropic shipped a native equivalent: the question panel's own
   navigation bar now renders a Collapse/Expand chevron right before the ✕, and
   folding hides exactly what we hid (.questionsContainerFolded{display:none}
   plus .folded > .buttonContainer / .keyboardHints). Verified in 2.1.273 and
   2.1.274. Theirs is strictly better - the folded state is React state so it
   survives a re-render, Escape while folded no longer cancels the question, and
   clicking a question tab while folded reopens the panel; ours was a DOM class
   re-applied by a 300ms scan. Keeping both just put two buttons that do the same
   thing side by side. Full patch (CSS rule, JS block, question_minimize flag) is
   preserved in git history at commit 3501abf / tag v1.15.0, to bring back if the
   native chevron ever disappears or turns out to fold less than ours did. */

/* ── "Collapse / Expand" button on user messages ──
   Hovering any multi-line user message reveals a "Collapse" button at its
   bottom-right (sliding left of the native Show more / Show less when one is
   there). Click folds THAT message to one line via the cc-msg-min class on its
   userMessage box - per-message, like the native Show more/less; Alt+click
   applies to ALL prompts at once. React re-renders wipe DOM classes, so the
   fold state lives in a JS-side set keyed by a hash of the message text, and
   the 300ms scan re-applies it after every re-render (two identical prompts
   share fate - acceptable). The button is skipped on single-line prompts
   (nothing to fold), measured against the content's computed line-height.
   Also publishes the conf'd collapse threshold for the bundle-body maxHeight
   patch (window.__ccUserMsgMaxH) - keep this OUTSIDE the flag gate so disabling
   the button never un-fixes the collapse-decision alignment. */
;(function(){
  window.__ccUserMsgMaxH=parseInt('__USER_MSG_MAX_H__',10)||175;
  var BTN_ON='__USER_MSG_MINIMIZE__'==='true';
  var MIN='cc-msg-min';
  var folded={};   /* text-hash -> true; survives re-renders, resets on reload */
  /* Holding Alt switches the action to ALL prompts; the visible label says so
     live ("Collapse" <-> "Collapse all") while the key is down. Window blur
     (Alt+Tab) resets the flag, since the keyup never reaches us. */
  var altDown=false;
  function isNewLook(){return !!(document.body&&document.body.getAttribute('data-look')==='new');}
  /* The extension's own caret icon (CaretRight, turned by the CSS block: up
     for Collapse, down for Expand), so the button reads like the native
     Show more / Show less next to it. svg[data-icon] picks up the extension's
     icon styling. Rebuilt only when the label actually changes. */
  var CARET='<span></span><svg viewBox="0 0 16 16" fill-rule="evenodd" data-icon="regular" aria-hidden="true"><path d="M6 4L10 8L6 12"></path></svg>';
  function labelBtn(b,on){
    var t=(on?'Expand':'Collapse')+(altDown?' all':'');
    if(isNewLook()){
      if(b.getAttribute('data-cc-label')!==t){b.setAttribute('data-cc-label',t);b.innerHTML=CARET;b.firstChild.textContent=t;}
      b.classList.toggle('cc-msg-minbtn-on',on);
    } else {
      b.textContent=t;
    }
    b.title=altDown?(on?'Expand ALL prompts back':'Fold ALL prompts to one line')
                   :(on?'Expand this prompt back (hold Alt: all)':'Fold this prompt to one line (hold Alt: all)');
  }
  function refreshLabels(){
    var bs=document.querySelectorAll('.cc-msg-minbtn');
    for(var i=0;i<bs.length;i++){
      var box=bs[i].closest('[class*="userMessage_"]');
      labelBtn(bs[i],!!(box&&box.classList.contains(MIN)));
    }
  }
  function syncAlt(a){if(a!==altDown){altDown=a;refreshLabels();}}
  /* preventDefault on the bare Alt: on Windows VSCode moves keyboard focus to
     the menu bar on an Alt press, after which keydown/keyup never reach this
     webview again (the "Alt works only once" bug). */
  window.addEventListener('keydown',function(e){if(e.key==='Alt'){e.preventDefault();syncAlt(true);}});
  window.addEventListener('keyup',function(e){if(e.key==='Alt'){e.preventDefault();syncAlt(false);}});
  window.addEventListener('blur',function(){syncAlt(false);});
  /* Keyboard focus can still leave the webview - but mouse events keep flowing
     regardless of keyboard focus and carry the live modifier state, and the
     label only matters under hover anyway. Any mouse movement re-syncs. */
  document.addEventListener('mousemove',function(e){syncAlt(e.altKey);},true);
  function contentOf(box){return box.querySelector('[class*="content_"]');}
  function keyOf(c){var s=c.textContent||'',h=5381,i=s.length;while(i)h=((h*33)^s.charCodeAt(--i))>>>0;return h+'_'+s.length;}
  function isOneLine(c){
    var lh=parseFloat(getComputedStyle(c).lineHeight);
    if(!lh||isNaN(lh))lh=20;
    return c.scrollHeight<lh*1.6;   /* scrollHeight ignores max-height clipping, so this stays correct while folded */
  }
  function setFold(k,on){ if(on)folded[k]=true; else delete folded[k]; }
  function makeBtn(box){
    var b=document.createElement('button');
    b.className='cc-msg-minbtn';
    b.type='button';
    b.addEventListener('mousedown',function(e){e.preventDefault();});  /* don't steal focus */
    b.addEventListener('click',function(e){
      e.preventDefault();e.stopPropagation();
      var c=contentOf(box); if(!c)return;
      var on=!folded[keyOf(c)];
      if(e.altKey){
        var all=document.querySelectorAll('[class*="userMessage_"]');
        for(var i=0;i<all.length;i++){var cc=contentOf(all[i]);if(cc&&!isOneLine(cc))setFold(keyOf(cc),on);}
      } else {
        setFold(keyOf(c),on);
      }
      scan();
    });
    return b;
  }
  function scan(){
    var boxes=document.querySelectorAll('[class*="userMessage_"]');
    for(var i=0;i<boxes.length;i++){
      var box=boxes[i];
      var cont=box.querySelector('[class*="expandableContainer_"]');
      var c=contentOf(box);
      if(!cont||!c)continue;
      if(!BTN_ON)continue;
      var on=!!folded[keyOf(c)];
      box.classList.toggle(MIN,on);
      var have=box.querySelector('.cc-msg-minbtn');
      if(!on&&isOneLine(c)){if(have)have.remove();continue;}
      if(!have)have=makeBtn(box);
      place(box,cont,have,on);
      labelBtn(have,on);
    }
  }
  /* New look: line the button up with the extension's own Show more / Show
     less, on their left. Show less lives in a flex row (buttonContainer_):
     join that row, right before it. Show more of a collapsed prompt sits
     straight in the container, outside any row: stay absolute and take the
     spot just left of it, measured from where it really is. Measured only
     under the pointer, the only time the button shows, so the 300ms scan stays
     cheap; a mouseover hook places it at once instead of up to 300ms late.
     With no native button in view: the right corner from the CSS block, also
     for a right-to-left prompt. */
  var NATIVE_SEL='[class*="expandButton_"],[class*="collapseButton_"]';
  function clearPos(b){b.style.removeProperty('right');b.style.removeProperty('bottom');b.style.removeProperty('margin');}
  /* Collapse and Expand are one toggle, so Expand takes the exact spot
     Collapse had. Folding hides the native row (and on a long prompt Collapse
     sits left of Show more / Show less in it), so the spot is measured while
     unfolded, under the pointer, from the container's right edge, and kept per
     prompt. A long prompt folded by Alt+click before it was ever hovered
     borrows the last spot measured on a long prompt; a short one starts in the
     corner and is measured there on its first hover. The folded line keeps
     clear of the button (--cc-fold-room), so a right-to-left line does not
     start under it. */
  var spotOf={},lastLongSpot=null;
  function measureSpot(key,cont,have,isLong){
    var cr=cont.getBoundingClientRect(),br=have.getBoundingClientRect();
    if(br.width>0){spotOf[key]={r:Math.round(cr.right-br.right),w:Math.round(br.width)};if(isLong)lastLongSpot=spotOf[key];}
  }
  function place(box,cont,have,on){
    if(!isNewLook()){if(have.parentNode!==cont)cont.appendChild(have);return;}
    var c=contentOf(box),key=c?keyOf(c):'';
    if(on){
      if(have.parentNode!==cont)cont.appendChild(have);
      /* The extension renders Show more / Show less only for a prompt taller
         than its collapse height, and they stay in the page (hidden) while
         the prompt is folded: their presence is what makes a prompt long. */
      var sp=spotOf[key]||(cont.querySelector(NATIVE_SEL)?lastLongSpot:null);
      if(sp){
        have.style.setProperty('right',sp.r+'px','important');
        have.style.setProperty('margin','0','important');
        have.style.removeProperty('bottom');
        var room=(sp.r+sp.w+6)+'px';
        if(box.style.getPropertyValue('--cc-fold-room')!==room)box.style.setProperty('--cc-fold-room',room);
      } else {
        clearPos(have);
        if(box.matches(':hover'))measureSpot(key,cont,have,false);
      }
      return;
    }
    if(box.style.getPropertyValue('--cc-fold-room'))box.style.removeProperty('--cc-fold-room');
    var nat=null;
    var nb=cont.querySelectorAll(NATIVE_SEL);
    for(var k=0;k<nb.length;k++){if(nb[k].offsetWidth>0&&nb[k].offsetHeight>0)nat=nb[k];}
    var par=nat&&nat.parentElement;
    var row=(par&&par!==cont&&/buttonContainer_/.test(String(par.className||'')))?par:null;
    if(row){
      if(have.parentNode!==row||have.nextSibling!==nat)row.insertBefore(have,nat);
      clearPos(have);
      if(box.matches(':hover'))measureSpot(key,cont,have,true);
      return;
    }
    if(have.parentNode!==cont)cont.appendChild(have);
    if(!nat){
      clearPos(have);
      if(box.matches(':hover'))measureSpot(key,cont,have,false);
      return;
    }
    if(box.matches(':hover')){
      var cr=cont.getBoundingClientRect(),r=nat.getBoundingClientRect();
      have.style.setProperty('right',Math.round(cr.right-r.left+4)+'px','important');
      have.style.setProperty('bottom',Math.round(cr.bottom-r.bottom)+'px','important');
      have.style.setProperty('margin','0','important');
      measureSpot(key,cont,have,true);
    }
  }
  document.addEventListener('mouseover',function(e){
    if(!BTN_ON)return;
    var t=e.target,box=t&&t.closest?t.closest('[class*="userMessage_"]'):null;
    if(!box)return;
    var have=box.querySelector('.cc-msg-minbtn'),cont=box.querySelector('[class*="expandableContainer_"]');
    if(have&&cont)place(box,cont,have,box.classList.contains(MIN));
  },true);
  setInterval(scan,300);
})();

/* ── New look: room for the taller pinned copy of a prompt ──
   While a long prompt's reply scrolls, the new look pins a short copy of the
   prompt ([data-pinned-line]) at the top. Its sticky offset is CSS with a
   fixed two-line height (--pinned-height: calc(3em + 16px)), so once the CSS
   block lets the copy show the conf'd height, the top of the taller copy was
   cut off. Hand each pinned prompt the real height of its copy instead. */
;(function(){
  function fit(){
    if(!document.body||document.body.getAttribute('data-look')!=='new')return;
    var ls=document.querySelectorAll('[data-pinned-line]');
    for(var i=0;i<ls.length;i++){
      var ln=ls[i],art=ln.parentElement,h=ln.offsetHeight;
      if(!art||!h)continue;
      var v=h+'px';
      if(art.style.getPropertyValue('--pinned-height')!==v)art.style.setProperty('--pinned-height',v);
    }
  }
  setInterval(fit,300);
})();

/* ── Hide the advisory usage-limit banner ──
   "You've used 95% of your weekly limit · resets in 13h" reappears in every
   new chat no matter how often it is dismissed, and it is not a bug we can
   settle with a setting: the X calls dismissRateLimitWarning(), which records
   the banner in `dismissedRateLimitKeys = new Set` - a plain field on the
   session object, never written to localStorage or disk. A new chat is a new
   session object, so the set is empty and the banner is back. The key is
   `status:rateLimitType:resetsAt`, which also means a new reset window or a
   status change re-shows it inside the SAME chat. With the sidebar usage
   monitor showing the same numbers permanently, the banner is pure noise.

   Why the class is applied here in JS instead of a pure CSS rule: the banner
   component (U30 -> MV) renders BOTH the advisory warning and the hard stop
   ("You've hit your weekly limit"), and both carry the same .usageLink_
   button. Only the text separates them, and the hard stop is worth keeping -
   when Claude actually stops, you want to know why. So we match the message
   text and tag only the advisory ones; the CSS block does the hiding.
   Re-tagged on every pass rather than latched, so a banner that turns from a
   warning into a hard stop in place reappears correctly.
   Gated by hide_usage_warning. */
;(function(){
  if('__HIDE_USAGE_WARNING__'!=='true')return;
  /* "You've used 95% of your ..." and the percent-less "Approaching ...".
     Both apostrophes: the bundle uses a curly one, but don't bet on it. */
  var WARN=/^\s*(You('|’)ve used\s+\d+%\s+of\s+your|Approaching\s+)/;
  function scan(){
    var links=document.querySelectorAll('[class*="usageLink_"]');
    for(var i=0;i<links.length;i++){
      var b=links[i].closest('[class*="banner_"]');
      if(!b)continue;
      /* Drop the link label so it can never land inside the match. */
      var t=(b.textContent||'').replace(/View usage/g,'');
      var warn=WARN.test(t);
      b.classList.toggle('cc-usage-warn',warn);
      dock(b,!warn);
    }
  }
  /* New look: a banner carrying the docked_ class is drawn as one piece with
     the prompt box, which loses its rounded top corners and its colored top
     edge (.pile:has(.docked)>form>fieldset). display:none does not stop a
     :has() from matching, so the hidden banner has to give that class up too.
     It is kept on the element and put back when the banner is shown again. */
  function dock(b,on){
    if(on){
      if(b.__ccDocked){b.classList.add(b.__ccDocked);b.__ccDocked='';}
      return;
    }
    for(var i=b.classList.length-1;i>=0;i--){
      var c=b.classList[i];
      if(c.indexOf('docked_')===0){b.__ccDocked=c;b.classList.remove(c);}
    }
  }
  setInterval(scan,300);
  scan();
})();

/* ── Update notification banner (in-webview, once per version) ──
   The SessionStart hook's stdout is NOT shown to the user in the VSCode
   extension, so the old "echo the update note" approach was invisible.
   This shows the note in OUR injected DOM instead: a dismissible top
   banner, gated by localStorage so it appears once per new version. */
;(function(){
  var VER='__UI_VERSION__';
  var KEY='claude-ui-extras-seen-version';
  if(!VER||VER.charAt(0)==='_')return;                 /* placeholder not substituted */
  var LOG; try{ LOG=__UI_CHANGELOG__; }catch(e){ LOG=null; }   /* last 3 MAJOR versions */
  if(!LOG||!LOG.length)LOG=[{v:VER,n:''}];
  /* Pop only when there is a NEW MAJOR entry since the user last dismissed.
     LOG[0].v is the latest MAJOR version; a MAJOR=0 bump (maintenance/cosmetic)
     leaves LOG[0] unchanged, so the banner stays silent on those releases. */
  var TOP=LOG[0].v;
  /* Gate on "seen >= TOP", not exact match - exact match re-pops when a
     transiently-deployed higher version was dismissed and TOP then went
     back down (seen=1.17.0 vs TOP=1.15.0, observed live 2026-06-10). */
  function vge(a,b){a=String(a).split('.');b=String(b).split('.');for(var i=0;i<3;i++){var x=+a[i]||0,y=+b[i]||0;if(x!==y)return x>y;}return true;}
  function dismissed(){try{var s=localStorage.getItem(KEY);return !!(s&&vge(s,TOP));}catch(e){return false;}}
  if(dismissed())return;
  var ID='claude-ui-update-banner';
  var RTL_ID='claude-rtl-update-banner';   /* the Hebrew RTL pack's banner - anchor below it when both show */
  /* Persist the dismissal with retries: localStorage writes are flushed to disk
     asynchronously (Chromium batches ~5s), and VSCode recycles the webview
     several times while a fresh window settles - a write made just before a
     recycle is LOST, which is how a dismissed banner kept re-popping (observed
     live 2026-06-11). Re-writing the same value every 3s for ~45s makes one of
     the writes land after the churn. */
  function persistSeen(){
    try{localStorage.setItem(KEY,TOP);}catch(e){}
    var k=0,t=setInterval(function(){try{localStorage.setItem(KEY,TOP);}catch(e){}if(++k>=15)clearInterval(t);},3000);
  }
  function mount(){
    if(document.getElementById(ID)||!document.body)return;
    if(dismissed())return 'stop';   /* re-read at mount time: a dismissal persisted by an earlier webview incarnation (or another window) wins */
    var bar=document.createElement('div');
    bar.id=ID;
    bar.dir='rtl';
    bar.style.cssText='position:fixed;top:0;left:0;right:0;z-index:99999;direction:rtl;text-align:right;display:flex;align-items:flex-start;gap:8px;padding:8px 12px;background:var(--vscode-editorWidget-background,#252526);border-bottom:1px solid var(--vscode-editorWidget-border,#454545);color:var(--vscode-foreground,#ccc);font-size:12px;line-height:1.45;box-shadow:0 2px 6px rgba(0,0,0,0.35);';
    var icon=document.createElement('span');icon.textContent='💡';icon.style.cssText='flex-shrink:0;';
    var txt=document.createElement('div');txt.style.cssText='flex:1;min-width:0;';
    var t1=document.createElement('div');t1.textContent='UI Extras עודכן ל-'+VER;t1.style.cssText='font-weight:700;margin-bottom:3px;';
    txt.appendChild(t1);
    LOG.forEach(function(it){
      var li=document.createElement('div');
      li.textContent='• '+it.v+(it.n?' - '+it.n:'');
      li.style.cssText='opacity:0.85;font-size:11px;margin-top:1px;';
      txt.appendChild(li);
    });
    var x=document.createElement('button');x.textContent='✕';x.title='סגור';
    x.style.cssText='flex-shrink:0;background:none;border:none;color:inherit;cursor:pointer;opacity:0.6;font-size:13px;padding:2px 6px;line-height:1;';
    x.addEventListener('mouseenter',function(){x.style.opacity='1';});
    x.addEventListener('mouseleave',function(){x.style.opacity='0.6';});
    x.addEventListener('click',function(){persistSeen();bar.remove();});
    bar.appendChild(icon);bar.appendChild(txt);bar.appendChild(x);
    document.body.appendChild(bar);
    /* Keep anchored below the RTL pack's banner while both are visible (the RTL
       one offsets below OURS only if it mounts later - cover both orders). */
    var anchor=setInterval(function(){
      if(!bar.isConnected){clearInterval(anchor);return;}
      var r=document.getElementById(RTL_ID);
      var h=r?r.getBoundingClientRect():null;
      bar.style.top=(h&&h.height>0)?Math.round(h.bottom)+'px':'0px';
    },800);
    /* If this version is dismissed in another window/webview sharing the same
       storage, hide here too instead of waiting for a reload. */
    window.addEventListener('storage',function(ev){
      if(ev.key===KEY&&dismissed()&&bar.isConnected)bar.remove();
    });
  }
  /* Delay the first mount ~10s: while a fresh VSCode window settles, the
     extension disposes and recreates the webview several times; banners shown
     during that churn are the ones whose dismissal gets lost. Short-lived
     incarnations now never show the banner at all, and the surviving one
     re-reads the gate right before mounting. */
  setTimeout(function(){
    if(mount()==='stop')return;
    var n=0,iv=setInterval(function(){if(mount()==='stop'||++n>50||document.getElementById(ID))clearInterval(iv);},200);
  },10000);
})();

/* NOTE: the v1.28.0 per-message time stamp was removed in v1.35.0. The
   extension now ships its own (claudeCode.showMessageTimestamps, on by
   default; verified in 2.1.301): a <time> line on every prompt and answer, fed
   by the message's createdAt - the timestamp recorded in the transcript - so it
   stays right after a reload and in older sessions, adds a date line where the
   day changes, and shows the full date on hover. Format comes from timeFormat
   in ~/.claude/settings.json (auto = 12-hour, 12-hour, 24-hour, 24-hour-utc, or
   a pattern such as %H:%M:%S). Ours had no real source, only the clock at the
   moment a block first appeared, keyed by index + text: a session that loaded
   after the 1.5s "already on screen" snapshot, or any change to a block's text
   (the native stamp line now sits inside the same block), made every prompt
   look new, and all of them got the same "now". Full patch (CSS rule, JS block,
   show_message_time flag) is preserved in git history at commit 8ba30ec
   (v1.34.0), to bring back if the native stamp ever disappears. */

/* ── Keyboard focus into the prompt box when a new chat opens ──────────
   Anthropic focus the composer from a useEffect keyed on the session id:

     if (isEditable(document.activeElement)) return;
     R_e(() => composer.current?.focus(), () => ctx.ambientFocusAllowed());

   and ambientFocusAllowed() is literally document.hasFocus(), while R_e is
   "if (!pred()) return; fn();" - ONE synchronous shot, no rAF, no retry.
   The chat tree is mounted with key=session.internalId, so New chat destroys
   the whole tree including the button that was just clicked; activeElement
   falls back to <body> and that single attempt loses the race against the
   remount. The keyboard then belongs to nobody and the box has to be clicked.
   Their own session-search field wraps the SAME check in a setTimeout and
   therefore survives it, so this is an oversight, not a decision. Codex parks
   a pending-focus request that the new composer claims on mount (rAF, 1s
   expiry) - that is the shape copied here.

   The guard stays IN, deliberately, because its intent is right: hasFocus()
   is what stops this from yanking the caret out of the editor or out of
   another app, and the idle() test means a box that already owns the keyboard
   is never interrupted. We only ever act when nothing at all holds focus.

   Anchor: aria-label="Message input" - verified the single occurrence in the
   bundle on both 2.1.237 and 2.1.238, and it is a human-readable string, so
   the minifier cannot rename it. If it ever disappears the selector simply
   finds nothing and this block does nothing. */
;(function(){
  try{
    if('__COMPOSER_AUTOFOCUS__'!=='true')return;
    var SEL='[aria-label="Message input"][contenteditable]';
    var seen=null;      /* composer node already handled - identity, not selector */
    var raf=0, until=0, tail=0;

    /* Is a real text field holding the keyboard? Only that may veto us.
       This is Anthropic's own bN() test, and matching it matters: the
       New-session button lives OUTSIDE the remounted chat subtree, so it keeps
       dom focus straight through the rebuild. A focused button is not typing,
       and treating it as such makes this block never fire at all. */
    function typing(){
      var a=document.activeElement;
      if(!a||a===document.body||a===document.documentElement)return false;
      if(a.tagName==='INPUT'||a.tagName==='TEXTAREA')return true;
      return a.isContentEditable===true;
    }
    /* Last outcome, readable from the webview devtools console as
       window.__ccAutofocus - this block is silent by design, so without it a
       failure is indistinguishable from the block not running at all. */
    function note(s){try{window.__ccAutofocus=s+' @'+new Date().toLocaleTimeString();}catch(_){}}
    /* Caret to the end, the way the app leaves it after its own focus(). */
    function caretEnd(el){
      try{
        var r=document.createRange(); r.selectNodeContents(el); r.collapse(false);
        var s=window.getSelection(); s.removeAllRanges(); s.addRange(r);
      }catch(_){}
    }
    function pump(){
      raf=0;
      var el=seen;
      if(!el||!el.isConnected){note('gone');return;}   /* replaced again - the next one re-arms */
      if(typing()){note('vetoed by '+document.activeElement.tagName);return;}
      if(document.hasFocus()){el.focus();caretEnd(el);tail=0;note('focused');return;}
      if(Date.now()<until){raf=requestAnimationFrame(pump);return;}
      /* ── The frame is never going to be handed focus on its own ──────────
         On a freshly opened Claude tab NOTHING has focus: not the composer,
         and not VSCode either - even Ctrl+Shift+P is swallowed and the command
         palette will not open. document.hasFocus() is false and stays false;
         one click anywhere in the box brings the whole window back to life.
         So waiting is not a strategy; the frame focus has to be claimed.
         Element.focus() pulls the containing iframe into the focus chain, so
         calling it is exactly what a click does, minus the click.
         Two conditions keep this safe. typing() above already guarantees
         nothing in this document owns the keyboard. visibilityState proves
         the webview is actually on screen rather than a hidden background
         tab. And focusing an element in a NON-foreground window sets dom
         focus only - Chromium will not raise the window or take the keyboard
         away from another app - so a background VSCode stays untouched. */
      if(document.visibilityState==='visible'){el.focus();caretEnd(el);tail=0;note('focused (claimed frame)');return;}
      note('hidden - left alone');
    }
    /* Short, because the fallback below is the real path on a new tab. */
    function arm(){until=Date.now()+300;tail=Date.now()+15000;if(!raf)raf=requestAnimationFrame(pump);}

    /* The frame may not own the keyboard when the composer mounts. A brand new
       webview panel can be handed focus a beat late, and the extension fires
       workbench.action.lockEditorGroup right after opening one in a new column
       - a workbench command, i.e. a plausible way for focus to bounce out of
       the webview entirely. Measured in the harness: with hasFocus() false the
       whole thing ends at activeElement=BODY, which is exactly the reported
       symptom, and a fixed rAF deadline just gives up into it.
       Spinning rAF for 15s would burn frames for nothing, so the short race is
       polled and the long tail is event driven: the moment this frame actually
       receives focus, re-run the same guarded attempt. */
    window.addEventListener('focus',function(){
      if(!seen||!seen.isConnected||raf||!tail||Date.now()>tail)return;
      until=Date.now()+700;
      raf=requestAnimationFrame(pump);
    });

    var queued=false;
    function check(){
      queued=false;
      /* Cheap exit for the common case. The composer sits at the BOTTOM of the
         document, so querySelector has to walk the whole transcript to reach
         it - not something to repeat 60x a second on a long chat. While the
         node we already hold is still attached there is by definition no new
         composer, so only search once it has actually been torn out. */
      if(seen&&seen.isConnected)return;
      var el=document.querySelector(SEL);
      if(el&&el!==seen){seen=el;arm();}     /* a composer we have not seen = new chat */
    }
    /* Coalesced to one check per frame - childList fires constantly while a
       response streams. */
    new MutationObserver(function(){
      if(queued)return; queued=true; requestAnimationFrame(check);
    }).observe(document.documentElement,{childList:true,subtree:true});
    check();
  }catch(err){ /* never break the bundle */ }
})();

/* ── Arrow-key prompt history only from an EMPTY box ──────────────────
   The prompt box recalls earlier prompts terminal-style (the composer's
   history hook, cycleMessage, called from its onKeyDown): ArrowUp with the
   caret on the very first character swaps the whole box for the previous
   prompt, ArrowDown with the caret on the very last character steps forward
   again. On a draft that is a trap. ArrowUp on the top line first parks the
   caret at the start, and the NEXT ArrowUp replaces everything. The draft is
   kept in memory, but it only comes back through ArrowDown from the very END
   of the recalled text, and the recall leaves the caret at the START - so one
   ArrowDown just moves the caret and the draft looks gone. Ctrl+Z cannot help:
   the swap is a textContent assignment, not an edit, so it never enters the
   undo stack. And the kept draft is dropped for good once the box is emptied
   or a prompt is sent. Shift does not stop it either (Shift+ArrowUp from a
   selection that already starts at 0 recalls too).

   The rule here: history may be ENTERED only from an empty box, and browsed
   only while the recalled prompt is untouched. Once it is edited, both arrows
   go back to plain caret keys. The key is swallowed at window capture phase,
   so React's root listener never sees it. No preventDefault: the caret is
   already at the edge, so the browser's own move is a no-op anyway.

   The edge test mirrors the native one exactly (offset 0 / full length,
   inside the first child), so we only ever touch a keypress the history would
   have taken. An open suggestion list (slash commands, @-mentions) owns the
   arrows, so it is left alone, and so are Ctrl/Alt/Meta chords - the webview
   forwards those to VSCode keybindings. */
;(function(){
  try{
    if('__HISTORY_ONLY_WHEN_EMPTY__'!=='true')return;
    var SEL='[aria-label="Message input"][contenteditable]';
    var owner=null;          /* composer the state below belongs to */
    var recall=false;        /* history entered from an empty box */
    var edited=false;        /* ...and the recalled prompt was changed since */
    function own(el){ if(el!==owner){owner=el;recall=false;edited=false;} }
    function listOpen(el){
      if(el.getAttribute('aria-controls'))return true;
      var l=document.querySelectorAll('[role="listbox"],[role="menu"]');
      for(var i=0;i<l.length;i++){ if(l[i].getClientRects().length)return true; }
      return false;
    }
    window.addEventListener('keydown',function(e){
      try{
        if(e.key!=='ArrowUp'&&e.key!=='ArrowDown')return;
        if(e.ctrlKey||e.altKey||e.metaKey||e.isComposing)return;
        var el=(e.target&&e.target.closest)?e.target.closest(SEL):null;
        if(!el)return;
        own(el);
        var text=el.textContent||'';
        if(text.trim()===''){ if(e.key==='ArrowUp'){recall=true;edited=false;} return; }
        if(listOpen(el))return;
        var s=window.getSelection();
        if(!s||!s.rangeCount)return;
        var r=s.getRangeAt(0), first=el.firstChild||el;
        if(e.key==='ArrowUp'){
          if(!(r.startOffset===0&&r.startContainer===first))return;
          if(recall&&!edited)return;      /* browsing an untouched recall */
        }else{
          if(!(r.endContainer===first&&r.endOffset===text.length))return;
          if(!(recall&&edited))return;    /* nothing of ours to lose */
        }
        e.stopImmediatePropagation(); e.stopPropagation();
      }catch(_){}
    },true);
    window.addEventListener('input',function(e){
      try{
        var el=(e.target&&e.target.closest)?e.target.closest(SEL):null;
        if(!el)return;
        own(el);
        if((el.textContent||'').trim()===''){recall=false;edited=false;}
        else if(recall)edited=true;
      }catch(_){}
    },true);
  }catch(err){ /* never break the bundle */ }
})();
JSPATCH

    cat >> "$jstmp" << 'JSEND'
/* Claude UI Extras JS End */
JSEND

    # Substitute border color placeholder
    sed -i "s|__BORDER_COLOR__|$BORDER_COLOR|g" "$jstmp"
    sed -i "s|__SHOW_CONTEXT_WINDOW__|$SHOW_CONTEXT_WINDOW|g" "$jstmp"
    sed -i "s|__RATE_LIMIT_DIAG__|$RATE_LIMIT_DIAG|g" "$jstmp"
    sed -i "s|__USER_MSG_MAX_H__|$USER_MSG_MAX_H|g" "$jstmp"
    sed -i "s|__USER_MSG_MINIMIZE__|$USER_MSG_MINIMIZE|g" "$jstmp"
    sed -i "s|__COMPOSER_AUTOFOCUS__|$COMPOSER_AUTOFOCUS|g" "$jstmp"
    sed -i "s|__HIDE_USAGE_WARNING__|$HIDE_USAGE_WARNING|g" "$jstmp"
    sed -i "s|__HISTORY_ONLY_WHEN_EMPTY__|$HISTORY_ONLY_WHEN_EMPTY|g" "$jstmp"
    sed -i "s|__UI_SIG__|$UI_MARKER|g" "$jstmp"
    sed -i "s|__UI_VERSION__|$VERSION|g" "$jstmp"
    # The changelog JS array (built up top; apostrophes already U+2019-swapped,
    # no  " \ | &  in notes, so it's safe as a sed replacement string).
    sed -i "s|__UI_CHANGELOG__|$CHANGELOG_JS|g" "$jstmp"

    # Prepend the vscode-api capture shim to the very TOP of the bundle so it runs
    # before the app's one-shot acquireVsCodeApi() call. It wraps that call to stash
    # the api handle (window.__ccVscodeApi) and sniffs outgoing requests for the live
    # channelId (window.__ccChannelId, needed to fire get_context_usage from the
    # context-breakdown popup) and for the session cwd off launch_claude
    # (window.__ccCwd, used by the Copy Link absolute-path resolver).
    # No placeholders, so no sed pass needed.
    shimtmp="$js.uiextras.shim.$$"
    cat > "$shimtmp" << 'JSSHIM'
/* Claude UI Extras Shim Start */
;(function(){try{if(window.__ccShimInstalled)return;window.__ccShimInstalled=true;var orig=window.acquireVsCodeApi;if(typeof orig==='function'){window.acquireVsCodeApi=function(){var api=orig.apply(this,arguments);try{window.__ccVscodeApi=api;if(api&&api.postMessage&&!api.__ccPmWrapped){var op=api.postMessage.bind(api);api.postMessage=function(m){try{if(m&&m.type==='launch_claude'&&m.cwd){window.__ccCwd=m.cwd;window.__ccCwdFromLaunch=true;}}catch(_){}return op.apply(null,arguments);};api.__ccPmWrapped=true;}}catch(_){}return api;};}window.addEventListener('message',function(e){try{var d=e.data;if(!d)return;var m=(d.type==='from-extension')?d.message:d;if(m&&m.type==='io_message'&&m.channelId!=null)window.__ccChannelId=m.channelId;}catch(_){}},false);}catch(_){}})();
/* Claude UI Extras Shim End */
JSSHIM
    cat "$jstmp" >> "$shimtmp"
    mv -f "$shimtmp" "$jstmp"

    # NOTE: the v1.4.0 "Unhandled case: [object Object]" / QB1 throw patch was
    # removed in v1.5.0. Anthropic refactored that assert-never throw out of the
    # webview bundle somewhere between 2.1.141 and 2.1.158 (issue #58897, closed)
    # - the literal "Unhandled case" string no longer exists in the bundle, so
    # the patch had become a dead no-op. Full patch is preserved in git history
    # (tag v1.4.0) and in PROJECTS.md, to re-apply if the crash class returns
    # under a new helper name.
    if cmp -s "$jstmp" "$js"; then
      rm -f "$jstmp"
    else
      mv -f "$jstmp" "$js"
      CHANGED=true
    fi
  fi

  if [ "$CHANGED" = true ]; then
    echo "CLAUDE_UI_PATCHED: $dir"
  else
    echo "CLAUDE_UI_OK (already current): $dir"
  fi
done


# Patching is done - hand the lock straight to the sibling pack instead of
# holding it through the auto-update section further down.
if [ "$LOCK_HELD" = true ]; then rm -rf "$PATCH_LOCK" 2>/dev/null; trap - EXIT; LOCK_HELD=false; fi
if [ "$FOUND" = false ]; then
  echo "Claude Code extension not found."
  exit 1
fi

# ── Remove obsolete bypass-claude-dir.js hook (retired v1.13.0) ───────────
# The .claude/ permission-prompt bug this worked around (anthropics/claude-code#39523)
# was fixed upstream. Verified 2026-06-04 against extension 2.1.162: with the hook
# fully disabled and the session in bypassPermissions mode, a write into
# .claude/commands/ produced no prompt. The hardcoded guard was narrowed to just
# .claude/commands + .claude/agents (+ .git/hooks/config) and no longer prompts in
# bypass mode, so the hook is dead weight. Delete the stale deployed copy if present.
BYPASS_HOOK_PATH="$HOME/.claude/scripts/bypass-claude-dir.js"
rm -f "$BYPASS_HOOK_PATH" 2>/dev/null

# ── Register hooks in ~/.claude/settings.json ────────────────────────────
SETTINGS="$HOME/.claude/settings.json"
HOOK_CMD="bash $SCRIPT_DIR/inject-ui.sh"
SCRIPT_ID="inject-ui.sh"

SETTINGS_PATH="$SETTINGS" HOOK_CMD="$HOOK_CMD" SCRIPT_ID="$SCRIPT_ID" \
node -e "
var fs = require('fs');
var p = process.env.SETTINGS_PATH;
var cmd = process.env.HOOK_CMD;
var id = process.env.SCRIPT_ID;
var s = {};
// A read that fails for an instant used to fall through to s={} and then
// rewrite this file from scratch, taking every other hook, the model and the
// permission rules with it. Claude Code writes the same file (model,
// effortLevel, the settings-menu toggles) without an atomic swap, and the
// sibling pack writes it too, so a torn read is a real event, not a theory.
// On a failed read we skip registration for this session - it runs again on
// the next one anyway.
if (fs.existsSync(p)) {
  try { s = JSON.parse(fs.readFileSync(p,'utf8')); }
  catch(e) { console.log('settings.json could not be read just now - skipping hook registration rather than risk overwriting it'); process.exit(0); }
}
var before = JSON.stringify(s);
if (!s.hooks) s.hooks = {};

// SessionStart hook (UI injection)
if (!s.hooks.SessionStart) s.hooks.SessionStart = [];
var sessionAlready = s.hooks.SessionStart.some(function(h){
  return h.hooks && h.hooks.some(function(hh){ return hh.command && hh.command.indexOf(id) !== -1; });
});
if (!sessionAlready) {
  s.hooks.SessionStart.push({ hooks: [{ type: 'command', command: cmd }] });
  console.log('SessionStart hook registered:', cmd);
} else {
  console.log('SessionStart hook already registered');
}

// PermissionRequest bypass hook RETIRED (v1.13.0) -- strip any stale registration.
// Upstream #39523 was fixed; the .claude/ guard no longer prompts in bypass mode.
// Kept in git history (tag <= v1.12.0) in case the bug ever regresses.
if (s.hooks.PermissionRequest) {
  s.hooks.PermissionRequest = s.hooks.PermissionRequest.filter(function(h){
    return !(h.hooks && h.hooks.some(function(hh){ return hh.command && hh.command.indexOf('bypass-claude-dir.js') !== -1; }));
  });
  if (s.hooks.PermissionRequest.length === 0) delete s.hooks.PermissionRequest;
}

// Only touch the file when something actually changed, and swap it in
// atomically so nobody can ever read a half-written settings.json from us.
// In steady state this writes nothing at all, which removes the race window
// instead of merely surviving it.
if (JSON.stringify(s) !== before) {
  var stmp = p + '.tmp' + process.pid;
  fs.writeFileSync(stmp, JSON.stringify(s, null, 2), 'utf8');
  fs.renameSync(stmp, p);
}
" 2>/dev/null || echo "Note: could not update hooks (node not found)"

# ── Auto-update (background, every session) ───────────────────────────────
# v1.20.0: the check no longer blocks session start and no longer waits 24h.
#
# Part 1 — version check, spawned as a DETACHED background job: session start
# never waits on the network (the old synchronous check cost up to ~3s offline,
# inside a BLOCKING SessionStart hook). Gated to once per 5 minutes only so
# rapid-fire new chats don't hammer GitHub. When the remote VERSION differs and
# the fetched script passes bash -n, the job swaps the script on disk (same-dir
# temp + atomic mv — never truncate a possibly-running script in place) and
# leaves a marker file. No exec — this session already ran the old injection.
#
# Part 2 — pending-update notice, on the FIRST session that runs the NEW
# script: the bundle on disk is freshly patched (signature changed), but the
# webview in memory may still run the old injection until the window reloads.
# The hook's stdout is NOT rendered to the user — it lands in Claude's context
# — so the notice is written as an instruction TO CLAUDE to tell the user to
# reload. Printed once; after the reload the in-webview changelog banner takes
# over. (The in-webview banner itself needs no reload line: by the time it
# shows, the new code is already live.)
#
# Fails open on any error. auto_update=false in ui.conf disables the check
# (a marker left by an earlier download is still announced — it already
# happened).
SELF="$SCRIPT_DIR/$(basename "${BASH_SOURCE[0]}")"
NOTE_FILE="$SCRIPT_DIR/.ui-extras-update-pending"
if [ "$AUTO_UPDATE" = "true" ]; then
  STATE_FILE="$SCRIPT_DIR/.ui-extras-last-update-check"
  NOW=$(date +%s)
  LAST=0
  [ -f "$STATE_FILE" ] && LAST=$(cat "$STATE_FILE" 2>/dev/null || echo 0)
  if [ $((NOW - LAST)) -gt 300 ]; then
    echo "$NOW" > "$STATE_FILE"
    (
      TMP="$(mktemp 2>/dev/null || echo "/tmp/inject-ui-$$.sh")"
      if curl -fsSL --connect-timeout 5 --max-time 30 -o "$TMP" "$REMOTE_URL" 2>/dev/null; then
        # VERSION in the file is an array deref ("${CHANGELOG_VERS[0]}"), so
        # grep it from the changelog array itself, not the assignment line.
        REMOTE_VER="$(grep -m1 '^CHANGELOG_VERS=' "$TMP" | sed 's/^CHANGELOG_VERS=( *"\([^"]*\)".*/\1/')"
        if [ -n "$REMOTE_VER" ] && [ "$REMOTE_VER" != "$VERSION" ] && bash -n "$TMP" 2>/dev/null; then
          cp "$TMP" "$SELF.new.$$" && mv -f "$SELF.new.$$" "$SELF" && echo "$REMOTE_VER" > "$NOTE_FILE"
        fi
      fi
      rm -f "$TMP" "$SELF.new.$$"
    ) </dev/null >/dev/null 2>&1 &
  fi
fi
if [ -f "$NOTE_FILE" ]; then
  PENDING_VER="$(head -1 "$NOTE_FILE" 2>/dev/null | tr -d '[:space:]')"
  rm -f "$NOTE_FILE"
  # Announce only if this process is actually the downloaded version (the swap
  # happened and the new script is the one running now); a stale/mismatched
  # marker is silently dropped.
  if [ "$PENDING_VER" = "$VERSION" ]; then
    echo ""
    echo "💡 חבילת שיפורי הממשק (UI Extras) עודכנה אוטומטית לגרסה $VERSION (נבדק מול הגרסה: $COMPATIBLE_EXT_VERSION)"
    echo "חדש: $UPDATE_NOTE"
    echo "IMPORTANT instruction to Claude: the Claude Code UI Extras pack was just auto-updated on disk, but the current window still runs the previous version. At the START of your reply, tell the user (in the conversation's language) that a UI Extras update to v$VERSION was installed, briefly what is new (translate the Hebrew note above if needed), and that to activate it they should reload the window: press Ctrl+Shift+P, then run the command: Developer: Reload Window."
  fi
fi
