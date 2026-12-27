import SwiftUI
import AVFoundation
#if os(iOS)
import UIKit
#endif

/// The animated Long Trần Port logo: the original video, on its own black background.
struct RainbowPortTitle: View {
    var compact = false
    /// Height of the compact logo. 44 fits a system toolbar; screens with more room pass a larger one.
    var compactHeight: CGFloat = 44
    /// Settings only: play the video's sound, with a speaker button in the top right corner.
    var sound = false
    @AppStorage("shell.logoSoundOn") private var soundOn = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase

    /// Width over height of the bundled video.
    private static let aspect: CGFloat = 16.0 / 9.0

    var body: some View {
        logo
            .aspectRatio(Self.aspect, contentMode: .fit)
            .frame(width: compact ? compactHeight * Self.aspect : nil,
                   height: compact ? compactHeight : nil)
            .frame(maxWidth: compact ? nil : .infinity)
            .background(.black)
            .clipShape(RoundedRectangle(cornerRadius: compact ? 8 : 14))
            .allowsHitTesting(false)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(ShellStrings.text("Long Trần Port"))
            .accessibilityAddTraits(.isHeader)
            .overlay(alignment: .topTrailing) {
                if sound && !reduceMotion { soundButton }
            }
    }

    private var soundButton: some View {
        Button { soundOn.toggle() } label: {
            Image(systemName: soundOn ? "speaker.wave.2.fill" : "speaker.slash.fill")
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 24, height: 24)
                .background(.black.opacity(0.55), in: Circle())
                // The touch area stays larger than the circle.
                .frame(width: 36, height: 36)
                .contentShape(Rectangle())
        }
        .buttonStyle(.borderless)
        .offset(x: 2, y: -4)
        .accessibilityLabel(ShellStrings.text(soundOn ? "Mute logo sound" : "Unmute logo sound"))
        .accessibilityIdentifier("shellSettings.logoSound")
        .shellTarget("shs.logoSound") { soundOn.toggle() }
    }

    @ViewBuilder private var logo: some View {
        #if os(iOS)
        if !reduceMotion, let url = Bundle.module.url(forResource: "LongTranPortLogo", withExtension: "mp4") {
            LogoVideo(url: url, playing: scenePhase == .active, muted: !(sound && soundOn))
        } else {
            poster
        }
        #else
        poster
        #endif
    }

    /// The first frame, for Reduce Motion and for the Mac build of the package.
    @ViewBuilder private var poster: some View {
        if let url = Bundle.module.url(forResource: "LongTranPortLogo", withExtension: "png") {
            #if os(iOS)
            if let image = UIImage(contentsOfFile: url.path) { Image(uiImage: image).resizable() }
            #else
            if let image = NSImage(contentsOf: url) { Image(nsImage: image).resizable() }
            #endif
        }
    }
}

#if os(iOS)
/// An endlessly looping video. It plays only while it is in a window and the app is active.
private struct LogoVideo: UIViewRepresentable {
    let url: URL
    let playing: Bool
    let muted: Bool

    func makeUIView(context: Context) -> PlayerView { PlayerView(url: url) }
    func updateUIView(_ view: PlayerView, context: Context) {
        view.muted = muted
        view.playing = playing
    }
    static func dismantleUIView(_ view: PlayerView, coordinator: ()) { view.playing = false }

    final class PlayerView: UIView {
        override static var layerClass: AnyClass { AVPlayerLayer.self }
        private let player = AVQueuePlayer()
        private var looper: AVPlayerLooper?
        var playing = false { didSet { apply() } }
        var muted = true { didSet { apply() } }

        init(url: URL) {
            super.init(frame: .zero)
            player.isMuted = true
            player.preventsDisplaySleepDuringVideoPlayback = false
            player.allowsExternalPlayback = false
            looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: url))
            if let playerLayer = layer as? AVPlayerLayer {
                playerLayer.player = player
                playerLayer.videoGravity = .resizeAspect
            }
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) { fatalError("not used") }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            apply()
        }

        private func apply() {
            player.isMuted = muted
            guard playing, window != nil else { player.pause(); return }
            if !muted {
                // Ambient mixes with the person's own music and follows the silent switch.
                try? AVAudioSession.sharedInstance().setCategory(.ambient)
            }
            player.play()
        }
    }
}
#endif
