import SwiftUI
import AVFoundation
#if os(iOS)
import UIKit
#endif

/// The animated Long Trần Port logo, drawn with a transparent background over whatever is behind it.
///
/// The bundled video is twice as tall as the logo: the top half holds the colour (premultiplied) and the
/// bottom half holds the alpha as grey.
struct RainbowPortTitle: View {
    var compact = false
    /// Height of the compact logo. 44 fits a system toolbar; screens with more room pass a larger one.
    var compactHeight: CGFloat = 44
    /// Settings only: play the video's sound, with a speaker button in the top right corner.
    var sound = false
    @AppStorage("shell.logoSoundOn") private var soundOn = true

    /// Width over height of one half of the bundled video.
    private static let aspect: CGFloat = 960.0 / 536.0

    var body: some View {
        logo
            .aspectRatio(Self.aspect, contentMode: .fit)
            .frame(width: compact ? compactHeight * Self.aspect : nil,
                   height: compact ? compactHeight : nil)
            .frame(maxWidth: compact ? nil : .infinity)
            // A soft edge so the yellow letters stay readable on a white background.
            .shadow(color: .black.opacity(0.35), radius: compact ? 1 : 2)
            .allowsHitTesting(false)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(ShellStrings.text("Long Trần Port"))
            .accessibilityAddTraits(.isHeader)
            .overlay(alignment: .topTrailing) {
                if sound { soundButton }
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
        .offset(x: 2, y: -8)
        .accessibilityLabel(ShellStrings.text(soundOn ? "Mute logo sound" : "Unmute logo sound"))
        .accessibilityIdentifier("shellSettings.logoSound")
        .shellTarget("shs.logoSound") { soundOn.toggle() }
    }

    @ViewBuilder private var logo: some View {
        #if os(iOS)
        if let url = Bundle.module.url(forResource: "LongTranPortLogo", withExtension: "mp4") {
            LogoVideo(url: url, muted: !(sound && soundOn))
        } else {
            poster
        }
        #else
        poster
        #endif
    }

    /// The first frame, for the Mac build of the package.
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
/// Loops the video and joins its two halves into one picture with alpha, frame by frame.
private struct LogoVideo: UIViewRepresentable {
    let url: URL
    let muted: Bool

    func makeUIView(context: Context) -> PlayerView { PlayerView(url: url) }
    func updateUIView(_ view: PlayerView, context: Context) {
        view.muted = muted
    }
    static func dismantleUIView(_ view: PlayerView, coordinator: ()) { view.stop() }

    final class PlayerView: UIView {
        private let player: AVPlayer
        private let output = AVPlayerItemVideoOutput(pixelBufferAttributes: [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
        ])
        private var link: CADisplayLink?
        private var stopped = false
        var muted = true { didSet { apply() } }

        init(url: URL) {
            let item = AVPlayerItem(url: url)
            player = AVPlayer(playerItem: item)
            super.init(frame: .zero)
            item.add(output)
            player.isMuted = true
            player.actionAtItemEnd = .none
            player.preventsDisplaySleepDuringVideoPlayback = false
            player.allowsExternalPlayback = false
            layer.contentsGravity = .resizeAspect
            NotificationCenter.default.addObserver(self, selector: #selector(restart),
                                                   name: AVPlayerItem.didPlayToEndTimeNotification, object: item)
            showPoster()
            // The shell hosts SwiftUI inside UIKit, where `scenePhase` never becomes active, so ask UIKit instead.
            for name in [UIApplication.didBecomeActiveNotification, UIApplication.didEnterBackgroundNotification] {
                NotificationCenter.default.addObserver(self, selector: #selector(stateChanged), name: name, object: nil)
            }
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) { fatalError("not used") }

        private func showPoster() {
            guard let url = Bundle.module.url(forResource: "LongTranPortLogo", withExtension: "png") else { return }
            layer.contents = UIImage(contentsOfFile: url.path)?.cgImage
        }

        @objc private nonisolated func restart() {
            Task { @MainActor [weak self] in self?.rewind() }
        }

        private func rewind() {
            player.seek(to: .zero)
            apply()
        }

        @objc private func stateChanged() { apply() }

        func stop() {
            stopped = true
            apply()
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            apply()
        }

        private func apply() {
            player.isMuted = muted
            guard !stopped, window != nil, UIApplication.shared.applicationState != .background else {
                player.pause()
                link?.invalidate()
                link = nil
                return
            }
            if !muted {
                // Ambient mixes with the person's own music and follows the silent switch.
                try? AVAudioSession.sharedInstance().setCategory(.ambient)
            }
            player.play()
            // The link retains this view, so it is invalidated above whenever playback stops.
            if link == nil {
                let new = CADisplayLink(target: self, selector: #selector(renderFrame))
                new.preferredFrameRateRange = CAFrameRateRange(minimum: 20, maximum: 30, preferred: 24)
                new.add(to: .main, forMode: .common)
                link = new
            }
        }

        @objc private func renderFrame() {
            let time = output.itemTime(forHostTime: CACurrentMediaTime())
            guard output.hasNewPixelBuffer(forItemTime: time),
                  let buffer = output.copyPixelBuffer(forItemTime: time, itemTimeForDisplay: nil),
                  let image = Self.join(buffer) else { return }
            layer.contents = image
        }

        /// Colour from the top half, alpha from the bottom half.
        private static func join(_ buffer: CVPixelBuffer) -> CGImage? {
            CVPixelBufferLockBaseAddress(buffer, .readOnly)
            defer { CVPixelBufferUnlockBaseAddress(buffer, .readOnly) }
            guard let base = CVPixelBufferGetBaseAddress(buffer) else { return nil }
            let width = CVPixelBufferGetWidth(buffer)
            let height = CVPixelBufferGetHeight(buffer) / 2
            let stride = CVPixelBufferGetBytesPerRow(buffer)
            let source = base.assumingMemoryBound(to: UInt8.self)
            var pixels = Data(count: width * height * 4)
            pixels.withUnsafeMutableBytes { (raw: UnsafeMutableRawBufferPointer) in
                guard let target = raw.bindMemory(to: UInt8.self).baseAddress else { return }
                for y in 0..<height {
                    let colour = source + y * stride
                    let matte = source + (y + height) * stride
                    let row = target + y * width * 4
                    for x in 0..<width {
                        let i = x * 4
                        let alpha = matte[i + 1]
                        row[i] = min(colour[i], alpha)
                        row[i + 1] = min(colour[i + 1], alpha)
                        row[i + 2] = min(colour[i + 2], alpha)
                        row[i + 3] = alpha
                    }
                }
            }
            guard let provider = CGDataProvider(data: pixels as CFData) else { return nil }
            let info = CGBitmapInfo(rawValue: CGBitmapInfo.byteOrder32Little.rawValue
                                    | CGImageAlphaInfo.premultipliedFirst.rawValue)
            return CGImage(width: width, height: height, bitsPerComponent: 8, bitsPerPixel: 32,
                           bytesPerRow: width * 4, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: info,
                           provider: provider, decode: nil, shouldInterpolate: true, intent: .defaultIntent)
        }
    }
}
#endif
