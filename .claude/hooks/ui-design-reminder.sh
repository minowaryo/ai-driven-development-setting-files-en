#!/usr/bin/env bash
# ui-design-reminder.sh — UserPromptSubmit hook (.claude/settings.json).
# When the prompt looks like UI / UX work, adds a one-line pointer to .claude/rules/16-ui-design.md
# and docs/product/ui-guidelines.md, so they are read before a screen is designed, not only when a
# UI file is first opened (the rule's `paths` cover that). Adds context only: never blocks, prints
# nothing for other prompts. Bash builtins only — it runs on every prompt.

IFS= read -r -d '' input || true
prompt=${input#*\"prompt\":\"}
[[ $prompt == "$input" ]] && exit 0

shopt -s nocasematch
ja='画面|表示|デザイン|レイアウト|見た目|見やす|見にく|使いやす|使いにく|操作性|ボタン|フォーム|一覧|ページ|モック|スタイル|配色|アイコン|メニュー|ナビ|タブ|ダイアログ|モーダル|コンポーネント|フロント|バッジ|余白|フォント|文言|統一感|ダークモード|スマホ'
en='(^|[^a-z])(ui|ux|screens?|pages?|layouts?|styl(e|es|ing)|css|tailwind|components?|buttons?|forms?|modals?|dialogs?|menus?|navigation|sidebar|icons?|colou?rs?|mock-?ups?|front-?end|vue|react|blade|badges?|tabs?|dark mode|responsive|spacing|fonts?|typography|wording|usability)([^a-z]|$)'

if [[ $prompt =~ $ja || $prompt =~ $en ]]; then
  printf '%s' '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"UI/UX task: before designing or changing a screen, follow .claude/rules/16-ui-design.md and docs/product/ui-guidelines.md (read them now if not yet read in this session) and end with the rule'"'"'s Before reporting check. Ignore this if the task is not about the UI."}}'
fi
exit 0
