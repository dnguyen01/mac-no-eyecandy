#!/usr/bin/env bash
# mac-no-eyecandy.sh
# Turns off as much macOS visual effects as the "defaults" system allows:
# transparency, animations, Dock/Mission Control/Finder effects, screenshot shadow.
#
# Usage:
#   ./mac-no-eyecandy.sh                 apply
#   ./mac-no-eyecandy.sh --undo          revert everything this script sets (back to system defaults)
#
# Notes:
# - Liquid Glass: the hidden DisableSolarium flag was removed by Apple in macOS 26.1, so it is NOT
#   included. Use System Settings > Accessibility > Display > Reduce transparency instead.
# - Some users report typing/popup lag on macOS 26 when Reduce Motion is on. If you see that,
#   run --undo or remove the reduceMotion line below.
# - Window drop shadows have no "defaults" switch; they need a third-party tool (not included).
# - com.apple.universalaccess may need Terminal to have Full Disk Access on recent macOS.
#   If those lines fail, use System Settings > Accessibility > Display > Reduce transparency / Motion.
# - Some changes need a log out / log in to fully apply.

set -u

MODE="apply"
for arg in "$@"; do
  case "$arg" in
    --undo) MODE="undo" ;;
    -h|--help) sed -n '2,18p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg"; exit 1 ;;
  esac
done

# domain | key | type | value
SETTINGS=(
  # --- Transparency / tinting ---
  "com.apple.universalaccess|reduceTransparency|bool|true"
  "com.apple.universalaccess|increaseContrast|bool|true"
  "NSGlobalDomain|AppleReduceDesktopTinting|bool|true"
  "NSGlobalDomain|AppleEnableMenuBarTransparency|bool|false"

  # --- Motion ---
  "com.apple.universalaccess|reduceMotion|bool|true"

  # --- Window / app animations ---
  "NSGlobalDomain|NSAutomaticWindowAnimationsEnabled|bool|false"
  "NSGlobalDomain|NSWindowResizeTime|float|0.001"
  "NSGlobalDomain|NSScrollAnimationEnabled|bool|false"
  "NSGlobalDomain|NSScrollViewRubberbanding|bool|false"
  "NSGlobalDomain|NSDocumentRevisionsWindowTransformAnimation|bool|false"
  "NSGlobalDomain|NSToolbarFullScreenAnimationDuration|float|0"
  "NSGlobalDomain|NSBrowserColumnAnimationSpeedMultiplier|float|0"
  "NSGlobalDomain|QLPanelAnimationDuration|float|0"
  "NSGlobalDomain|NSInitialToolTipDelay|int|0"

  # --- Dock / Mission Control / Launchpad ---
  "com.apple.dock|launchanim|bool|false"
  "com.apple.dock|no-bouncing|bool|true"
  "com.apple.dock|mineffect|string|scale"
  "com.apple.dock|autohide-delay|float|0"
  "com.apple.dock|autohide-time-modifier|float|0"
  "com.apple.dock|expose-animation-duration|float|0"
  "com.apple.dock|springboard-show-duration|float|0"
  "com.apple.dock|springboard-hide-duration|float|0"
  "com.apple.dock|springboard-page-duration|float|0"

  # --- Finder ---
  "com.apple.finder|DisableAllAnimations|bool|true"

  # --- Mail ---
  "com.apple.Mail|DisableSendAnimations|bool|true"
  "com.apple.Mail|DisableReplyAnimations|bool|true"

  # --- Shadows (screenshots only; window shadows have no defaults key) ---
  "com.apple.screencapture|disable-shadow|bool|true"
)

fail=0
for entry in "${SETTINGS[@]}"; do
  IFS='|' read -r domain key type value <<<"$entry"
  if [ "$MODE" = "apply" ]; then
    defaults write "$domain" "$key" "-$type" "$value" 2>/dev/null \
      || { echo "  skipped (not permitted): $domain $key"; fail=1; }
  else
    defaults delete "$domain" "$key" 2>/dev/null || true
  fi
done

# On undo, also clear the Liquid Glass key if an earlier version of this script set it
if [ "$MODE" = "undo" ]; then
  defaults delete NSGlobalDomain com.apple.SwiftUI.DisableSolarium 2>/dev/null || true
fi

# Restart affected processes
for proc in Dock Finder SystemUIServer; do
  killall "$proc" 2>/dev/null || true
done

if [ "$MODE" = "apply" ]; then
  echo "Done. Log out and back in to fully apply."
  if [ "$fail" -eq 1 ]; then
    echo "Some universalaccess lines were skipped: enable Reduce transparency / Reduce motion / Increase contrast in System Settings > Accessibility > Display."
  fi
else
  echo "Reverted to system defaults. Log out and back in."
fi
