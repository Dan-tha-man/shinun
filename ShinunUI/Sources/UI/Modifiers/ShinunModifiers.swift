//
//  ShinunModifiers.swift
//  UI
//
//  Created by Vladimir Gusev on 13.04.2026.
//

public import SwiftUI
public import Theme

// MARK: - Button Styles

public struct ShinunPrimaryButtonStyle: ButtonStyle {
    @Environment(\.palette) private var palette

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .shinunFont(.body)
            .foregroundStyle(.white)
            .padding(.vertical, ShinunSpacing.sm)
            .padding(.horizontal, 20)
            .background(palette.accent, in: Capsule())
            .shinunPressFeedback(configuration.isPressed)
    }
}

public struct ShinunSecondaryButtonStyle: ButtonStyle {
    @Environment(\.palette) private var palette

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .shinunFont(.body)
            .foregroundStyle(palette.accent)
            .padding(.vertical, ShinunSpacing.sm)
            .padding(.horizontal, 20)
            .background(
                Capsule().stroke(palette.accent, lineWidth: 1)
            )
            .shinunPressFeedback(configuration.isPressed)
    }
}

// MARK: - Status Tone

public enum ShinunStatusTone {
    case accent
    case positive
    case warning
    case danger
    case info
    case neutral

    fileprivate func foregroundColor(_ palette: Palette) -> Color {
        switch self {
        case .accent:   return palette.accent
        case .positive: return palette.positive
        case .warning:  return palette.warning
        case .danger:   return palette.danger
        case .info:     return palette.info
        case .neutral:  return palette.textSecondary
        }
    }

    fileprivate func toolbarForegroundColor(_ palette: Palette) -> Color {
        switch self {
        case .neutral: return palette.textPrimary
        default:       return foregroundColor(palette)
        }
    }
}

// MARK: - Status Message (centered Label + caption, used for empty states)

public struct ShinunStatusMessageView: View {
    @Environment(\.palette) private var palette
    let title: String
    let message: String
    let systemImage: String
    let tone: ShinunStatusTone

    public init(title: String, message: String, systemImage: String, tone: ShinunStatusTone) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.tone = tone
    }

    public var body: some View {
        VStack(spacing: ShinunSpacing.md) {
            Label(title, systemImage: systemImage)
                .shinunFont(.bodyEmphasis)
                .foregroundStyle(tone.foregroundColor(palette))

            Text(message)
                .shinunFont(.caption)
                .foregroundStyle(palette.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: 420)
        .padding(.horizontal, ShinunSpacing.lg)
    }
}

// MARK: - Toolbar / Capsule / Status modifiers

extension View {
    /// Styles a toolbar icon's chip chrome (size, background, border). Content-only —
    /// pair the enclosing `Button` with `.buttonStyle(.pressScale)` for
    /// press feedback; a `ViewModifier` applied to the label can't see `isPressed`.
    public func shinunToolbarIconButton(size: CGFloat = 32) -> some View {
        modifier(ShinunToolbarIconButtonModifier(size: size))
    }

    public func shinunToolbarTextButton(tone: ShinunStatusTone = .accent) -> some View {
        modifier(ShinunToolbarTextButtonModifier(tone: tone))
    }

    public func shinunCapsuleControl(horizontalPadding: CGFloat = ShinunSpacing.sm, verticalPadding: CGFloat = ShinunSpacing.sm) -> some View {
        modifier(ShinunCapsuleControlModifier(horizontalPadding: horizontalPadding, verticalPadding: verticalPadding))
    }

    public func shinunStatusText(_ tone: ShinunStatusTone, font: ShinunFont = .captionBold) -> some View {
        modifier(ShinunStatusTextModifier(tone: tone, font: font))
    }
}

private struct ShinunToolbarIconButtonModifier: ViewModifier {
    @Environment(\.palette) private var palette
    let size: CGFloat
    func body(content: Content) -> some View {
        content
            .frame(width: size, height: size)
            .foregroundStyle(palette.textPrimary)
            .background(palette.surfaceElevated)
            .overlay(
                RoundedRectangle(cornerRadius: ShinunRadius.control, style: .continuous)
                    .stroke(palette.border.opacity(0.28), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: ShinunRadius.control, style: .continuous))
    }
}

private struct ShinunToolbarTextButtonModifier: ViewModifier {
    @Environment(\.palette) private var palette
    let tone: ShinunStatusTone
    func body(content: Content) -> some View {
        content
            .tint(tone.toolbarForegroundColor(palette))
            .foregroundStyle(tone.toolbarForegroundColor(palette))
    }
}

private struct ShinunCapsuleControlModifier: ViewModifier {
    @Environment(\.palette) private var palette
    let horizontalPadding: CGFloat
    let verticalPadding: CGFloat
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
            .background(palette.surfaceElevated)
            .overlay(
                Capsule().stroke(palette.border.opacity(0.28), lineWidth: 1)
            )
            .clipShape(Capsule())
    }
}

private struct ShinunStatusTextModifier: ViewModifier {
    @Environment(\.palette) private var palette
    let tone: ShinunStatusTone
    let font: ShinunFont
    func body(content: Content) -> some View {
        content
            .shinunFont(font)
            .foregroundStyle(tone.foregroundColor(palette))
    }
}

// MARK: - Chrome elevation shadow (ring vs shadow)

extension View {
    /// Floating chrome (capsule/circle buttons, cover art) that needs the
    /// same ring-vs-shadow elevation switch `ShinunCard` uses internally, but
    /// doesn't fit `ShinunCard`'s padding+background shape. The caller still
    /// owns its own `.background(_:in:)`; this only adds the ring overlay
    /// (under `.ring` elevation) or the drop shadow (under `.shadow`
    /// elevation), clipped to `shape`.
    ///
    /// Lives here rather than at the call site because the design
    /// conformance guard bans raw `.shadow(` in every screen file — this
    /// is the one mechanism other views delegate to.
    ///
    /// `isEnabled: false` keeps the modifier applied and neutralises it, rather
    /// than letting callers drop it — see `ShinunChromeShadowModifier`.
    public func shinunChromeShadow<S: InsettableShape>(
        _ shape: S,
        radius: CGFloat = 4,
        x: CGFloat = 0,
        y: CGFloat = 2,
        opacity: Double = 0.08,
        isEnabled: Bool = true
    ) -> some View {
        modifier(
            ShinunChromeShadowModifier(
                shape: shape, radius: radius, x: x, y: y, opacity: opacity, isEnabled: isEnabled
            )
        )
    }

    /// `shinunChromeShadow`, but skipped on iOS 26 — the elevation partner for
    /// surfaces backed by `shinunMaterial(_:in:)`.
    ///
    /// On iOS 26 that surface is Liquid Glass, which draws its own edge and
    /// shading. Layering the elevation ring or drop shadow on top of it
    /// double-draws the boundary and makes the control read as a sticker
    /// pasted over the content rather than a lens onto it. Surfaces that are
    /// *not* material-backed (cover art, the stats tooltip) keep calling
    /// `shinunChromeShadow` directly — they need their elevation on every OS.
    public func shinunMaterialElevation<S: InsettableShape>(
        _ shape: S,
        radius: CGFloat = 4,
        x: CGFloat = 0,
        y: CGFloat = 2,
        opacity: Double = 0.08
    ) -> some View {
        modifier(ShinunMaterialElevationModifier(shape: shape, radius: radius, x: x, y: y, opacity: opacity))
    }
}

private struct ShinunMaterialElevationModifier<S: InsettableShape>: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    let shape: S
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
    let opacity: Double

    /// Mirrors `shinunMaterial`'s decision: Reduce Transparency swaps glass for
    /// an opaque surface even on iOS 26, and an opaque chip with no edge is
    /// exactly the legibility problem that setting exists to fix — so the ring
    /// comes back with it. Only drop elevation where glass really drew.
    ///
    /// Both inputs collapse to a `Bool` here, so the elevation is switched by
    /// *value*. Nothing in this file selects between two view structures.
    private var isGlassBacked: Bool {
        guard #available(iOS 26, *) else { return false }
        return !reduceTransparency
    }

    func body(content: Content) -> some View {
        content.shinunChromeShadow(
            shape, radius: radius, x: x, y: y, opacity: opacity, isEnabled: !isGlassBacked
        )
    }
}

private struct ShinunChromeShadowModifier<S: InsettableShape>: ViewModifier {
    @Environment(\.palette) private var palette
    let shape: S
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
    let opacity: Double
    let isEnabled: Bool

    private var isRing: Bool { palette.elevation == .ring }

    private var ringColor: Color {
        isEnabled && isRing ? palette.separator : .clear
    }

    private var shadowColor: Color {
        isEnabled && !isRing ? .black.opacity(opacity) : .clear
    }

    func body(content: Content) -> some View {
        // Ring and shadow are both applied unconditionally and neutralised with
        // `.clear`, rather than an `if` choosing which to attach. The shadow
        // already worked this way; the overlay didn't, and `palette.elevation`
        // flips whenever the user picks a theme — so that `if` was putting
        // `content` inside a `_ConditionalContent` whose branch changes at
        // runtime, discarding the subtree's identity for a decorative change.
        content
            .overlay { shape.strokeBorder(ringColor, lineWidth: 1) }
            .shadow(color: shadowColor, radius: radius, x: x, y: y)
    }
}
