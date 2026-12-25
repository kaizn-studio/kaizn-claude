#!/bin/sh
# Tells Kaizn where a turn of Claude's stands. On your computer it runs
# the small program Kaizn keeps there, which tells the Kaizn you have open.
# In Claude Desktop's sandbox it keeps two empty marks per session in TMPDIR: a
# Kaizn tool was used, and the turn was handed back. When a turn used Kaizn
# and did not hand it back, it asks Claude once to call timeline_hand_back.
# It reads the hook input by key, sends nothing and reaches no network.
if [ -z "$CLAUDE_CODE_REMOTE" ]; then
  [ "$1" != mark ] || exit 0
  case "$(uname -s)" in
    Darwin) k="$HOME"'/Library/Application Support/kaizn-studio/outside-agents/kaizn-connect' ;;
    *) k="$HOME"'/AppData/Roaming/kaizn-studio/outside-agents/kaizn-connect.exe' ;;
  esac
  [ -f "$k" ] || exit 0
  exec "$k" hook claude-desktop "$1"
fi
in=$(mktemp) || exit 0
cat > "$in"
sid=$(sed -n 's/"tool_input".*//; s/.*"session_id" *: *"\([A-Za-z0-9_-]*\)".*/\1/p' "$in")
case "$sid" in ''|*[!A-Za-z0-9_-]*) rm -f "$in"; exit 0 ;; esac
m="${TMPDIR:-/tmp}/kaizn-gate-$sid"
case "$1" in
  mark)
    tool=$(sed -n 's/"tool_input".*//; s/.*"tool_name" *: *"\([^"]*\)".*/\1/p' "$in")
    rm -f "$in"
    case "$tool" in
      *[Kk]aizn?[Bb]eta*) ;;
      *[Kk]aizn?[Dd]ev*) ;;
      *[Kk]aizn*timeline_hand_back) touch "$m.handed" ;;
      *[Kk]aizn*) touch "$m.used"; rm -f "$m.handed" ;;
    esac
    ;;
  prompt)
    rm -f "$in" "$m.used" "$m.handed"
    ;;
  stop)
    if grep -q '"stop_hook_active" *: *true' "$in"; then rm -f "$in"; exit 0; fi
    rm -f "$in"
    if [ -e "$m.used" ] && [ ! -e "$m.handed" ]; then
      echo '{"decision":"block","reason":"Kaizn needs one closing step: call its timeline_hand_back tool with only your Kaizn `conversation` id, then end your turn without adding text."}'
    fi
    ;;
  *)
    rm -f "$in"
    ;;
esac
