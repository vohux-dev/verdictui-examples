# VerdictUI Reference & CI Benchmark Suite (`vohux-dev/verdictui-examples`)

[![Verified by VerdictUI](https://img.shields.io/badge/Verified_by-VerdictUI-C9A84C?style=flat-square)](https://vohux.com/verdictui)

Runnable **SwiftUI**, **Headless AppKit (`NSViewController`)**, and **Web DOM** verification examples demonstrating how [VerdictUI](https://vohux.com/verdictui) catches geometric overlaps, truncated labels, tiny tap targets, offscreen focus traps, and WCAG contrast defects deterministically in CI via [`vohux-dev/verdictui-action@v1`](https://github.com/vohux-dev/verdictui-action).

## Included Surfaces

| Surface | Path | Seeded Defect Caught (`exit 1`) | Fixed State (`exit 0`) |
| :--- | :--- | :--- | :--- |
| **SwiftUI Paywall Sheet** | [`swiftui-paywall/`](swiftui-paywall/PaywallScenarios.swift) | `sibling-overlap` (`2.8pt` button overlap) & `tap-target` (`36x32pt`) | `PASS` (`44pt` vertical spacing & hit targets) |
| **Headless AppKit Settings** | [`appkit-settings/`](appkit-settings/SettingsViewController.swift) | `low-contrast` (`2.2:1` caption) & `truncation` | `PASS` (`4.8:1` contrast & wrapping label) |
| **Web Pricing & Drawer** | [`web-landing/`](web-landing/index.html) | `tap-target` (`36x36px`) & offscreen focusable drawer (`bug.html`) | `PASS` (`min-height: 44px`, `hidden` closed drawer) |

## Quickstart

1. Install VerdictUI (`v1.4.1`) from [vohux.com/verdictui](https://vohux.com/verdictui) and start your 15-day no-card trial:
   `verdictui licence trial`
2. Run all declared checks locally:
   `verdictui check`
3. See [`.github/workflows/verdictui.yml`](.github/workflows/verdictui.yml) for sticky PR comment integration (`post-pr-comment: 'true'`).
