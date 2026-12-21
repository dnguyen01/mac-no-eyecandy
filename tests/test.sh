#!/usr/bin/env bash
# Tests mac-no-eyecandy.sh with fake defaults/killall, so no real settings change.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

cat > "$tmp/defaults" <<'STUB'
#!/bin/sh
echo "$*" >> "$LOG"
[ -n "${DENY:-}" ] && [ "$2" = "$DENY" ] && exit 1
exit 0
STUB
printf '#!/bin/sh\nexit 0\n' > "$tmp/killall"
chmod +x "$tmp/defaults" "$tmp/killall"

failures=0
check() { # name, command...
  local name="$1"; shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; failures=$((failures+1)); fi
}
run() { # args for the script; sets $status and $out
  : > "$tmp/log"
  out="$(LOG="$tmp/log" PATH="$tmp:$PATH" bash "$root/mac-no-eyecandy.sh" "$@" 2>&1)"
  status=$?
}

run
awk '$1=="write"{print $2, $3}' "$tmp/log" | sort > "$tmp/written"
check "apply exits 0" test "$status" -eq 0
check "apply writes settings" test -s "$tmp/written"
check "apply writes no key twice" test -z "$(uniq -d "$tmp/written")"

run --undo
awk '$1=="delete"{print $2, $3}' "$tmp/log" | sort > "$tmp/deleted"
check "undo exits 0" test "$status" -eq 0
check "undo deletes every applied key" test -z "$(comm -23 "$tmp/written" "$tmp/deleted")"

DENY=com.apple.universalaccess run
check "denied keys are reported" grep -q "skipped (not permitted)" <<<"$out"
check "denied keys do not stop the rest" grep -q "com.apple.screencapture disable-shadow" "$tmp/log"

run --bogus
check "unknown option fails" test "$status" -ne 0
check "unknown option changes nothing" test ! -s "$tmp/log"

# Every applied key should be documented
missing=""
while read -r _ key; do
  grep -q -- "$key" "$root/COMMANDS.md" || missing="$missing $key"
done < "$tmp/written"
check "all keys are in COMMANDS.md:$missing" test -z "$missing"

echo "$failures failure(s)"
[ "$failures" -eq 0 ]
