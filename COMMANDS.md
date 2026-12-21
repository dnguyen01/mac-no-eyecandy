# Commands used by mac-no-eyecandy.sh

Every `defaults` setting the script applies, what it does, and where it comes from.
Status: **not tested on a Mac yet.** "Sourced" means a public page shows the key. "Unsourced" means I did not find a public page for it, so check it on your macOS version.

General docs:
- Settings database: https://macos-defaults.com/ (covers only a few of these keys)
- Apple, Reduce motion (GUI): https://support.apple.com/en-sg/guide/mac-help/mchlc03f57a1

Revert any single setting with `defaults delete <domain> <key>`, or revert all of them with `./mac-no-eyecandy.sh --undo`.

## Transparency and tinting

| Command | Effect | Source |
|---|---|---|
| `defaults write com.apple.universalaccess reduceTransparency -bool true` | Reduce transparency. May need Full Disk Access for Terminal, and may be ignored on newer macOS. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write com.apple.universalaccess increaseContrast -bool true` | Increase contrast (also turns on Reduce transparency in System Settings). | Unsourced as a command. The GUI behavior is described on [TidBITS Talk](https://talk.tidbits.com/t/how-to-turn-liquid-glass-into-a-solid-interface/32091). |
| `defaults write NSGlobalDomain AppleReduceDesktopTinting -bool true` | Stops windows taking a tint from the wallpaper. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write NSGlobalDomain AppleEnableMenuBarTransparency -bool false` | Opaque menu bar. Old key, likely a no-op on recent macOS. | [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5) |

## Motion

| Command | Effect | Source |
|---|---|---|
| `defaults write com.apple.universalaccess reduceMotion -bool true` | Reduce motion. One Apple forum user reports typing popup lag on macOS 26 with this on. | Unsourced as a command. GUI: [Apple guide](https://support.apple.com/en-sg/guide/mac-help/mchlc03f57a1). |

## Window and app animations

| Command | Effect | Source |
|---|---|---|
| `defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false` | No window open/close animations. | [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5), [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write NSGlobalDomain NSWindowResizeTime -float 0.001` | Near-instant window resize in Cocoa apps. | [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5) |
| `defaults write NSGlobalDomain NSScrollViewRubberbanding -bool false` | No rubber-band scrolling. The source writes `-int 0`. | [priezz gist](https://gist.github.com/priezz/b8260284f5c35edc95f331c9df9710a9) |
| `defaults write NSGlobalDomain QLPanelAnimationDuration -float 0` | Instant Quick Look. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write NSGlobalDomain NSInitialToolTipDelay -int 0` | No tooltip delay. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write NSGlobalDomain NSScrollAnimationEnabled -bool false` | No smooth-scroll animation. | Unsourced |
| `defaults write NSGlobalDomain NSDocumentRevisionsWindowTransformAnimation -bool false` | No document revisions animation. | Unsourced |
| `defaults write NSGlobalDomain NSToolbarFullScreenAnimationDuration -float 0` | No toolbar full-screen animation. | Unsourced |
| `defaults write NSGlobalDomain NSBrowserColumnAnimationSpeedMultiplier -float 0` | No Finder column-view animation. | Unsourced |

## Dock, Mission Control, Launchpad

| Command | Effect | Source |
|---|---|---|
| `defaults write com.apple.dock launchanim -bool false` | No bounce when opening apps. | [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5), [romanhaa gist](https://gist.github.com/romanhaa/9804183f242991007b316a59c4ba5e5a) |
| `defaults write com.apple.dock autohide-delay -float 0` | No delay before auto-hide Dock appears. | [macos-defaults.com](https://macos-defaults.com/dock/autohide-delay.html), [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write com.apple.dock autohide-time-modifier -float 0` | No Dock show/hide animation. | [macos-defaults.com](https://macos-defaults.com/dock/autohide-time-modifier.html), [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48) |
| `defaults write com.apple.dock mineffect -string scale` | Plain "scale" minimize effect. | [macos-defaults.com](https://macos-defaults.com/dock/mineffect.html) (I did not confirm the value `scale` on that page) |
| `defaults write com.apple.dock expose-animation-duration -float 0` | Faster Mission Control. Sources use 0.1. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48), [romanhaa gist](https://gist.github.com/romanhaa/9804183f242991007b316a59c4ba5e5a) |
| `defaults write com.apple.dock no-bouncing -bool true` | No Dock icon bouncing. | Unsourced |
| `defaults write com.apple.dock springboard-show-duration -float 0` | Launchpad show animation. Launchpad was replaced in macOS 26, so this may do nothing. | Unsourced |
| `defaults write com.apple.dock springboard-hide-duration -float 0` | Launchpad hide animation. See above. | Unsourced |
| `defaults write com.apple.dock springboard-page-duration -float 0` | Launchpad page animation. See above. | Unsourced |

## Finder and Mail

| Command | Effect | Source |
|---|---|---|
| `defaults write com.apple.finder DisableAllAnimations -bool true` | No Finder window or Get Info animations. | [olpia gist](https://gist.github.com/olpia/034010497c527c61dafee9fb517c9c48), [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5) |
| `defaults write com.apple.Mail DisableReplyAnimations -bool true` | No Mail reply animation. | [sickcodes gist](https://gist.github.com/sickcodes/912973b2153b0738ff97621cde4c2bb5) |
| `defaults write com.apple.Mail DisableSendAnimations -bool true` | No Mail send animation. | Unsourced (the gist snippet I saw shows only the reply key) |

## Shadows

| Command | Effect | Source |
|---|---|---|
| `defaults write com.apple.screencapture disable-shadow -bool true` | No shadow on window screenshots. Needs `killall SystemUIServer`. | [macos-defaults.com](https://macos-defaults.com/screenshots/disable-shadow.html), [aromig gist](https://gist.github.com/aromig/40415d0927fec1368d5275749d06327e) |

Window drop shadows have no `defaults` key. Third-party options: [toggle-osx-shadows](https://github.com/puffnfresh/toggle-osx-shadows) and [noshadows](https://github.com/macenhance/noshadows). I have not confirmed either works on current macOS.

## Not included

- `defaults write -g com.apple.SwiftUI.DisableSolarium -bool YES` (Liquid Glass off). Apple removed this flag in macOS 26.1, per [SolidGlass's changelog](https://mac.softpedia.com/progChangelog/SolidGlass-Changelog-143606.html).

## Restarts

`killall Dock Finder SystemUIServer`, then log out and back in.
