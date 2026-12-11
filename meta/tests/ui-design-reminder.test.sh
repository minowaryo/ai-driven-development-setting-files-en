#!/usr/bin/env bash
# Tests for .claude/hooks/ui-design-reminder.sh (UserPromptSubmit reminder).
# Template-internal: APPLY_TEMPLATE.md class X — never copied into target projects.
# Usage: bash meta/tests/ui-design-reminder.test.sh [path/to/ui-design-reminder.sh]
set -u

SCRIPT="${1:-$(cd "$(dirname "$0")/../.." && pwd)/.claude/hooks/ui-design-reminder.sh}"
PASS=0
FAIL=0

check() { # check NAME INPUT EXPECT(remind|silent)
  local out rc got
  out=$(printf '%s' "$2" | bash "$SCRIPT"); rc=$?
  got=silent
  [[ $out == *'"hookEventName":"UserPromptSubmit"'*'16-ui-design.md'* ]] && got=remind
  if [[ $rc -eq 0 && $got == "$3" ]]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1 (rc=$rc, got $got)"; fi
}

check "Japanese screen request"   '{"prompt":"一覧画面にフィルタを追加して"}' remind
check "Japanese look request"     '{"prompt":"見やすく統一感のあるデザインにして"}' remind
check "English UI/UX"             '{"prompt":"Fix the UI/UX of the login page"}' remind
check "English, case-insensitive" '{"prompt":"Add a BADGE to the list"}' remind
check "backend prompt"            '{"prompt":"Add a migration and run the tests"}' silent
check "word inside a word"        '{"prompt":"format the FormRequest and update information"}' silent
check "UI word only in cwd"       '{"cwd":"C:\\my-ui-app","prompt":"run the importer"}' silent
check "no prompt field"           '{"session_id":"x"}' silent
check "not JSON"                  'not json' silent
check "empty input"               '' silent

echo "ui-design-reminder: $PASS passed, $FAIL failed"
[[ $FAIL -eq 0 ]]
