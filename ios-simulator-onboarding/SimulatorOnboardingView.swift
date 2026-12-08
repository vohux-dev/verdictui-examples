import SwiftUI

/// Reference iOS & visionOS onboarding surface verified via `verdictui simulator verify`
/// or `.verdictui/checks.json` (`"kind": "simulator"`).
///
/// Toggle `seedLowContrastAndTinyCTA = true` to reproduce deterministic `low-contrast`
/// and `tap-target` findings (`exit 1`) on a booted iPhone 16 Pro or Apple Vision Pro simulator.
public struct SimulatorOnboardingView: View {
    public var seedLowContrastAndTinyCTA: Bool = false

    public init(seedLowContrastAndTinyCTA: Bool = false) {
        self.seedLowContrastAndTinyCTA = seedLowContrastAndTinyCTA
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Deterministic UI Verification")
                .font(.title2.bold())
                .foregroundStyle(.primary)

            Text("Every SwiftUI, AppKit, Simulator, and Web surface is checked for overlap, truncation, 44pt tap targets, and WCAG AA contrast.")
                .font(.subheadline)
                .foregroundStyle(
                    seedLowContrastAndTinyCTA
                        ? Color(red: 0.78, green: 0.78, blue: 0.80)
                        : .secondary
                )

            Button(action: {}) {
                Text("Start 15-Day Free Trial")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: seedLowContrastAndTinyCTA ? 28 : 48)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(24)
    }
}
