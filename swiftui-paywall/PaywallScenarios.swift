import SwiftUI

public struct PaywallCardView: View {
    public let brokenLayout: Bool

    public init(brokenLayout: Bool = false) {
        self.brokenLayout = brokenLayout
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: brokenLayout ? -3 : 12) {
            Text("Start 15-Day Free Trial")
                .font(.headline)
                .foregroundStyle(.primary)
            Text("Developer plan: US$12/month or US$99/year for 3 Macs + CI.")
                .font(.subheadline)
                .foregroundStyle(.primary)
            Button("Continue") {}
                .frame(minWidth: 140, minHeight: brokenLayout ? 32 : 44)
                .buttonStyle(.borderedProminent)
        }
        .padding(20)
        .frame(width: 340)
    }
}
