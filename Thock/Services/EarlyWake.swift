//
//  EarlyWake.swift
//  Thock
//

import AppKit

/// Starts the audio output on clicks and app switches, which often come right before typing.
///
/// Starting takes about 35 ms, so waiting for the first key after a pause makes its sound late.
enum EarlyWake {
    /// Call once, on the main thread. Neither source needs a privacy permission.
    static func start() {
        NSEvent.addGlobalMonitorForEvents(matching: .leftMouseDown) { _ in wake() }
        NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didActivateApplicationNotification,
            object: nil,
            queue: .main
        ) { _ in wake() }
    }

    private static func wake() {
        guard AppEngine.shared.isEnabled() else { return }
        SoundManager.playbackQueue.async { SoundManager.shared.wakeOutput() }
    }
}
