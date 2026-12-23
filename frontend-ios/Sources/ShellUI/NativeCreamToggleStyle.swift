import SwiftUI
#if os(iOS)
import UIKit
#endif

/// A system switch with the app's cream track and a contrasting thumb only while on.
struct NativeCreamToggleStyle: ToggleStyle {
    @Environment(\.gameDetailThemeScope) private var gameDetailThemeScope

    func makeBody(configuration: Configuration) -> some View {
        #if os(iOS)
        HStack(spacing: 12) {
            configuration.label
                .frame(maxWidth: .infinity, alignment: .leading)
                .layoutPriority(1)
            Spacer(minLength: 12)
            NativeCreamSwitch(isOn: configuration.$isOn, gameDetailThemeScope: gameDetailThemeScope)
                .frame(width: 52, alignment: .trailing)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }.toggleStyle(.switch)
        }
        #else
        Toggle(isOn: configuration.$isOn) { configuration.label }
            .toggleStyle(.switch)
            .tint(gameDetailThemeScope && GameDetailPalette.theme != .nx2apple ? GameDetailPalette.accent : ShellPalette.controlTint)
        #endif
    }
}

#if os(iOS)
private struct NativeCreamSwitch: UIViewRepresentable {
    @Binding var isOn: Bool
    let gameDetailThemeScope: Bool
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.shellIgnoresPress) private var ignoresPress

    func makeUIView(context: Context) -> UISwitch {
        let control = UISwitch()
        configureColors(control)
        control.isOn = isOn
        control.thumbTintColor = isOn ? onThumbColor : nil
        control.isEnabled = isEnabled
        control.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ control: UISwitch, context: Context) {
        context.coordinator.isOn = $isOn
        context.coordinator.ignoresPress = ignoresPress
        context.coordinator.onThumbColor = onThumbColor
        configureColors(control)
        if control.isOn != isOn {
            control.setOn(isOn, animated: control.window != nil && !UIAccessibility.isReduceMotionEnabled)
        }
        let expectedThumb: UIColor? = isOn ? onThumbColor : nil
        if control.thumbTintColor != expectedThumb {
            control.thumbTintColor = expectedThumb
        }
        if control.isEnabled != isEnabled {
            control.isEnabled = isEnabled
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(isOn: $isOn, ignoresPress: ignoresPress, onThumbColor: onThumbColor)
    }

    private var onThumbColor: UIColor {
        gameDetailThemeScope && GameDetailPalette.theme != .nx2apple
            ? UIColor(GameDetailPalette.selectedControlText) : UIColor(ShellPalette.buttonText)
    }

    private func configureColors(_ control: UISwitch) {
        let themed = gameDetailThemeScope && GameDetailPalette.theme != .nx2apple
        control.onTintColor = themed ? UIColor(GameDetailPalette.accent) : UIColor(ShellPalette.controlTint)
        if gameDetailThemeScope {
            if themed {
                let offTint = UIColor(GameDetailPalette.controlTrack)
                control.tintColor = offTint
                control.backgroundColor = offTint
            } else {
                control.tintColor = nil
                control.backgroundColor = nil
            }
            let outline = themed ? GameDetailPalette.accent : ShellPalette.cardBorder
            control.layer.borderColor = UIColor(outline).cgColor
            control.layer.borderWidth = GameDetailPalette.theme == .cyberpunk ? 1.5 : 1.2
            control.layer.cornerRadius = control.intrinsicContentSize.height / 2
            control.clipsToBounds = true
        } else {
            control.layer.borderColor = nil
            control.layer.borderWidth = 0
            control.layer.cornerRadius = 0
            control.clipsToBounds = false
            control.tintColor = nil
            control.backgroundColor = nil
        }
    }

    @MainActor final class Coordinator: NSObject {
        var isOn: Binding<Bool>
        var ignoresPress: () -> Bool
        var onThumbColor: UIColor
        init(isOn: Binding<Bool>, ignoresPress: @escaping () -> Bool, onThumbColor: UIColor) {
            self.isOn = isOn
            self.ignoresPress = ignoresPress
            self.onThumbColor = onThumbColor
        }
        @objc func changed(_ control: UISwitch) {
            guard !ignoresPress() else { control.setOn(isOn.wrappedValue, animated: false); return }
            control.thumbTintColor = control.isOn ? onThumbColor : nil
            isOn.wrappedValue = control.isOn
        }
    }
}
#endif
