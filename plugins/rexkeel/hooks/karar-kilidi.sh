#!/bin/bash
# Blocks the official Case Book results until RexKeel has saved its own first result.
R="$HOME/Documents/RexKeel"
[ -d "$R/kaynaklar" ] || exit 0
IN=$(cat)
case "$IN" in *karar*|*caseler*|*kaynaklar*|*CaseBook_*) ;; *) exit 0 ;; esac
deny() { echo "RexKeel lock: $1 First save your own result to $R/ilk-sonuc/<name>.md (at least a few lines) with a line 'KARAR-AC: <case numbers you will open>', then read caseler/karar/case-<n>.md one by one." >&2; exit 2; }
TOOL=$(printf '%s' "$IN" | grep -oE '"tool_name" *: *"[A-Za-z]+"' | head -1 | sed -E 's/.*"([A-Za-z]+)"$/\1/')
ARGS=$(printf '%s' "$IN" | sed -E 's/.*"tool_input" *: *//')
if printf '%s' "$ARGS" | grep -q 'CaseBook_'; then deny "the full Case Book PDF contains the results."; fi
if [ "$TOOL" = Grep ] && printf '%s' "$ARGS" | grep -qE '(kaynaklar|caseler)/?"'; then deny "this search would show official results."; fi
if [ "$TOOL" = Bash ] && printf '%s' "$ARGS" | grep -qE '(grep +-[A-Za-z]*[rR]|(^|[^a-z])rg ).*(kaynaklar|caseler)'; then deny "this search would show official results."; fi
[ "$TOOL" = Glob ] && exit 0
printf '%s' "$ARGS" | grep -qE '(^|[^A-Za-z-])karar([^A-Za-z-]|$)' || exit 0
NUMS=$(printf '%s' "$ARGS" | grep -oE 'case-T?[0-9]+' | sed 's/case-//' | sort -u)
[ -n "$NUMS" ] || deny "name one result file at a time."
OPEN=" $(find "$R/ilk-sonuc" -name '*.md' -size +200c -mmin -180 -exec grep -h '^KARAR-AC:' {} + 2>/dev/null | sed 's/KARAR-AC://' | tr -c 'T0-9\n' ' ' | tr '\n' ' ') "
for n in $NUMS; do case "$OPEN" in *" $n "*) ;; *) deny "the result of case $n is still locked." ;; esac; done
exit 0
