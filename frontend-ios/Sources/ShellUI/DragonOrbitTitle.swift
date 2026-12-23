import SwiftUI
import ImageIO
import CoreFoundation
import Foundation

/// Static placeholder until the supplied logo video is added to the project.
/// The original provided dragon image stays intact; SwiftUI adds only the separate title layer.
@MainActor
struct DragonOrbitTitle: View {
    let title: String
    let compact: Bool

    private static let dragonPoster: CGImage? = {
        guard
            let url = Bundle.module.url(forResource: "rong-mau", withExtension: "webp"),
            let source = CGImageSourceCreateWithURL(url as CFURL, nil)
        else { return nil }
        return CGImageSourceCreateImageAtIndex(source, 0, nil)
    }()

    var body: some View {
        ZStack {
            if let image = Self.dragonPoster {
                Image(decorative: image, scale: 1)
                    .resizable()
                    .scaledToFit()
                    .accessibilityHidden(true)
            }

            Text(title)
                .font(ShellFonts.font(compact ? 9 : 24, weight: .heavy, relativeTo: compact ? .caption : .title2))
                .tracking(compact ? -0.25 : -0.7)
                .foregroundStyle(LinearGradient(
                    colors: ShellPalette.logoRainbow,
                    startPoint: .leading,
                    endPoint: .trailing
                ))
                .shadow(color: ShellPalette.background.opacity(0.85), radius: compact ? 2 : 5, y: 1)
                .lineLimit(1)
                .minimumScaleFactor(0.62)
                .padding(.horizontal, compact ? 4 : 12)
                .accessibilityHidden(true)
        }
        .frame(width: compact ? 176 : 292, height: compact ? 40 : 246)
    }
}
