// Tests for closing the overlay control bar with Esc from the keyboard event tap.
// See KeyOverlayManager.handleKeyEvent(keyCode:isKeyDown:).

import Testing
@testable import Thock

@Suite(.serialized)
@MainActor
struct KeyOverlayControlBarTests {

    private let escape: Int64 = 53

    private func withControlBar(_ body: (KeyOverlayManager) -> Void) {
        let settings = SettingsManager.shared
        let originalMode = settings.keyOverlayMode
        let originalEnabled = settings.keyOverlayEnabled
        settings.keyOverlayMode = "keyboard"
        let manager = KeyOverlayManager.shared
        defer {
            manager.hideControlBar()
            manager.setEnabled(false)
            settings.keyOverlayMode = originalMode
            settings.keyOverlayEnabled = originalEnabled
        }
        manager.showControlBar()
        #expect(manager.isControlBarVisible)
        body(manager)
    }

    @Test func escapeFromTheTapHidesTheControlBar() {
        withControlBar { manager in
            manager.handleKeyEvent(keyCode: escape, isKeyDown: true)
            #expect(!manager.isControlBarVisible)
        }
    }

    @Test func otherKeysAndEscapeReleaseKeepTheControlBar() {
        withControlBar { manager in
            manager.handleKeyEvent(keyCode: 0, isKeyDown: true)
            manager.handleKeyEvent(keyCode: 0, isKeyDown: false)
            manager.handleKeyEvent(keyCode: escape, isKeyDown: false)
            #expect(manager.isControlBarVisible)
        }
    }
}
