import AppKit

/// Layer-backed container that re-resolves `windowBackgroundColor` dynamically across Light & Dark appearances.
private final class WindowBackgroundView: NSView {
    override var wantsUpdateLayer: Bool { true }

    override func updateLayer() {
        layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor
    }
}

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
        let root = WindowBackgroundView(frame: NSRect(x: 0, y: 0, width: 420, height: 180))
        root.wantsLayer = true

        let title = NSTextField(labelWithString: "License & CI Lease Settings")
        title.font = .boldSystemFont(ofSize: 15)
        title.textColor = .labelColor
        title.frame = NSRect(x: 20, y: 128, width: 380, height: 24)

        let captionText = "Ed25519 offline leases refresh automatically every 24 hours without touching Keychain."
        let caption = brokenContrast
            ? NSTextField(labelWithString: captionText)
            : NSTextField(wrappingLabelWithString: captionText)
        if brokenContrast {
            caption.lineBreakMode = .byTruncatingTail
        }
        let brokenCaptionColor = NSColor(name: nil) { appearance in
            let match = appearance.bestMatch(from: [.darkAqua, .aqua])
            if match == .darkAqua {
                return NSColor(srgbRed: 0.28, green: 0.28, blue: 0.30, alpha: 1.0) // ~1.5:1 on dark window
            }
            return NSColor(srgbRed: 0.68, green: 0.68, blue: 0.72, alpha: 1.0) // ~1.9:1 on light window
        }
        caption.font = .systemFont(ofSize: 12)
        caption.textColor = brokenContrast
            ? brokenCaptionColor
            : .labelColor // >= 12:1 WCAG AAA contrast in both Light & Dark appearances (PASS)
        caption.frame = NSRect(x: 20, y: 68, width: brokenContrast ? 240 : 380, height: brokenContrast ? 18 : 48)

        let button = NSButton(title: "Start 15-Day Free Trial", target: nil, action: nil)
        button.frame = NSRect(x: 20, y: 20, width: 220, height: 32)

        root.addSubview(title)
        root.addSubview(caption)
        root.addSubview(button)
        self.view = root
    }
}
