// MacHost/Sources/KeyInjector.swift
import CoreGraphics

/// Posts CGEvent keyboard events for physical keys forwarded from the tablet,
/// tracking modifier state so the Mac's own layout produces characters.
/// Not thread-safe by design: call only from the main thread (the server
/// dispatches key events to main, same as touch).
final class KeyInjector {
    private let source = CGEventSource(stateID: .hidSystemState)
    private var flags: CGEventFlags = []
    private var downKeys = Set<CGKeyCode>()

    /// macOS virtual keycode → the modifier flag it toggles (nil = not a modifier).
    private func modifierFlag(for keyCode: Int) -> CGEventFlags? {
        switch keyCode {
        case 55: return .maskCommand       // Command
        case 56, 60: return .maskShift     // Shift L/R
        case 58, 61: return .maskAlternate // Option L/R
        case 59, 62: return .maskControl   // Control L/R
        case 57: return .maskAlphaShift    // Caps Lock
        default: return nil
        }
    }

    /// action: 0=down, 1=up.
    func handleKey(action: Int, macKeyCode: Int) {
        let isDown = (action == 0)
        let key = CGKeyCode(macKeyCode)
        if let mod = modifierFlag(for: macKeyCode) {
            if isDown { flags.insert(mod) } else { flags.remove(mod) }
        }
        if isDown { downKeys.insert(key) } else { downKeys.remove(key) }
        guard let event = CGEvent(keyboardEventSource: source,
                                  virtualKey: key,
                                  keyDown: isDown) else { return }
        event.flags = flags
        event.post(tap: .cghidEventTap)
    }

    /// Clear modifier state (call on client disconnect to avoid a stuck ⌘/⇧).
    func reset() {
        // Release any keys still physically "down" (their key-up never arrived,
        // e.g. the client disconnected mid-hold) so nothing sticks on the Mac.
        for key in downKeys {
            if let up = CGEvent(keyboardEventSource: source, virtualKey: key, keyDown: false) {
                up.flags = []
                up.post(tap: .cghidEventTap)
            }
        }
        downKeys.removeAll()
        flags = []
    }
}
