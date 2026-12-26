import CoreGraphics
import Foundation

struct DesktopSize: Equatable {
    let width: Int
    let height: Int

    var tabletTarget: DesktopSize? {
        guard (800...8192).contains(width), (480...8192).contains(height) else { return nil }
        let divisor = width >= 2400 && height >= 1440 ? 2 : 1
        return DesktopSize(width: width / divisor, height: height / divisor)
    }

    // Never stretch the desktop. Prefer the saved size, then a similar
    // aspect and readable workspace. Avoid dropping Retina for a small gain.
    func score(for target: DesktopSize) -> Double? {
        guard width >= 1024, height >= 700, target.width > 0, target.height > 0 else { return nil }
        let aspect = abs(Double(width) * Double(target.height) / (Double(height) * Double(target.width)) - 1)
        let scale = abs(Double(width) / Double(target.width) - 1)
        guard aspect <= 0.075, scale <= 0.25 else { return nil }
        return aspect * 3 + scale
    }
}

final class SharedDesktop {
    let id: CGDirectDisplayID
    private var saved: CGDisplayMode?
    private var applied: Int32?
    init(id: CGDirectDisplayID) { self.id = id }

    func adapt(width: Int, height: Int) {
        guard id == CGMainDisplayID(), CGDisplayIsActive(id) != 0,
              let current = CGDisplayCopyDisplayMode(id),
              let modes = CGDisplayCopyAllDisplayModes(id,
                [kCGDisplayShowDuplicateLowResolutionModes: true] as CFDictionary) as? [CGDisplayMode]
        else { return }
        let target = DesktopSize(width: width, height: height)
        let retina = current.pixelWidth > current.width
        let choices = modes.compactMap { mode -> (CGDisplayMode, Double)? in
            guard mode.isUsableForDesktopGUI(), (mode.pixelWidth > mode.width) == retina,
                  let score = DesktopSize(width: mode.width, height: mode.height).score(for: target)
            else { return nil }
            return (mode, score + abs(mode.refreshRate - current.refreshRate) * 0.001)
        }
        guard let best = choices.min(by: { $0.1 < $1.1 })?.0,
              best.width != current.width || best.height != current.height else { return }
        if CGDisplaySetDisplayMode(id, best, nil) == .success {
            saved = saved ?? current
            applied = best.ioDisplayModeID
            debugLog("Shared desktop: tablet mode \(best.width)x\(best.height)")
        }
    }

    func restore() {
        guard let saved, let applied, let current = CGDisplayCopyDisplayMode(id) else { return }
        if current.ioDisplayModeID == applied && CGDisplaySetDisplayMode(id, saved, nil) != .success {
            debugLog("Shared desktop: could not restore previous mode")
            return
        }
        self.saved = nil
        self.applied = nil
    }
}

struct MainScreenState: Equatable {
    let id: CGDirectDisplayID
    let width: Int
    let height: Int
    let mode: Int32

    static var current: Self? {
        let id = CGMainDisplayID()
        guard id != kCGNullDirectDisplay, CGDisplayIsActive(id) != 0,
              let mode = CGDisplayCopyDisplayMode(id), mode.width > 0, mode.height > 0,
              mode.pixelWidth > 0, mode.pixelHeight > 0 else { return nil }
        return Self(id: id, width: mode.width, height: mode.height, mode: mode.ioDisplayModeID)
    }
}
