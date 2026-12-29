import AppKit
import Carbon
import IOKit

/// While any app has Secure Input on, macOS hides every key except the modifiers from Thock.
/// Password fields turn it on, and so does Secure Keyboard Entry in Terminal. The event tap
/// still reports itself as enabled and nothing can bypass it, so all Thock can do is say so.
enum SecureInput {
    static var isActive: Bool { IsSecureEventInputEnabled() }

    /// The name of the app that turned Secure Input on, if macOS knows it.
    static var appName: String? {
        // CGSessionCopyCurrentDictionary has this key too, but there it follows the app in front.
        let root = IORegistryGetRootEntry(kIOMainPortDefault)
        defer { IOObjectRelease(root) }
        let users = IORegistryEntryCreateCFProperty(root, "IOConsoleUsers" as CFString, kCFAllocatorDefault, 0)?
            .takeRetainedValue() as? [[String: Any]]
        guard let pid = users?.compactMap({ $0["kCGSSessionSecureInputPID"] as? pid_t }).first else { return nil }
        return NSRunningApplication(processIdentifier: pid)?.localizedName
    }
}
