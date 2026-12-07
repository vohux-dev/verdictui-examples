import AppKit

/// Demonstrates headless AppKit NSViewController layout & WCAG contrast verification via `judge_appkit`.
public final class SettingsPanelViewController: NSViewController {
    private let brokenContrast: Bool

    public init(brokenContrast: Bool = false) {
        self.brokenContrast = brokenContrast
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    public override func loadView() {
        let root = NSView(frame: NSRect(x: 0, y: 0, width: 420, height: 180))
        root.wantsLayer = true
        root.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor

        let title = NSTextField(labelWithString: "License & CI Lease Settings")
        title.font = .boldSystemFont(ofSize: 15)
        title.frame = NSRect(x: 20, y: 128, width: 380, height: 24)

        let caption = NSTextField(wrappingLabelWithString: "Ed25519 offline leases refresh automatically every 24 hours without touching Keychain.")
        caption.font = .systemFont(ofSize: 12)
        caption.textColor = brokenContrast
            ? NSColor(srgbRed: 0.68, green: 0.68, blue: 0.72, alpha: 1.0) // ~2.2:1 contrast (FAIL)
            : .secondaryLabelColor
        caption.frame = NSRect(x: 20, y: 68, width: 380, height: 48)

        let button = NSButton(title: "Start 15-Day Free Trial", target: nil, action: nil)
        button.frame = NSRect(x: 20, y: 20, width: 220, height: 32)

        root.addSubview(title)
        root.addSubview(caption)
        root.addSubview(button)
        self.view = root
    }
}
