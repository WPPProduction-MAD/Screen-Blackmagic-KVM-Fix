// Compila con: swiftc mirror-displays.swift -o mirror-displays
// Ejecuta como root desde un LaunchDaemon: ./mirror-displays
// Envía Cmd+F1 (key code 0x7A) a nivel HID, sin necesitar sesión GUI ni permisos de Accesibilidad

import CoreGraphics
import Foundation

let src = CGEventSource(stateID: .hidSystemState)

let keyDown = CGEvent(keyboardEventSource: src, virtualKey: 0x7A, keyDown: true)!
let keyUp   = CGEvent(keyboardEventSource: src, virtualKey: 0x7A, keyDown: false)!

keyDown.flags = .maskCommand
keyUp.flags   = .maskCommand

keyDown.post(tap: .cghidEventTap)
keyUp.post(tap: .cghidEventTap)

// Pequeña pausa para asegurar que el evento se procesa
Thread.sleep(forTimeInterval: 0.2)
