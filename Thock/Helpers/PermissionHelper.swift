//
//  PermissionHelper.swift
//  Thock
//
//  Created by Kamil Łobiński on 07/03/2025.
//

import AppKit
import ApplicationServices
import CoreGraphics

/// Privacy permissions Thock relies on.
///
/// Playing sounds only listens to key events (a `.listenOnly` event tap), which
/// needs Input Monitoring. Blocking key events in cleaning mode (a `.defaultTap`)
/// needs Accessibility, which macOS 27.3 lists under System & App Protection
/// Override for apps without an assistive-technology designation.
enum PermissionHelper {

    // MARK: - Key sounds

    /// Whether Thock may listen to key events. Input Monitoring is enough, and so is
    /// Accessibility, the only permission Thock 1.24 and earlier asked for.
    static func canListenToKeys(
        inputMonitoring: () -> Bool = isInputMonitoringGranted,
        accessibility: () -> Bool = isAccessibilityGranted
    ) -> Bool {
        inputMonitoring() || accessibility()
    }

    // MARK: - Input Monitoring

    static func isInputMonitoringGranted() -> Bool {
        CGPreflightListenEventAccess()
    }

    /// Adds Thock to the Input Monitoring list and opens that settings pane.
    static func requestInputMonitoring() {
        if !CGRequestListenEventAccess() {
            openSettings(pane: "Privacy_ListenEvent")
        }
    }

    // MARK: - Accessibility

    /// `AXIsProcessTrusted()` can stay `true` for a while after access is revoked,
    /// so this also checks that an AX call is actually allowed.
    static func isAccessibilityGranted() -> Bool {
        guard AXIsProcessTrusted() else { return false }
        var value: CFTypeRef?
        let error = AXUIElementCopyAttributeValue(AXUIElementCreateSystemWide(), kAXFocusedApplicationAttribute as CFString, &value)
        return error != .apiDisabled
    }

    /// Adds Thock to the Accessibility list (System & App Protection Override on
    /// macOS 27.3 and later) and opens that settings pane.
    static func requestAccessibility() {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: false] as CFDictionary
        _ = AXIsProcessTrustedWithOptions(options)
        openSettings(pane: "Privacy_Accessibility")
    }

    // MARK: - Private

    private static func openSettings(pane: String) {
        if let url = URL(string: "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?\(pane)") {
            NSWorkspace.shared.open(url)
        }
    }
}
