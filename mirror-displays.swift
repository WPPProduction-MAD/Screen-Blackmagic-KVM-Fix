// Compile with: swiftc mirror-displays.swift -o mirror-displays
// Run as root from a LaunchDaemon: ./mirror-displays
// Send Cmd+F1 (key code 0x7A) at the HID level, without requiring a GUI session or Accessibility permissions

import CoreGraphics
import Foundation

let src = CGEventSource(stateID: .hidSystemState)

let keyDown = CGEvent(keyboardEventSource: src, virtualKey: 0x7A, keyDown: true)!
let keyUp   = CGEvent(keyboardEventSource: src, virtualKey: 0x7A, keyDown: false)!

keyDown.flags = .maskCommand
keyUp.flags   = .maskCommand

keyDown.post(tap: .cghidEventTap)
keyUp.post(tap: .cghidEventTap)

// A short pause to ensure the event is processed
Thread.sleep(forTimeInterval: 0.2)
