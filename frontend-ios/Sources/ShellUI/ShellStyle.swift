
import SwiftUI
import CoreText
#if os(iOS)
import UIKit
#endif

public enum ShellPalette {
    static var theme: ShellTheme { ShellSettingsStore.current.launcherTheme }

    /// Every theme is a dark one, as the app's Info.plist declares.
    public static var colorScheme: ColorScheme { .dark }

    public static var background: Color {
        switch theme {
        case .nx2apple: Color(red: 0.055, green: 0.055, blue: 0.06)
        case .cyberpunk: Color(red: 7.0 / 255, green: 4.0 / 255, blue: 18.0 / 255)
        case .nintendoSwitch: Color(red: 45.0 / 255, green: 45.0 / 255, blue: 45.0 / 255)
        }
    }
    public static var surface: Color {
        switch theme {
        case .nx2apple: Color(red: 0.10, green: 0.10, blue: 0.11)
        case .cyberpunk: Color(red: 24.0 / 255, green: 14.0 / 255, blue: 48.0 / 255)
        case .nintendoSwitch: Color(red: 56.0 / 255, green: 56.0 / 255, blue: 56.0 / 255)
        }
    }
    public static var raisedSurface: Color {
        switch theme {
        case .nx2apple: Color(red: 0.135, green: 0.135, blue: 0.15)
        case .cyberpunk: Color(red: 34.0 / 255, green: 21.0 / 255, blue: 74.0 / 255)
        case .nintendoSwitch: Color(red: 69.0 / 255, green: 69.0 / 255, blue: 69.0 / 255)
        }
    }
    public static var primaryText: Color {
        switch theme {
        case .nx2apple: Color(red: 0.96, green: 0.96, blue: 0.98)
        case .cyberpunk: Color(red: 255.0 / 255, green: 255.0 / 255, blue: 255.0 / 255)
        case .nintendoSwitch: Color(red: 255.0 / 255, green: 255.0 / 255, blue: 255.0 / 255)
        }
    }
    public static var secondaryText: Color {
        switch theme {
        case .nx2apple: Color(red: 0.70, green: 0.71, blue: 0.75)
        case .cyberpunk: Color(red: 190.0 / 255, green: 180.0 / 255, blue: 220.0 / 255)
        case .nintendoSwitch: Color(red: 200.0 / 255, green: 200.0 / 255, blue: 200.0 / 255)
        }
    }
    public static var tertiaryText: Color {
        switch theme {
        case .nx2apple: Color(red: 0.50, green: 0.52, blue: 0.57)
        case .cyberpunk: Color(red: 0.52, green: 0.46, blue: 0.62)
        case .nintendoSwitch: Color(red: 168.0 / 255, green: 168.0 / 255, blue: 168.0 / 255)
        }
    }
    public static var softFill: Color {
        switch theme {
        case .nx2apple: Color.white.opacity(0.055)
        case .cyberpunk: Color(red: 0.19, green: 0.10, blue: 0.30).opacity(0.7)
        case .nintendoSwitch: Color.white.opacity(0.07)
        }
    }
    public static var cardBorder: Color {
        switch theme {
        case .nx2apple: Color.white.opacity(0.10)
        case .cyberpunk: Color(red: 0.0 / 255, green: 240.0 / 255, blue: 255.0 / 255).opacity(0.9)
        case .nintendoSwitch: Color(red: 0.0 / 255, green: 195.0 / 255, blue: 227.0 / 255).opacity(0.85)
        }
    }
    public static var cream: Color {
        switch theme {
        case .nx2apple: Color(red: 1, green: 0.94, blue: 0.84)
        case .cyberpunk: Color(red: 252.0 / 255, green: 238.0 / 255, blue: 10.0 / 255)
        case .nintendoSwitch: Color(red: 255.0 / 255, green: 95.0 / 255, blue: 102.0 / 255)
        }
    }
    public static var controlTint: Color {
        switch theme {
        case .nx2apple: cream
        case .cyberpunk: Color(red: 0.0 / 255, green: 240.0 / 255, blue: 255.0 / 255)
        case .nintendoSwitch: Color(red: 0.0 / 255, green: 195.0 / 255, blue: 227.0 / 255)
        }
    }
    public static var buttonText: Color { theme == .nintendoSwitch ? Color(red: 30.0 / 255, green: 30.0 / 255, blue: 30.0 / 255) : .black }
    static var sectionText: Color {
        theme == .nintendoSwitch ? primaryText : cream.opacity(0.82)
    }
    static var badgeBackground: Color {
        switch theme {
        case .nx2apple: Color.black
        case .cyberpunk: Color(red: 0.08, green: 0.035, blue: 0.13)
        case .nintendoSwitch: surface
        }
    }
    static var artScrim: Color { Color.black }
    static var modalOverlay: Color {
        Color.black.opacity(0.62)
    }
    public static var ready: Color { Color(red: 0.25, green: 0.84, blue: 0.47) }
    public static var attention: Color {
        switch theme {
        case .nx2apple: Color(red: 1, green: 0.78, blue: 0.24)
        case .cyberpunk: Color(red: 255.0 / 255, green: 35.0 / 255, blue: 140.0 / 255)
        case .nintendoSwitch: Color(red: 255.0 / 255, green: 122.0 / 255, blue: 128.0 / 255)
        }
    }
    public static var muted: Color {
        switch theme {
        case .nx2apple: Color(red: 0.57, green: 0.58, blue: 0.61)
        case .cyberpunk: Color(red: 0.62, green: 0.55, blue: 0.74)
        case .nintendoSwitch: Color(red: 168.0 / 255, green: 168.0 / 255, blue: 168.0 / 255)
        }
    }
    public static var dragon: Color { Color(red: 1, green: 0.72, blue: 0.12) }
    public static var switchRed: Color { Color(red: 1, green: 95.0 / 255, blue: 102.0 / 255) }
    public static var switchBlue: Color { Color(red: 0, green: 195.0 / 255, blue: 227.0 / 255) }
    public static var cyberPurple: Color { Color(red: 176.0 / 255, green: 38.0 / 255, blue: 255.0 / 255) }
    static var brandComponents: [(CGFloat, CGFloat, CGFloat)] {
        switch theme {
        case .nx2apple:
            [(1.00, 0.22, 0.28), (1.00, 0.53, 0.16), (1.00, 0.82, 0.18), (0.24, 0.82, 0.39),
             (0.15, 0.72, 0.96), (0.36, 0.38, 0.98), (0.75, 0.32, 0.91), (1.00, 0.22, 0.28)]
        case .cyberpunk:
            [(0.16, 0.95, 1), (0.83, 0.27, 1), (1, 0.19, 0.65), (0.16, 0.95, 1)]
        case .nintendoSwitch:
            [(1, 0.37, 0.40), (1, 1, 1), (0, 0.76, 0.89), (1, 0.37, 0.40)]
        }
    }
    public static var brandColors: [Color] {
        brandComponents.map { Color(red: $0.0, green: $0.1, blue: $0.2) }
    }
    /// Hairlines between rows and around cards.
    static var hairline: Color {
        switch theme {
        case .nx2apple: Color.white.opacity(0.08)
        case .cyberpunk: Color(red: 0.33, green: 0.18, blue: 0.50).opacity(0.72)
        case .nintendoSwitch: Color.white.opacity(0.16)
        }
    }

    /// The outer frame of a group. Switch splits it like a pair of Joy-Con: blue on the left, red on the right.
    static var groupFrame: AnyShapeStyle {
        switch theme {
        case .nx2apple: AnyShapeStyle(cardBorder)
        case .cyberpunk:
            AnyShapeStyle(LinearGradient(
                colors: [cyberPurple, cream, cyberPurple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
        case .nintendoSwitch:
            AnyShapeStyle(LinearGradient(stops: [
                .init(color: switchBlue, location: 0), .init(color: switchBlue, location: 0.5),
                .init(color: switchRed, location: 0.5), .init(color: switchRed, location: 1)
            ], startPoint: .leading, endPoint: .trailing))
        }
    }
    /// The face and edge of a floating card: a list of choices, the button mapping, the button test.
    static var modalCardFill: Color { theme == .nx2apple ? Color(red: 0.075, green: 0.075, blue: 0.082) : surface }
    static var modalCardFrame: AnyShapeStyle { theme == .nx2apple ? AnyShapeStyle(primaryText.opacity(0.10)) : groupFrame }

    @MainActor static func configureNativeAppearance() {
        #if os(iOS)
        let segments = UISegmentedControl.appearance()
        segments.selectedSegmentTintColor = UIColor(controlTint)
        let selectedText = UIColor(buttonText)
        let normalText = UIColor(secondaryText)
        segments.setTitleTextAttributes([.foregroundColor: normalText], for: .normal)
        segments.setTitleTextAttributes([.foregroundColor: selectedText], for: .selected)
        #endif
    }
}

/// Detail-screen tokens keep the PDF review palette separate from the launcher-wide theme treatment.
enum GameDetailPalette {
    static var theme: ShellTheme { ShellSettingsStore.current.launcherTheme }

    static var background: Color {
        switch theme {
        case .nx2apple: ShellPalette.background
        case .cyberpunk: rgb(0x070412)
        case .nintendoSwitch: rgb(0x2D2D2D)
        }
    }

    static var surface: Color {
        switch theme {
        case .nx2apple: ShellPalette.surface
        case .cyberpunk: rgb(0x180E30)
        case .nintendoSwitch: rgb(0x383838)
        }
    }

    static var primaryText: Color {
        switch theme {
        case .nx2apple: ShellPalette.primaryText
        case .cyberpunk: rgb(0xFFFFFF)
        case .nintendoSwitch: rgb(0xFFFFFF)
        }
    }

    static var secondaryText: Color {
        switch theme {
        case .nx2apple: ShellPalette.secondaryText
        case .cyberpunk: rgb(0xBEB4DC)
        case .nintendoSwitch: rgb(0xC8C8C8)
        }
    }

    static var accent: Color {
        switch theme {
        case .nx2apple: ShellPalette.controlTint
        case .cyberpunk: rgb(0x00F0FF)
        case .nintendoSwitch: rgb(0x00C3E3)
        }
    }

    static var danger: Color {
        switch theme {
        case .nx2apple: ShellPalette.attention
        case .cyberpunk: rgb(0xFF238C)
        case .nintendoSwitch: rgb(0xFF7A80)
        }
    }

    static var primaryAction: Color {
        switch theme {
        case .nx2apple: ShellPalette.cream
        case .cyberpunk: rgb(0xFCEE0A)
        case .nintendoSwitch: rgb(0xFF5F66)
        }
    }

    static var primaryActionText: Color { theme == .nintendoSwitch ? rgb(0x1E1E1E) : theme == .cyberpunk ? rgb(0x070412) : ShellPalette.buttonText }
    static var selectedControlText: Color { theme == .nintendoSwitch ? rgb(0x1E1E1E) : theme == .cyberpunk ? rgb(0x070412) : ShellPalette.buttonText }
    static var hairline: Color {
        switch theme {
        case .nx2apple: ShellPalette.cardBorder
        case .cyberpunk: rgb(0x00F0FF).opacity(0.75)
        case .nintendoSwitch: rgb(0x00C3E3).opacity(0.56)
        }
    }
    static var colorScheme: ColorScheme { .dark }
    static var shadow: Color { theme == .cyberpunk ? rgb(0x00F0FF).opacity(0.26) : .clear }
    static var controlTrack: Color { theme == .cyberpunk ? rgb(0xBEB4DC).opacity(0.28) : Color.white.opacity(0.22) }

    static var itemFill: Color { theme == .cyberpunk ? rgb(0x22154A) : rgb(0x454545) }
    static var itemBorder: Color { theme == .cyberpunk ? rgb(0x00F0FF).opacity(0.5) : rgb(0x727272) }

    private static func rgb(_ value: UInt32) -> Color {
        Color(red: Double((value >> 16) & 0xff) / 255,
              green: Double((value >> 8) & 0xff) / 255,
              blue: Double(value & 0xff) / 255)
    }
}

/// Cyberpunk cards cut the top-left and bottom-right corners; Switch cards keep the PDF's 15 pt radius.
struct GameDetailCardShape: Shape {
    var theme: ShellTheme = GameDetailPalette.theme

    func path(in rect: CGRect) -> Path {
        if theme == .nintendoSwitch {
            return RoundedRectangle(cornerRadius: 15, style: .continuous).path(in: rect)
        }
        if theme != .cyberpunk {
            return RoundedRectangle(cornerRadius: 16, style: .continuous).path(in: rect)
        }
        let cut = min(11, min(rect.width, rect.height) * 0.22)
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + cut, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - cut))
        path.addLine(to: CGPoint(x: rect.maxX - cut, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + cut))
        path.closeSubpath()
        return path
    }
}

/// The inner frame of one setting inside a group's outer card.
struct GameDetailInnerItem: ViewModifier {
    var enabled = true

    func body(content: Content) -> some View {
        let theme = GameDetailPalette.theme
        if theme == .nx2apple || !enabled {
            content
        } else {
            let shape = GameDetailCardShape(theme: theme)
            content
                .padding(.horizontal, 12)
                .padding(.vertical, 9)
                .frame(maxWidth: .infinity, minHeight: 46, alignment: .leading)
                .background(shape.fill(GameDetailPalette.itemFill))
                .overlay(shape.stroke(GameDetailPalette.itemBorder, lineWidth: 1))
        }
    }
}

extension View {
    func gameDetailItem() -> some View { modifier(GameDetailInnerItem()) }
}

struct GameDetailCardStyle: ViewModifier {
    var padding: CGFloat = 16
    var accent: Color = GameDetailPalette.accent

    func body(content: Content) -> some View {
        let shape = GameDetailCardShape()
        let theme = GameDetailPalette.theme
        let stroke: AnyShapeStyle
        if theme == .nx2apple {
            stroke = AnyShapeStyle(ShellPalette.cardBorder)
        } else if theme == .cyberpunk || (theme == .nintendoSwitch && accent == GameDetailPalette.accent) {
            stroke = ShellPalette.groupFrame
        } else {
            stroke = AnyShapeStyle(accent)
        }
        content
            .padding(padding)
            .background(shape.fill(GameDetailPalette.surface))
            .overlay(shape.stroke(stroke, lineWidth: GameDetailPalette.theme == .cyberpunk ? 1.5 : 1.1))
            .shadow(color: GameDetailPalette.shadow, radius: GameDetailPalette.theme == .cyberpunk ? 7 : 0)
    }
}

/// A bordered, button-like face around a game's selected option or segmented choices.
struct GameDetailChoiceChrome: ViewModifier {
    var enabled: Bool

    func body(content: Content) -> some View {
        if enabled {
            let theme = GameDetailPalette.theme
            let shape = GameDetailCardShape(theme: theme)
            let themed = theme != .nx2apple
            content
                .padding(.horizontal, 7)
                .padding(.vertical, 4)
                .background(shape.fill(themed ? GameDetailPalette.background : GameDetailPalette.surface))
                .overlay(shape.stroke(themed ? GameDetailPalette.itemBorder : ShellPalette.cardBorder, lineWidth: themed ? 1 : 1.2))
        } else {
            content
        }
    }
}

extension View {
    func gameDetailCard(padding: CGFloat = 16, accent: Color = GameDetailPalette.accent) -> some View {
        modifier(GameDetailCardStyle(padding: padding, accent: accent))
    }

    func gameDetailChoiceChrome(enabled: Bool = true) -> some View {
        modifier(GameDetailChoiceChrome(enabled: enabled))
    }
}

private struct GameDetailThemeScopeKey: EnvironmentKey {
    static let defaultValue = false
}

extension EnvironmentValues {
    var gameDetailThemeScope: Bool {
        get { self[GameDetailThemeScopeKey.self] }
        set { self[GameDetailThemeScopeKey.self] = newValue }
    }
}

struct GameDetailStateBadge: View {
    let state: GameState

    var body: some View {
        if let warning = state.artworkWarning {
            if GameDetailPalette.theme == .nx2apple {
                AlertStateChip(state: state)
            } else {
                let shape = GameDetailCardShape(theme: GameDetailPalette.theme)
                HStack(spacing: 6) {
                    Circle().fill(GameDetailPalette.danger).frame(width: 6, height: 6).accessibilityHidden(true)
                    Text(warning).shellText(11, .semibold, relativeTo: .caption).lineLimit(1)
                }
                .foregroundStyle(GameDetailPalette.danger)
                .padding(.horizontal, 9).padding(.vertical, 5)
                .background(shape.fill(GameDetailPalette.danger.opacity(GameDetailPalette.theme == .cyberpunk ? 0.12 : 0.08)))
                .overlay(shape.stroke(GameDetailPalette.danger.opacity(0.85), lineWidth: 1))
                .accessibilityElement(children: .combine)
            }
        }
    }
}

struct GameDetailActionButtonStyle: ButtonStyle {
    var destructive = false
    var prominent = false
    var fills = true
    @Environment(\.isEnabled) private var enabled

    func makeBody(configuration: Configuration) -> some View {
        let theme = GameDetailPalette.theme
        let shape = GameDetailCardShape(theme: theme)
        let fill = prominent ? (destructive ? GameDetailPalette.danger : GameDetailPalette.primaryAction) : GameDetailPalette.surface
        let ink = prominent ? GameDetailPalette.primaryActionText : (destructive ? GameDetailPalette.danger : GameDetailPalette.primaryText)
        let border = theme == .nx2apple
            ? AnyShapeStyle(destructive ? GameDetailPalette.danger : GameDetailPalette.accent)
            : ShellPalette.groupFrame
        configuration.label
            .shellType(prominent ? ShellType.primaryButton : ShellType.button)
            .lineLimit(1)
            .minimumScaleFactor(0.78)
            .padding(.horizontal, 14)
            .frame(maxWidth: fills ? .infinity : nil, minHeight: prominent ? 50 : 44)
            .foregroundStyle(ink)
            .background(shape.fill(fill.opacity(configuration.isPressed ? 0.82 : 1)))
            .overlay(shape.stroke(border, lineWidth: prominent ? 1.8 : 1.4))
            .shadow(color: GameDetailPalette.shadow, radius: theme == .cyberpunk ? 6 : 0)
            .opacity(enabled ? 1 : 0.42)
            .contentShape(shape)
    }
}

public enum ShellStrings {
    /// Visual QA renders one language's `.lproj` whatever the Mac's language is. Nil in the app.
    nonisolated(unsafe) static var captureBundle: Bundle?
    public static var bundle: Bundle { captureBundle ?? .module }
    static func text(_ key: String.LocalizationValue) -> String { String(localized: key, bundle: bundle) }

    /// A text of a game's `launcher.json` (section, label, note, option label) in the player's language. The file is English and
    /// not ours to change, so the catalog is keyed by that English text. The key is used as it is (a `%` in a note is not a format).
    /// A text with no entry, and an empty one, stays as it is: the player reads English, never a key. `bundle` is a language's
    /// `.lproj` in tests.
    public static func setting(_ text: String, bundle: Bundle = ShellStrings.bundle) -> String {
        text.isEmpty ? text : bundle.localizedString(forKey: text, value: text, table: nil)
    }
}

@MainActor public enum ShellFonts {
    /// Register just the bundled font. No game or user files are accessed.
    private static let registered: Bool = {
        guard let url = Bundle.module.url(forResource: "Manrope", withExtension: "ttf") else { return false }
        var error: Unmanaged<CFError>?
        if CTFontManagerRegisterFontsForURL(url as CFURL, .process, &error) { return true }
        return (CTFontManagerCopyAvailablePostScriptNames() as? [String])?.contains("Manrope") == true
    }()
    /// Manrope that follows Dynamic Type.
    public static func font(_ size: CGFloat, weight: Font.Weight = .regular, relativeTo: Font.TextStyle = .body) -> Font {
        if registered { return .custom("Manrope", size: size, relativeTo: relativeTo).weight(weight) }
        return .system(relativeTo).weight(weight)
    }
    /// Manrope at a fixed size, for lettering that belongs to a picture rather than to the interface.
    static func fixed(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        if registered { return .custom("Manrope", fixedSize: size).weight(weight) }
        return .system(size: size, weight: weight)
    }
}

extension View {
    func shellText(_ size: CGFloat = 15, _ weight: Font.Weight = .regular, relativeTo: Font.TextStyle = .body) -> some View {
        font(ShellFonts.font(size, weight: weight, relativeTo: relativeTo))
    }
    /// A settings group: the surface colour with a 1 pt hairline, as on the Mac.
    func shellCard(padding: CGFloat = 18) -> some View {
        self.padding(padding)
            .background(ShellPalette.surface, in: GameDetailCardShape(theme: ShellPalette.theme))
            .overlay(GameDetailCardShape(theme: ShellPalette.theme).stroke(ShellPalette.groupFrame, lineWidth: ShellPalette.theme == .nx2apple ? 1 : 1.5))
            .shadow(color: ShellPalette.theme == .cyberpunk ? ShellPalette.controlTint.opacity(0.3) : .clear, radius: 6)
    }
}

/// A text role: Manrope at a size and weight, scaled with Dynamic Type through its text style, and its tracking.
struct TypeRole {
    let size: CGFloat
    let weight: Font.Weight
    let style: Font.TextStyle
    var tracking: CGFloat = 0
}

/// The type scale, derived from the Mac launcher's (frontend/Sources): the same face from the same file,
/// the same weight for the same role, the same tracking for capitals, sizes adapted to iOS. Every role scales with
/// Dynamic Type through its text style.
///
/// | Role | Mac | iOS |
/// | --- | --- | --- |
/// | Hero title | heavy, up to 68, tracking -1.6 | heavy 32 (24 folded, 34 iPad), -0.024 per pt |
/// | Cover Flow title | console title, bold 36, -1.6 | bold 28 (20 on a phone on its side) |
/// | Page title (settings, controllers) | heavy 26, -0.6 | heavy 26, -0.6 |
/// | Section capitals | console label, semibold 14, tracking 2 | semibold 11.5, tracking 1.6 |
/// | Status eyebrow | bold 12, tracking 1.3 | bold 11.5, tracking 1.3 |
/// | Status | medium 13 | medium 12.5 |
/// | Card title | semibold 16 | semibold 14.5 |
/// | Setting label | medium 14 | medium 15 |
/// | Note | regular 12 | regular 12.5 |
/// | Meta line | regular 13 | regular 13 |
/// | Button | semibold 13 | semibold 14 |
/// | Primary button | bold 18 | bold 17 |
enum ShellType {
    static func heroTitle(_ size: CGFloat) -> TypeRole { TypeRole(size: size, weight: .heavy, style: .largeTitle, tracking: -size * 0.024) }
    static func flowTitle(_ size: CGFloat) -> TypeRole { TypeRole(size: size, weight: .bold, style: .title, tracking: -size * 0.04) }
    static let pageTitle = TypeRole(size: 26, weight: .heavy, style: .title, tracking: -0.6)
    static let sectionCaps = TypeRole(size: 11.5, weight: .semibold, style: .caption, tracking: 1.6)
    static let eyebrow = TypeRole(size: 11.5, weight: .bold, style: .caption, tracking: 1.3)
    static let status = TypeRole(size: 12.5, weight: .medium, style: .caption)
    static let cardTitle = TypeRole(size: 14.5, weight: .semibold, style: .subheadline)
    static let settingLabel = TypeRole(size: 15, weight: .medium, style: .body)
    static let note = TypeRole(size: 12.5, weight: .regular, style: .footnote)
    static let meta = TypeRole(size: 13, weight: .regular, style: .footnote)
    static let body = TypeRole(size: 14.5, weight: .regular, style: .body)
    static let button = TypeRole(size: 14, weight: .semibold, style: .body)
    static let primaryButton = TypeRole(size: 17, weight: .bold, style: .headline)
}

extension View {
    func shellType(_ role: TypeRole) -> some View {
        font(ShellFonts.font(role.size, weight: role.weight, relativeTo: role.style)).tracking(role.tracking)
    }
}

/// The small cream capitals that open a section, such as YOUR GAMES.
struct SectionHeading: View {
    let title: String
    var trailing: String? = nil
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title.uppercased()).shellType(ShellType.sectionCaps)
                .foregroundStyle(ShellPalette.sectionText).accessibilityAddTraits(.isHeader)
            if let trailing {
                Spacer(minLength: 8)
                Text(trailing).shellText(12, .medium, relativeTo: .caption).monospacedDigit().foregroundStyle(ShellPalette.primaryText.opacity(0.60))
            }
        }
    }
}

/// The original rainbow Long Trần Port text used in the library and settings, without an image behind it.
struct RainbowPortTitle: View {
    var compact = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let colors: [Color] = [
        Color(red: 1.00, green: 0.22, blue: 0.28),
        Color(red: 1.00, green: 0.53, blue: 0.16),
        Color(red: 1.00, green: 0.82, blue: 0.18),
        Color(red: 0.24, green: 0.82, blue: 0.39),
        Color(red: 0.15, green: 0.72, blue: 0.96),
        Color(red: 0.36, green: 0.38, blue: 0.98),
        Color(red: 0.75, green: 0.32, blue: 0.91),
        Color(red: 1.00, green: 0.22, blue: 0.28),
    ]

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: reduceMotion)) { context in
            let phase = CGFloat(reduceMotion ? 0 : context.date.timeIntervalSinceReferenceDate
                .truncatingRemainder(dividingBy: 3.0) / 3.0)
            let title = ShellStrings.text("Long Trần Port")
            let renderedTitle = compact ? title.uppercased() : title
            let titleFont = compact
                ? ShellFonts.font(ShellType.sectionCaps.size, weight: .semibold, relativeTo: .caption)
                : ShellFonts.font(17, weight: .bold, relativeTo: .headline)
            let tracking = compact ? ShellType.sectionCaps.tracking : 0
            Text(renderedTitle)
                .font(titleFont)
                .tracking(tracking)
                .foregroundStyle(LinearGradient(
                    colors: colors,
                    startPoint: UnitPoint(x: phase - 0.5, y: 0.5),
                    endPoint: UnitPoint(x: phase + 1.5, y: 0.5)
                ))
                .overlay {
                    if !reduceMotion {
                        GeometryReader { geometry in
                            LinearGradient(
                                colors: [.clear, .white.opacity(0.9), .clear],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                            .frame(width: max(24, geometry.size.width * 0.35))
                            .offset(x: phase * geometry.size.width * 1.65 - geometry.size.width * 0.35)
                            .mask(Text(renderedTitle).font(titleFont).tracking(tracking))
                        }
                        .clipped()
                        .accessibilityHidden(true)
                    }
                }
                .accessibilityLabel(title)
                .accessibilityAddTraits(.isHeader)
        }
    }
}

enum ShellButtonForm {
    case rounded(CGFloat)
    case pill
    case icon
}

enum ShellButtonAccent: Equatable {
    case standard
    case red
    case blue
    case pink
}

struct ShellButtonShape: Shape {
    let form: ShellButtonForm
    let theme: ShellTheme

    func path(in rect: CGRect) -> Path {
        if theme == .cyberpunk {
            let cut = min(min(rect.width, rect.height) * 0.27, 12)
            var path = Path()
            path.move(to: CGPoint(x: rect.minX + cut, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - cut))
            path.addLine(to: CGPoint(x: rect.maxX - cut, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + cut))
            path.closeSubpath()
            return path
        }
        return switch form {
        case .rounded(let radius): RoundedRectangle(cornerRadius: radius, style: .continuous).path(in: rect)
        case .pill: Capsule().path(in: rect)
        case .icon: Circle().path(in: rect)
        }
    }
}

/// A theme-specific button face: original soft panels, beveled neon cyberpunk, or split Switch red/blue.
struct ShellButtonChrome: View {
    let form: ShellButtonForm
    var pressed = false
    var prominent = false
    var destructive = false
    var accent = ShellButtonAccent.standard
    private var theme: ShellTheme { ShellPalette.theme }
    private var shape: ShellButtonShape { ShellButtonShape(form: form, theme: theme) }
    private var accentColor: Color {
        switch (theme, accent) {
        case (.nintendoSwitch, .red), (.nintendoSwitch, .pink): ShellPalette.switchRed
        case (.nintendoSwitch, .standard), (.nintendoSwitch, .blue): ShellPalette.switchBlue
        case (.cyberpunk, .red), (.cyberpunk, .pink): ShellPalette.attention
        case (.cyberpunk, .standard): ShellPalette.cyberPurple
        case (.cyberpunk, .blue): ShellPalette.controlTint
        case (.nx2apple, _): ShellPalette.cream
        }
    }

    @ViewBuilder var body: some View {
        switch theme {
        case .nx2apple:
            shape.fill(prominent ? (destructive ? Color(red: 0.86, green: 0.25, blue: 0.24) : ShellPalette.cream)
                         : (destructive ? DeleteStyle.red.opacity(pressed ? 0.28 : 0.16) : ShellPalette.primaryText.opacity(pressed ? 0.13 : 0.055)))
                .overlay(shape.stroke(ShellPalette.primaryText.opacity(prominent ? 0.14 : 0.10), lineWidth: 1))
        case .cyberpunk:
            let border = LinearGradient(
                colors: destructive
                    ? [ShellPalette.attention, ShellPalette.cyberPurple]
                    : [ShellPalette.cyberPurple, ShellPalette.cream, ShellPalette.cyberPurple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Group {
                if prominent {
                    shape.fill(destructive ? ShellPalette.attention : ShellPalette.cream)
                } else {
                    shape.fill(LinearGradient(
                        colors: destructive ? [Color(red: 0.20, green: 0.035, blue: 0.14), Color(red: 0.10, green: 0.025, blue: 0.12)]
                            : [Color(red: 0.045, green: 0.055, blue: 0.15), Color(red: 0.10, green: 0.025, blue: 0.16)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                }
            }
                .overlay(shape.stroke(
                    border,
                    lineWidth: prominent ? 1.8 : 1.1
                ))
                .overlay(alignment: .topLeading) {
                    Rectangle()
                        .fill(destructive ? ShellPalette.attention : ShellPalette.cyberPurple)
                        .frame(width: prominent ? 25 : 15, height: 1.5)
                        .padding(.leading, 9)
                        .padding(.top, 4)
                }
                .shadow(color: (destructive ? ShellPalette.attention : ShellPalette.cyberPurple).opacity(pressed ? 0.2 : 0.4), radius: prominent ? 6 : 3)
        case .nintendoSwitch:
            let side = destructive || accent == .red || accent == .pink ? ShellPalette.switchRed : ShellPalette.switchBlue
            ZStack {
                shape.fill(prominent ? ShellPalette.cream : GameDetailPalette.itemFill)
                shape.fill(Color.white.opacity(pressed ? 0.10 : 0))
                shape.stroke(prominent ? ShellPalette.cream : side, lineWidth: 1.5)
            }
        }
    }
}

/// The secondary action button, with the original panel or the selected theme's custom face.
struct ShellButtonStyle: ButtonStyle {
    /// Take all the width offered, as the buttons inside a settings card do.
    var fills = false
    var prominent = false
    /// Red type for an action that removes something.
    var destructive = false
    var accent = ShellButtonAccent.standard
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration: Configuration) -> some View {
        let theme = ShellPalette.theme
        let form = ShellButtonForm.rounded(9)
        configuration.label.shellType(ShellType.button).lineLimit(1)
            .padding(.horizontal, 14).frame(maxWidth: fills ? .infinity : nil, minHeight: 44)
            .foregroundStyle(prominent ? ShellPalette.buttonText : (destructive ? DeleteStyle.red : ShellPalette.primaryText.opacity(0.92)))
            .background { ShellButtonChrome(form: form, pressed: configuration.isPressed, prominent: prominent, destructive: destructive, accent: accent) }
            .opacity(enabled ? 1 : 0.4)
            .contentShape(ShellButtonShape(form: form, theme: theme))
    }
}

/// The one primary action of a screen, rendered with the selected theme's prominent button treatment.
struct PrimaryPillStyle: ButtonStyle {
    var expands = false
    var allowsMultiline = false
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.shellType(ShellType.primaryButton)
            .lineLimit(allowsMultiline ? 2 : 1)
            .minimumScaleFactor(allowsMultiline ? 0.75 : 0.8)
            .multilineTextAlignment(.center)
            .padding(.horizontal, allowsMultiline ? 18 : 26)
            .padding(.vertical, allowsMultiline ? 8 : 0)
            .frame(minHeight: 50)
            .frame(maxWidth: expands ? .infinity : nil)
            .foregroundStyle(ShellPalette.buttonText)
            .background { ShellButtonChrome(form: .pill, pressed: configuration.isPressed, prominent: true) }
            .opacity(configuration.isPressed ? 0.78 : 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .contentShape(ShellButtonShape(form: .pill, theme: ShellPalette.theme))
    }
}

/// A compact icon button beside the primary action, such as game settings.
struct RoundIconButtonStyle: ButtonStyle {
    var size: CGFloat = 50
    var active = false
    func makeBody(configuration: Configuration) -> some View {
            configuration.label.font(.system(size: 17, weight: .medium))
            .frame(width: size, height: size)
            .foregroundStyle(active ? ShellPalette.buttonText : ShellPalette.primaryText)
            .background { ShellButtonChrome(form: .icon, pressed: configuration.isPressed, prominent: active) }
            .contentShape(ShellButtonShape(form: .icon, theme: ShellPalette.theme))
    }
}

/// A small themed chip button that sits on top of art, such as the controller count.
struct ChipButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.shellText(13, .semibold, relativeTo: .footnote)
            .padding(.horizontal, 14).frame(minHeight: 44)
            .foregroundStyle(ShellPalette.primaryText)
            .background { ShellButtonChrome(form: .pill, pressed: configuration.isPressed) }
            .environment(\.colorScheme, ShellPalette.colorScheme)
            .contentShape(ShellButtonShape(form: .pill, theme: ShellPalette.theme))
    }
}

struct CreamToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View { CreamSwitch(configuration: configuration, isOn: configuration.isOn) }
}

/// The cream switch. The knob moves the moment it is tapped, with a short spring, from its own state. The new value
/// goes out without an animation, so the host's update does not animate the whole screen, and the knob follows the
/// value that comes back.
private struct CreamSwitch: View {
    let configuration: ToggleStyleConfiguration
    /// The value as a plain input: a change from elsewhere (a controller, the host) redraws the switch even though the
    /// configuration's binding looks the same.
    let isOn: Bool
    @State private var shown: Bool?
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.shellIgnoresPress) private var ignoresPress
    var body: some View {
        let on = shown ?? isOn
        Button {
            // The system's echo of a controller button: no value goes out, so the knob must not move either.
            if ignoresPress() { return }
            withAnimation(reduceMotion ? nil : .snappy(duration: 0.2)) { shown = !on }
            var transaction = Transaction(animation: nil)
            transaction.disablesAnimations = true
            withTransaction(transaction) { configuration.isOn = !on }
        } label: {
            HStack(spacing: 16) {
                configuration.label.frame(maxWidth: .infinity, alignment: .leading)
                ZStack(alignment: on ? .trailing : .leading) {
                    Capsule().fill(on ? ShellPalette.controlTint : ShellPalette.primaryText.opacity(0.14))
                    Circle().fill(on ? ShellPalette.surface : ShellPalette.primaryText.opacity(0.85)).padding(3)
                }.frame(width: 46, height: 28)
                // A value from elsewhere (a controller's A) moves the knob as a tap does. A tap has moved it already.
                .animation(reduceMotion ? nil : .snappy(duration: 0.2), value: on)
            }.frame(minHeight: 44).contentShape(Rectangle())
        }.buttonStyle(.plain)
            .onChange(of: isOn) { _, _ in shown = nil }
            .accessibilityValue(ShellStrings.text(on ? "On" : "Off"))
            .accessibilityAddTraits(on ? .isSelected : [])
    }
}

/// A game's picture filling whatever frame it gets: the banner, else the icon whole on a blurred copy of itself,
/// else the placeholder.
struct ArtView: View {
    let game: GameTile
    /// Draw from the small copy, for a backdrop that is blurred anyway.
    var backdrop = false
    /// The placeholder's lettering. Off where the title is set beside the art already, as in the hero.
    var lettering = true
    var body: some View {
        Color.clear.overlay {
            if let banner = game.banner {
                Image(decorative: backdrop ? banner.thumbnail : banner.image, scale: 1)
                    .resizable().interpolation(backdrop ? .medium : .high).scaledToFill()
            } else if let icon = game.icon {
                if backdrop {
                    Image(decorative: icon.thumbnail, scale: 1).resizable().scaledToFill()
                } else {
                    IconCard(icon: icon)
                }
            } else {
                PlaceholderArt(title: game.title, seed: game.id, lettering: lettering && !backdrop)
            }
        }
        .saturation(game.state == .playable ? 1 : 0)
        .clipped()
    }
}

/// A square icon in a wide frame: whole and sharp in the middle, on a blurred and darkened copy of itself.
private struct IconCard: View {
    let icon: Artwork
    var body: some View {
        GeometryReader { geometry in
            let side = min(geometry.size.height * 0.74, geometry.size.width * 0.74)
            ZStack {
                Image(decorative: icon.thumbnail, scale: 1).resizable().interpolation(.medium).scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .blur(radius: max(8, geometry.size.height * 0.14), opaque: true)
                    .saturation(1.15)
                    .overlay(ShellPalette.artScrim.opacity(0.30))
                Image(decorative: icon.image, scale: 1).resizable().interpolation(.high).scaledToFit()
                    .frame(width: side, height: side)
                    .clipShape(RoundedRectangle(cornerRadius: side * 0.1))
                    .shadow(color: .black.opacity(0.35), radius: side * 0.06, y: side * 0.03)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }
}

/// For a game without a picture: a deep tone from its name, a soft disc and the title set like a book cover.
/// It has to read as a deliberate cover, not as missing data.
struct PlaceholderArt: View {
    let title: String
    let seed: String
    var lettering = true
    var body: some View {
        let hash = stableHash(seed)
        let hue = Double(hash % 360) / 360
        GeometryReader { geometry in
            let side = min(geometry.size.width, geometry.size.height)
            ZStack(alignment: .bottomLeading) {
                // Draw gradient and off-center decorative disc in a bounded Canvas so the disc's overflow
                // never expands the enclosing button's UIKit/VoiceOver accessibilityFrame.
                Canvas { context, size in
                    let bounds = CGRect(origin: .zero, size: size)
                    let gradient = Gradient(colors: [
                        Color(hue: hue, saturation: 0.42, brightness: 0.36),
                        Color(hue: hue, saturation: 0.55, brightness: 0.13)
                    ])
                    context.fill(
                        Path(bounds),
                        with: .linearGradient(
                            gradient,
                            startPoint: CGPoint(x: bounds.maxX, y: bounds.minY),
                            endPoint: CGPoint(x: bounds.minX, y: bounds.maxY)
                        )
                    )
                    let diameter = min(size.width, size.height) * 1.1
                    let center = CGPoint(x: size.width * 0.8, y: size.height * 0.22)
                    let discRect = CGRect(
                        x: center.x - diameter * 0.5,
                        y: center.y - diameter * 0.5,
                        width: diameter,
                        height: diameter
                    )
                    context.fill(
                        Path(ellipseIn: discRect),
                        with: .color(Color(hue: hue, saturation: 0.30, brightness: 0.62).opacity(0.30))
                    )
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
                if lettering {
                    Text(title).font(ShellFonts.fixed(max(9, side * 0.16), weight: .heavy)).tracking(-side * 0.004)
                        .foregroundStyle(ShellPalette.controlTint.opacity(0.92))
                        .lineLimit(2).minimumScaleFactor(0.5).multilineTextAlignment(.leading)
                        .padding(side * 0.11)
                }
            }
        }
    }
}

/// A 16:9 card with the hairline every picture gets, so dark art keeps its edge on the dark page. In the library it
/// carries the game's state as a small dot in its top-left corner, upgrading to a full warning chip on wide covers.
struct CoverView: View {
    let game: GameTile
    var radius: CGFloat = 10
    var showsState = false

    nonisolated static let compactStateDotThreshold: CGFloat = 220

    nonisolated static func usesCompactStateDot(forWidth width: CGFloat) -> Bool {
        width < compactStateDotThreshold
    }

    var body: some View {
        ArtView(game: game)
            .aspectRatio(16 / 9, contentMode: .fit)
            .clipShape(ShellButtonShape(form: .rounded(radius), theme: ShellPalette.theme))
            .overlay(ShellButtonShape(form: .rounded(radius), theme: ShellPalette.theme)
                .stroke(ShellPalette.theme == .cyberpunk ? ShellPalette.controlTint : ShellPalette.primaryText.opacity(0.10),
                        lineWidth: ShellPalette.theme == .cyberpunk ? 1.5 : 1))
            .overlay(alignment: .topLeading) {
                GeometryReader { geometry in
                    let size = max(8, min(14, geometry.size.width * 0.034))
                    let compact = Self.usesCompactStateDot(forWidth: geometry.size.width)
                    HStack(spacing: 6) {
                        if showsState {
                            if !compact, game.state.artworkWarning != nil {
                                AlertStateChip(state: game.state, dotSize: size)
                            } else {
                                StateDot(state: game.state, size: size)
                            }
                        }
                    }
                    .padding(size * 0.9)
                }
            }
            .accessibilityHidden(true)
    }
}

struct AlertStateChip: View {
    let state: GameState
    var dotSize: CGFloat = 7

    var body: some View {
        if let warning = state.artworkWarning {
            HStack(spacing: 6) {
                Circle().fill(state.color).frame(width: dotSize, height: dotSize).accessibilityHidden(true)
                Text(warning).shellText(11, .semibold, relativeTo: .caption)
                    .foregroundStyle(state.color).lineLimit(1)
            }
            .padding(.horizontal, 8).padding(.vertical, 4)
            .background(ShellPalette.badgeBackground, in: Capsule())
            .overlay(Capsule().strokeBorder(state.color, lineWidth: 1))
            .accessibilityElement(children: .combine)
        }
    }
}

/// "Switch 2" in the look of `AlertStateChip` (black capsule, one point ring, 11 semibold), in the secondary white, not a state colour.
struct ConsoleBadge: View {
    @Environment(\.gameDetailThemeScope) private var gameDetailThemeScope
    var body: some View {
        Text(ShellStrings.text("Switch 2")).shellText(11, .semibold, relativeTo: .caption)
            .foregroundStyle(gameDetailThemeScope ? GameDetailPalette.secondaryText : ShellPalette.primaryText.opacity(0.72)).lineLimit(1)
            .padding(.horizontal, 8).padding(.vertical, 4)
            .background(gameDetailThemeScope ? GameDetailPalette.surface : ShellPalette.badgeBackground, in: Capsule())
            .overlay(Capsule().strokeBorder(gameDetailThemeScope ? GameDetailPalette.accent.opacity(0.7) : ShellPalette.primaryText.opacity(0.32), lineWidth: 1))
    }
}

struct GameMetadataSubtitle: View {
    let state: GameState
    let recentlyPlayed: String

    @ViewBuilder var body: some View {
        if state == .playable {
            if !recentlyPlayed.isEmpty {
                Text(recentlyPlayed).shellType(ShellType.meta)
                    .foregroundStyle(ShellPalette.primaryText.opacity(0.62)).lineLimit(1)
            }
        } else {
            AlertStateChip(state: state)
        }
    }
}

/// Green means ready; amber means the game needs attention. A dark ring keeps the dot readable on light art.
struct StateDot: View {
    let state: GameState
    var size: CGFloat = 10
    var body: some View {
        Circle().fill(state.color).frame(width: size, height: size)
            .padding(size * 0.32)
            .background(Circle().fill(ShellPalette.badgeBackground.opacity(0.72)))
            .overlay(Circle().strokeBorder(ShellPalette.primaryText.opacity(0.18), lineWidth: 0.5))
            .accessibilityHidden(true)
    }
}

extension GameState {
    var artworkWarning: String? {
        switch self {
        case .needsGameData: ShellStrings.text("Missing Data")
        case .needsDataUpdate: ShellStrings.text("Update Data")
        case .joiningGameData: ShellStrings.text("Joining Data")
        case .needsAppUpdate: ShellStrings.text("Update Required")
        case .broken: ShellStrings.text("Fix Game Files")
        default: nil
        }
    }

    private static func percentText(_ percent: Int) -> String { "\(percent)%" }

    var title: String {
        switch self {
        case .playable: ShellStrings.text("Ready to play")
        case .needsGameData: ShellStrings.text("Needs game data")
        case .needsDataUpdate(let stale): stale ? ShellStrings.text("Data update needed") : ShellStrings.text("Needs updated data")
        case .joiningGameData(let percent, _, _): ShellStrings.text("Joining game data (\(Self.percentText(percent)))")
        case .needsAppUpdate: ShellStrings.text("App update needed")
        case .broken(let reason, _, _): reason.isEmpty ? ShellStrings.text("Unavailable") : reason
        }
    }
    var color: Color {
        switch self {
        case .playable: ShellPalette.ready
        case .joiningGameData: ShellPalette.cream
        case .needsGameData, .needsDataUpdate, .needsAppUpdate, .broken: ShellPalette.attention
        }
    }
    var explanation: String {
        switch self {
        case .playable, .needsDataUpdate: ""
        case .needsGameData: ""
        case .joiningGameData(_, let doneSize, let totalSize):
            ShellStrings.text("Joining split data files on this device (\(doneSize) of \(totalSize)). Play unlocks automatically when finished.")
        case .needsAppUpdate: ""
        case .broken: ""
        }
    }
    var actionTitle: String {
        switch self {
        case .playable: ShellStrings.text("Play")
        case .needsGameData: ShellStrings.text("Choose game data…")
        case .needsDataUpdate: ShellStrings.text("Update game data…")
        case .joiningGameData(let percent, _, _): ShellStrings.text("Joining game data (\(Self.percentText(percent)))")
        case .needsAppUpdate: ShellStrings.text("How to update")
        case .broken: ShellStrings.text("How to fix")
        }
    }
    var actionSymbol: String {
        switch self {
        case .playable: "play.fill"
        case .needsGameData: "folder"
        case .needsDataUpdate: "arrow.triangle.2.circlepath"
        case .joiningGameData: "arrow.triangle.merge"
        case .needsAppUpdate: "arrow.up.circle"
        case .broken: "wrench.and.screwdriver"
        }
    }
    var isJoining: Bool {
        if case .joiningGameData = self { return true }
        return false
    }
}

/// The Mac's status: a small coloured dot and the words. Prominent is the hero's capitals.
struct StatusLabel: View {
    let state: GameState
    var prominent = false
    var body: some View {
        // Play and the artwork's state dot already communicate availability.
        if state != .playable {
            HStack(spacing: prominent ? 8 : 6) {
                Circle().fill(state.color).frame(width: prominent ? 7 : 6, height: prominent ? 7 : 6)
                Text(prominent ? state.title.uppercased() : state.title)
                    .shellType(prominent ? ShellType.eyebrow : ShellType.status)
                    .foregroundStyle(state.color)
                    .lineLimit(prominent ? 2 : 1)
            }.accessibilityElement(children: .combine)
        }
    }
}

/// What a button does, for its glyph.
enum GlyphRole { case activate, back, settings, controllers, shellSettings }

/// A button as the Mac console draws it for the device used last: the letter in a rounded square for Xbox, Nintendo
/// and unknown controllers, the shape for PlayStation (cross, circle, square, triangle), a key cap for a keyboard.
struct ButtonGlyph: View {
    let role: GlyphRole
    @Environment(\.shellInputDevice) private var device
    var body: some View {
        Group {
            if role == .shellSettings, case .controller(let family) = device {
                // Options has no letter: Xbox's View, PlayStation's Create, Nintendo's Minus
                Image(systemName: Self.optionsSymbol(family)).font(.system(size: 9, weight: .heavy)).frame(width: 20, height: 20)
                    .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(ShellPalette.primaryText.opacity(0.45), lineWidth: 1.2))
            } else {
            switch device {
            case .controller(.playStation):
                Image(systemName: playStationSymbol).font(.system(size: 9, weight: .heavy)).frame(width: 20, height: 20)
                    .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(ShellPalette.primaryText.opacity(0.45), lineWidth: 1.2))
            case .keyboard:
                Text(keyCap).font(ShellFonts.fixed(10, weight: .bold)).padding(.horizontal, 5).frame(minWidth: 20, minHeight: 20)
                    .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(ShellPalette.primaryText.opacity(0.45), lineWidth: 1.2))
            case .controller:
                Text(letter).font(ShellFonts.fixed(11, weight: .bold)).frame(width: 20, height: 20)
                    .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(ShellPalette.primaryText.opacity(0.45), lineWidth: 1.2))
            }
            }
        }.accessibilityHidden(true)
    }
    private var letter: String {
        switch role { case .activate: "A"; case .back: "B"; case .settings: "X"; case .controllers: "Y"; case .shellSettings: "" }
    }
    private var playStationSymbol: String {
        switch role { case .activate: "xmark"; case .back: "circle"; case .settings: "square"; case .controllers: "triangle"; case .shellSettings: "" }
    }
    private var keyCap: String {
        switch role { case .activate: "return"; case .back: "esc"; case .settings: "O"; case .controllers: "Y"; case .shellSettings: "," }
    }
    /// The Options button's symbol by the controller's family.
    static func optionsSymbol(_ family: ControllerFamily) -> String {
        switch family {
        case .playStation: "square.and.arrow.up"
        case .nintendo: "minus"
        case .xbox, .neutral: "rectangle.on.rectangle"
        }
    }
}

struct GlyphHint: View {
    let role: GlyphRole
    let label: String
    var body: some View {
        HStack(spacing: 8) {
            ButtonGlyph(role: role)
            Text(label).shellText(13, .medium, relativeTo: .footnote)
        }.foregroundStyle(ShellPalette.primaryText.opacity(0.6))
    }
}

private struct ShellInputDeviceKey: EnvironmentKey {
    static let defaultValue = InputDevice.controller(.neutral)
}
extension EnvironmentValues {
    /// The device that sent the last input. The hints and the controller help draw its glyphs.
    var shellInputDevice: InputDevice {
        get { self[ShellInputDeviceKey.self] }
        set { self[ShellInputDeviceKey.self] = newValue }
    }
}
extension GameState {
    /// The short verb of the state chip under a Cover Flow card.
    var chipAction: String {
        switch self {
        case .playable: ShellStrings.text("Play")
        case .needsGameData: ShellStrings.text("Choose")
        case .needsDataUpdate: ShellStrings.text("Update")
        case .joiningGameData: ShellStrings.text("Joining Data")
        case .needsAppUpdate: ShellStrings.text("How to update")
        case .broken: ShellStrings.text("How to fix")
        }
    }
    /// Broken and needs-an-update are fixed on the Mac. Their primary action explains how, instead of acting.
    var needsHelp: Bool {
        switch self {
        case .broken, .needsAppUpdate: true
        default: false
        }
    }
}

/// Shows the How to fix or How to update explanation for a game. The library provides it. Without one, the state
/// view presents the explanation itself.
private struct ShellHelpKey: EnvironmentKey {
    nonisolated(unsafe) static let defaultValue: ((GameTile) -> Void)? = nil
}
extension EnvironmentValues {
    var shellShowHelp: ((GameTile) -> Void)? {
        get { self[ShellHelpKey.self] }
        set { self[ShellHelpKey.self] = newValue }
    }
}

/// Keep selected-game content motion consistent without replacing surrounding controls or layout.
struct ShellSelectionTransition<Value: Hashable>: ViewModifier {
    let value: Value
    var duration: Double = 0.24
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        ZStack {
            content.id(value).transition(.blurReplace)
        }
        .animation(reduceMotion ? nil : .easeOut(duration: duration), value: value)
    }
}
