import Foundation
import ShellUI

/// Bridge from the shell setting to the Objective-C scene hand-off in ShellMain.m.
@objc(ShellTVDisplay)
final class ShellTVDisplay: NSObject {
    /// 0 = keep the game on the phone, 1 = TV at handheld 720p, 2 = TV at docked 1080p.
    @objc static var mode: Int {
        switch ShellSettingsStore.current.tvDisplay {
        case "off": return 0
        case "720p": return 1
        default: return 2
        }
    }

    @objc static var changeNotificationName: String { ShellSettingsStore.tvDisplayDidChange.rawValue }
}
