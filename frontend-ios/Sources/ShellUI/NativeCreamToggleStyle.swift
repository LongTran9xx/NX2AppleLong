import SwiftUI
#if os(iOS)
import UIKit
#endif

/// A system switch with the app's cream track and a contrasting thumb only while on.
struct NativeCreamToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        #if os(iOS)
        HStack(spacing: 12) {
            configuration.label
                .frame(maxWidth: .infinity, alignment: .leading)
                .layoutPriority(1)
            Spacer(minLength: 12)
            NativeCreamSwitch(isOn: configuration.$isOn)
                .frame(width: 52, alignment: .trailing)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }.toggleStyle(.switch)
        }
        #else
        Toggle(isOn: configuration.$isOn) { configuration.label }
            .toggleStyle(.switch).tint(ShellPalette.controlTint)
        #endif
    }
}

#if os(iOS)
private struct NativeCreamSwitch: UIViewRepresentable {
    @Binding var isOn: Bool
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.shellIgnoresPress) private var ignoresPress

    func makeUIView(context: Context) -> UISwitch {
        let control = UISwitch()
        control.onTintColor = UIColor(ShellPalette.controlTint)
        control.isOn = isOn
        control.thumbTintColor = isOn ? UIColor(ShellPalette.buttonText) : nil
        control.isEnabled = isEnabled
        control.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ control: UISwitch, context: Context) {
        context.coordinator.isOn = $isOn
        context.coordinator.ignoresPress = ignoresPress
        if control.isOn != isOn {
            control.setOn(isOn, animated: control.window != nil && !UIAccessibility.isReduceMotionEnabled)
        }
        let expectedThumb: UIColor? = isOn ? UIColor(ShellPalette.buttonText) : nil
        if control.thumbTintColor != expectedThumb {
            control.thumbTintColor = expectedThumb
        }
        if control.isEnabled != isEnabled {
            control.isEnabled = isEnabled
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(isOn: $isOn, ignoresPress: ignoresPress) }

    @MainActor final class Coordinator: NSObject {
        var isOn: Binding<Bool>
        var ignoresPress: () -> Bool
        init(isOn: Binding<Bool>, ignoresPress: @escaping () -> Bool) {
            self.isOn = isOn
            self.ignoresPress = ignoresPress
        }
        @objc func changed(_ control: UISwitch) {
            guard !ignoresPress() else { control.setOn(isOn.wrappedValue, animated: false); return }
            control.thumbTintColor = control.isOn ? UIColor(ShellPalette.buttonText) : nil
            isOn.wrappedValue = control.isOn
        }
    }
}
#endif
