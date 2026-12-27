// Tests for cleaning mode's Accessibility requirement. Blocking keys needs
// Accessibility, so without it cleaning mode must stay off.
// See SettingsEngine.setCleaningMode(_:).

import Foundation
import Testing
@testable import Thock

@Suite(.serialized)
struct CleaningModeTests {

    /// Runs `body` with a stubbed Accessibility check and restores the real
    /// check, the request handler and the cleaning mode state afterwards.
    private func withAccessibility(
        granted: Bool,
        _ body: (_ requestCount: () -> Int) throws -> Void
    ) rethrows {
        let engine = SettingsEngine.shared
        let originalCheck = engine.isAccessibilityGranted
        let originalRequest = engine.requestAccessibility
        let originalCleaningMode = SettingsManager.shared.isCleaningMode
        defer {
            engine.isAccessibilityGranted = originalCheck
            engine.requestAccessibility = originalRequest
            SettingsManager.shared.isCleaningMode = originalCleaningMode
        }

        var requests = 0
        engine.isAccessibilityGranted = { granted }
        engine.requestAccessibility = { requests += 1 }
        try body { requests }
    }

    /// Counts `cleaningModeDidChange` notifications posted while `body` runs.
    private func countCleaningModeNotifications(_ body: () -> Void) -> Int {
        let counter = Counter()
        let observer = NotificationCenter.default.addObserver(
            forName: .cleaningModeDidChange, object: nil, queue: nil
        ) { _ in counter.increment() }
        defer { NotificationCenter.default.removeObserver(observer) }
        body()
        return counter.value
    }

    @Test func enablingWithoutAccessibilityKeepsCleaningModeOff() {
        withAccessibility(granted: false) { requestCount in
            SettingsManager.shared.isCleaningMode = false

            let notifications = countCleaningModeNotifications {
                SettingsEngine.shared.setCleaningMode(true)
            }

            #expect(SettingsEngine.shared.isCleaningModeEnabled() == false)
            #expect(requestCount() == 1)
            #expect(notifications == 1)
        }
    }

    @Test func toggleWithoutAccessibilityReturnsFalseAndNotifies() {
        withAccessibility(granted: false) { requestCount in
            SettingsManager.shared.isCleaningMode = false

            var result = true
            let notifications = countCleaningModeNotifications {
                result = SettingsEngine.shared.toggleCleaningMode()
            }

            #expect(result == false)
            #expect(SettingsEngine.shared.isCleaningModeEnabled() == false)
            #expect(requestCount() == 1)
            #expect(notifications == 1)
        }
    }

    @Test func disablingWithoutAccessibilityTurnsCleaningModeOff() {
        withAccessibility(granted: false) { requestCount in
            SettingsManager.shared.isCleaningMode = true

            var result = true
            let notifications = countCleaningModeNotifications {
                result = SettingsEngine.shared.toggleCleaningMode()
            }

            #expect(result == false)
            #expect(SettingsEngine.shared.isCleaningModeEnabled() == false)
            #expect(requestCount() == 0)
            #expect(notifications == 1)
        }
    }

    @Test func enablingWithAccessibilityTurnsCleaningModeOn() {
        withAccessibility(granted: true) { requestCount in
            SettingsManager.shared.isCleaningMode = false

            var result = false
            let notifications = countCleaningModeNotifications {
                result = SettingsEngine.shared.toggleCleaningMode()
            }

            #expect(result == true)
            #expect(SettingsEngine.shared.isCleaningModeEnabled() == true)
            #expect(requestCount() == 0)
            #expect(notifications == 1)
        }
    }
}

/// Thread-safe counter for the notification observer block.
private final class Counter: @unchecked Sendable {
    private let lock = NSLock()
    private var count = 0

    var value: Int { lock.withLock { count } }

    func increment() { lock.withLock { count += 1 } }
}
