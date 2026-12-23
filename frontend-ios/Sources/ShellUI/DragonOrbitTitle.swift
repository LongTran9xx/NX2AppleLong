import SwiftUI
@preconcurrency import SceneKit
@preconcurrency import GLTFKit2
import CoreGraphics
import CoreFoundation
import Foundation
#if canImport(UIKit)
import UIKit
private typealias NativeColor = UIColor
private typealias NativeFont = UIFont
#elseif canImport(AppKit)
import AppKit
private typealias NativeColor = NSColor
private typealias NativeFont = NSFont
#endif

private struct LoadedDragonScene: @unchecked Sendable {
    let rootNode: SCNNode
    let animationPlayers: [SCNAnimationPlayer]
}

@MainActor struct DragonOrbitTitle: View {
    let title: String
    let compact: Bool
    let theme: ShellTheme
    let reduceMotion: Bool

    @StateObject private var model: DragonOrbitSceneModel

    init(title: String, compact: Bool, theme: ShellTheme, reduceMotion: Bool) {
        self.title = title
        self.compact = compact
        self.theme = theme
        self.reduceMotion = reduceMotion
        _model = StateObject(wrappedValue: DragonOrbitSceneModel(title: title, compact: compact, theme: theme))
    }

    var body: some View {
        DragonSceneHost(scene: model.scene, isPlaying: !reduceMotion)
            .frame(maxWidth: compact ? nil : .infinity)
            .frame(width: compact ? 190 : nil, height: compact ? 40 : 56)
            .accessibilityHidden(true)
    }
}

@MainActor
private final class DragonOrbitSceneModel: ObservableObject {
    @Published private(set) var scene: SCNScene

    private let compact: Bool
    private let theme: ShellTheme
    private let orbitNode = SCNNode()
    private var orbitX: CGFloat = 24
    private var orbitY: CGFloat = 6

    init(title: String, compact: Bool, theme: ShellTheme) {
        self.compact = compact
        self.theme = theme
        let scene = SCNScene()
        self.scene = scene
        buildScene(scene, title: title)
        loadDragon()
    }

    private func buildScene(_ scene: SCNScene, title: String) {
        scene.background.contents = NativeColor.clear
        scene.rootNode.addChildNode(orbitNode)

        let text = SCNText(string: title, extrusionDepth: compact ? 0.9 : 1.25)
        text.font = NativeFont.systemFont(ofSize: compact ? 6.1 : 8.0, weight: .bold)
        text.flatness = 0.12
        text.chamferRadius = compact ? 0.12 : 0.17
        text.isWrapped = false

        let material = SCNMaterial()
        material.lightingModel = .physicallyBased
        material.diffuse.contents = Self.gradientTexture()
        material.metalness.contents = 0.72
        material.roughness.contents = 0.24
        let first = ShellPalette.brandComponents.first ?? (1, 0.75, 0.2)
        material.emission.contents = NativeColor(red: first.0 * 0.11, green: first.1 * 0.11, blue: first.2 * 0.11, alpha: 1)
        text.materials = [material]

        let titleNode = SCNNode(geometry: text)
        var min = SCNVector3Zero
        var max = SCNVector3Zero
        let bounds = titleNode.boundingBox
        min = bounds.min
        max = bounds.max
        let width = CGFloat(max.x - min.x)
        let height = CGFloat(max.y - min.y)
        titleNode.position = SCNVector3(-(min.x + max.x) / 2, -(min.y + max.y) / 2, 0)
        orbitX = width / 2 + (compact ? 3.7 : 4.5)
        orbitY = height / 2 + (compact ? 1.5 : 1.9)
        scene.rootNode.addChildNode(titleNode)

        let camera = SCNCamera()
        camera.usesOrthographicProjection = true
        camera.orthographicScale = compact ? 11.6 : 14.2
        camera.zNear = 0.1
        camera.zFar = 100
        let cameraNode = SCNNode()
        cameraNode.name = "long-tran-port-camera"
        cameraNode.camera = camera
        cameraNode.position = SCNVector3(0, 0, 42)
        scene.rootNode.addChildNode(cameraNode)

        let ambient = SCNLight()
        ambient.type = .ambient
        ambient.intensity = 420
        ambient.color = NativeColor(red: 0.52, green: 0.57, blue: 0.73, alpha: 1)
        let ambientNode = SCNNode()
        ambientNode.light = ambient
        scene.rootNode.addChildNode(ambientNode)

        addLight(to: scene, color: NativeColor(red: 1, green: 0.82, blue: 0.48, alpha: 1), position: SCNVector3(-14, 12, 20), intensity: 1_550)
        addLight(to: scene, color: NativeColor(red: 0.32, green: 0.65, blue: 1, alpha: 1), position: SCNVector3(12, 2, -10), intensity: 1_050)
    }

        private func loadDragon() {
        guard let url = Bundle.module.url(forResource: "sunkeeper-iii", withExtension: "glb") else { return }
        Self.loadDragonAsset(from: url) { [weak self] loaded in
            self?.installDragon(root: loaded.rootNode, animationPlayers: loaded.animationPlayers)
        }
    }

    // GLTFKit2 calls its completion on an asset-loader queue. Keep that callback
    // nonisolated, then send the parsed SceneKit objects to the main actor.
    private nonisolated static func loadDragonAsset(
        from url: URL,
        completion: @escaping @MainActor @Sendable (LoadedDragonScene) -> Void
    ) {
        GLTFAsset.load(with: url, options: [:]) { _, status, asset, _, _ in
            guard status == .complete, let asset else { return }
            let source = GLTFSCNSceneSource(asset: asset)
            guard let importedScene = source.defaultScene else { return }
            let loaded = LoadedDragonScene(
                rootNode: importedScene.rootNode,
                animationPlayers: source.animations.map(\.animationPlayer)
            )
            Task { @MainActor in
                completion(loaded)
            }
        }
    }

    private func installDragon(root: SCNNode, animationPlayers: [SCNAnimationPlayer]) {
        var min = SCNVector3Zero
        var max = SCNVector3Zero
        let bounds = root.boundingBox
        min = bounds.min
        max = bounds.max
        let center = SCNVector3((min.x + max.x) / 2, (min.y + max.y) / 2, (min.z + max.z) / 2)

        let centeringNode = SCNNode()
        centeringNode.position = SCNVector3(Float(orbitX), 0, 0)
        let scaleNode = SCNNode()
        scaleNode.scale = SCNVector3(0.61, 0.61, 0.61)
        root.position = SCNVector3(-center.x, -center.y, -center.z)
        scaleNode.addChildNode(root)
        centeringNode.addChildNode(scaleNode)
        orbitNode.addChildNode(centeringNode)
        tintDragonMaterials(in: root)

        for player in animationPlayers {
            player.animation.usesSceneTimeBase = false
            player.animation.repeatCount = .greatestFiniteMagnitude
            root.addAnimationPlayer(player, forKey: "flight")
            player.play()
        }

        let radiusX = orbitX
        let radiusY = orbitY
        let orbit = SCNAction.customAction(duration: 7.8) { node, elapsedTime in
            let angle = Double(elapsedTime) / 7.8 * Double.pi * 2
            node.position = SCNVector3(
                Float(radiusX * CGFloat(cos(angle))),
                Float(radiusY * CGFloat(sin(angle))),
                Float(2.8 * sin(angle * 1.5))
            )
            node.eulerAngles = SCNVector3(
                Float(0.12 * cos(angle)),
                Float(0.68 * sin(angle)),
                Float(0.10 * sin(angle * 2))
            )
        }
        orbit.timingMode = .linear
        centeringNode.runAction(.repeatForever(orbit), forKey: "longTranPortDragonOrbit")
        objectWillChange.send()
    }

    private func tintDragonMaterials(in root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            for material in node.geometry?.materials ?? [] {
                let name = material.name?.lowercased() ?? ""
                if name.contains("iris") { continue }
                material.diffuse.contents = name.contains("ivory")
                    ? NativeColor(red: 1, green: 0.78, blue: 0.36, alpha: 1)
                    : NativeColor(red: 1, green: 0.57, blue: 0.075, alpha: 1)
                material.metalness.contents = name.contains("ivory") ? 0.48 : 0.82
                material.roughness.contents = name.contains("silk") ? 0.36 : 0.25
            }
        }
    }

    private func addLight(to scene: SCNScene, color: NativeColor, position: SCNVector3, intensity: CGFloat) {
        let light = SCNLight()
        light.type = .omni
        light.color = color
        light.intensity = intensity
        light.attenuationEndDistance = 90
        let node = SCNNode()
        node.light = light
        node.position = position
        scene.rootNode.addChildNode(node)
    }

    private static func gradientTexture() -> CGImage? {
        let components = ShellPalette.brandComponents
        let colors = components.map { CGColor(red: $0.0, green: $0.1, blue: $0.2, alpha: 1) }
        guard
            let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors as CFArray, locations: nil),
            let context = CGContext(
                data: nil,
                width: 512,
                height: 64,
                bitsPerComponent: 8,
                bytesPerRow: 0,
                space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
            )
        else { return nil }
        context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: 32), end: CGPoint(x: 512, y: 32), options: [])
        return context.makeImage()
    }
}

#if canImport(UIKit)
private struct DragonSceneHost: UIViewRepresentable {
    let scene: SCNScene
    let isPlaying: Bool

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        view.backgroundColor = .clear
        view.isOpaque = false
        view.allowsCameraControl = false
        view.autoenablesDefaultLighting = false
        view.antialiasingMode = .multisampling2X
        view.preferredFramesPerSecond = 30
        view.rendersContinuously = true
        view.scene = scene
        view.isPlaying = isPlaying
        return view
    }

    func updateUIView(_ view: SCNView, context: Context) {
        if view.scene !== scene { view.scene = scene }
        view.isPlaying = isPlaying
    }
}
#elseif canImport(AppKit)
private struct DragonSceneHost: NSViewRepresentable {
    let scene: SCNScene
    let isPlaying: Bool

    func makeNSView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        view.wantsLayer = true
        view.layer?.backgroundColor = NSColor.clear.cgColor
        view.backgroundColor = .clear
        view.allowsCameraControl = false
        view.autoenablesDefaultLighting = false
        view.antialiasingMode = .multisampling2X
        view.preferredFramesPerSecond = 30
        view.rendersContinuously = true
        view.scene = scene
        view.isPlaying = isPlaying
        return view
    }

    func updateNSView(_ view: SCNView, context: Context) {
        if view.scene !== scene { view.scene = scene }
        view.isPlaying = isPlaying
    }
}
#endif
