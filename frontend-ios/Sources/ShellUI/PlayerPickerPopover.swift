import SwiftUI

/// The themed replacement for the native player `Menu` in Cyberpunk and Nintendo Switch looks.
struct PlayerPickerPopover: View {
    let players: [ShellPlayerProfile]
    let activeSlot: Int
    let select: (Int) -> Void
    let manage: () -> Void

    var body: some View {
        let shape = GameDetailCardShape(theme: ShellPalette.theme)
        VStack(alignment: .leading, spacing: 10) {
            Text(ShellStrings.text("Players").uppercased())
                .shellType(ShellType.sectionCaps)
                .foregroundStyle(ShellPalette.sectionText)
                .padding(.horizontal, 4)

            ForEach(players) { profile in
                playerButton(profile)
            }

            Rectangle()
                .fill(ShellPalette.hairline)
                .frame(height: 1)
                .padding(.vertical, 2)

            Button(action: manage) {
                Label(ShellStrings.text("Manage players…"), systemImage: "person.2")
                    .frame(maxWidth: .infinity, minHeight: 42)
            }
            .buttonStyle(ShellButtonStyle(fills: true, accent: .pink))
            .accessibilityIdentifier("players.picker.manage")
        }
        .padding(14)
        .frame(width: 280, alignment: .leading)
        .background(shape.fill(ShellPalette.modalCardFill))
        .overlay(shape.stroke(ShellPalette.modalCardFrame, lineWidth: ShellPalette.theme == .cyberpunk ? 1.8 : 1.5))
        .shadow(color: ShellPalette.theme == .cyberpunk ? ShellPalette.cyberPurple.opacity(0.38) : .black.opacity(0.35),
                radius: ShellPalette.theme == .cyberpunk ? 14 : 10, y: 4)
        .environment(\.colorScheme, ShellPalette.colorScheme)
    }

    private func playerButton(_ profile: ShellPlayerProfile) -> some View {
        let isActive = profile.slot == activeSlot
        let name = profile.name.isEmpty
            ? (profile.slot == 1 ? ShellStrings.text("Player 1") : "Player \(profile.slot)")
            : profile.name
        return Button { select(profile.slot) } label: {
            HStack(spacing: 10) {
                Image(systemName: isActive ? "person.crop.circle.fill" : "person.crop.circle")
                    .font(.system(size: 19, weight: .semibold))
                    .accessibilityHidden(true)
                Text(name)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if isActive {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .accessibilityHidden(true)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 42)
            .contentShape(Rectangle())
        }
        .buttonStyle(ShellButtonStyle(fills: true, prominent: isActive, accent: isActive ? .red : .blue))
        .accessibilityLabel(name)
        .accessibilityAddTraits(isActive ? .isSelected : [])
        .accessibilityIdentifier("players.picker.slot.\(profile.slot)")
    }
}
