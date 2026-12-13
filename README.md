# VerdictUI Reference & CI Benchmark Suite (`vohux-dev/verdictui-examples`)

[![Verified by VerdictUI](https://img.shields.io/badge/Verified_by-VerdictUI-C9A84C?style=flat-square)](https://vohux.com/verdictui)

Runnable **SwiftUI**, **Headless AppKit (`NSViewController`)**, **iOS / visionOS Simulator (`xcrun simctl`)**, and **Web DOM** verification examples demonstrating how [VerdictUI](https://vohux.com/verdictui) catches geometric overlaps, truncated labels, tiny tap targets, offscreen focus traps, and WCAG contrast defects deterministically in CI via [`vohux-dev/verdictui-action@v1`](https://github.com/vohux-dev/verdictui-action).

## Included Surfaces

| Surface | Path | Seeded Defect Caught (`exit 1`) | Fixed State (`exit 0`) |
| :--- | :--- | :--- | :--- |
| **SwiftUI Paywall Sheet** | [`swiftui-paywall/`](swiftui-paywall/PaywallScenarios.swift) | `sibling-overlap` (`2.8pt` button overlap) & `tap-target` (`36x32pt`) | `PASS` (`44pt` vertical spacing & hit targets) |
| **Headless AppKit Settings** | [`appkit-settings/`](appkit-settings/SettingsViewController.swift) | `low-contrast` (`2.2:1` caption) & `truncation` | `PASS` (`>= 12:1` `.labelColor` contrast & wrapping label) |
| **iOS & visionOS Simulator** | [`ios-simulator-onboarding/`](ios-simulator-onboarding/SimulatorOnboardingView.swift) | `low-contrast` (`1.6:1` subtitle) & `tap-target` (`28pt` CTA) | `PASS` (`48pt` CTA & semantic `.secondary` contrast via `verdictui simulator verify`) |
| **Web Pricing & Drawer** | [`web-landing/`](web-landing/index.html) | `sibling-overlap`, `content-overlap` & `tap-target` (`10x10pt` in [`bug.html`](web-landing/bug.html)) | `PASS` (`min-height: 44px`, `hidden` closed drawer) |

## Quickstart

1. Install VerdictUI (`v2.1.0+`, unified notarized DMG + 3-step Setup Wizard) from [vohux.com/verdictui](https://vohux.com/verdictui) and start your 15-day free trial (inside the desktop Setup Wizard or via `verdictui licence trial`).
2. Scaffold `.verdictui/checks.json` automatically with `verdictui init --ci` (supports SwiftUI, AppKit, Qt/Electron/Tauri/Flutter `desktop`, Python/CLI `command_output`, and `package.json` `scripts.dev` `startCommand`/`readyUrl`), or serve `web-landing/` locally and run declared project checks (`exit 0` `PASS`):
   ```bash
   python3 -m http.server 4173 --bind 127.0.0.1 --directory web-landing &
   verdictui check --pretty
   ```
3. Run `verdictui web verify "file://$PWD/web-landing/bug.html" --pretty` to inspect the deterministic `FAIL` (`exit 1`) findings (`tap-target`, `sibling-overlap`, `content-overlap`).
4. Run the deterministic **4-Viewport Light/Dark Matrix** (`desktop-light` 1440×900, `desktop-dark` 1440×900, `tablet-light` 834×1112, `mobile-dark` 390×844) or `reduced-motion` preset across Web, SwiftUI, and AppKit targets:
   ```bash
   verdictui check --matrix --matrix-preset reduced-motion --sarif-out verdictui.sarif --junit-out verdictui-junit.xml
   ```
5. On any Mac with a booted iOS or visionOS simulator, list and verify the simulator framebuffer + Vision OCR + WCAG AA contrast tree directly:
   ```bash
   verdictui simulator list --pretty
   verdictui simulator verify --device booted --pretty
   ```
6. See [`.github/workflows/verdictui.yml`](.github/workflows/verdictui.yml) for `vohux-dev/verdictui-action@v1` (`v1.4.0+`) with inline GitHub diff annotations (`annotate: 'true'`), `matrix: 'four-viewport'`, `badge-file: .verdictui/badge.svg`, `sarif-file: verdictui.sarif`, `junit-file: verdictui-junit.xml`, `github/codeql-action/upload-sarif@v3` (GitHub Security tab integration), `auto-trial: 'true'`, and sticky PR verdict comments (`post-pr-comment: 'true'`).

## Add the `Verified by VerdictUI` Badge to Your Repository

Copy and paste into any adopting repository's `README.md` or pull request template:

```markdown
[![Verified by VerdictUI](https://img.shields.io/badge/Verified_by-VerdictUI-C9A84C?style=flat-square)](https://vohux.com/verdictui)
```
