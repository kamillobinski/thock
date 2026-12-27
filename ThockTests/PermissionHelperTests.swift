// Tests for the key sound permission gate. Input Monitoring is what new users
// grant; installs from 1.24 and earlier only have Accessibility.
// See PermissionHelper.canListenToKeys(inputMonitoring:accessibility:).

import Testing
@testable import Thock

struct PermissionHelperTests {

    @Test(arguments: [
        (inputMonitoring: true, accessibility: true, expected: true),
        (inputMonitoring: true, accessibility: false, expected: true),
        (inputMonitoring: false, accessibility: true, expected: true),
        (inputMonitoring: false, accessibility: false, expected: false)
    ])
    func eitherPermissionIsEnoughForKeySounds(inputMonitoring: Bool, accessibility: Bool, expected: Bool) {
        let result = PermissionHelper.canListenToKeys(
            inputMonitoring: { inputMonitoring },
            accessibility: { accessibility }
        )
        #expect(result == expected)
    }
}
