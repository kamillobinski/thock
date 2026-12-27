import Foundation
import Testing
@testable import Thock

struct SoundpackConfigTests {
    private let backspaceKeyCode: Int64 = 51

    /// A soundpack with a default sound and one sound named after each given key
    private func makeConfig(keys: [String]) throws -> SoundpackConfig {
        let sounds = Dictionary(uniqueKeysWithValues: (["default"] + keys).map {
            ($0, ["down": ["\($0)-down.wav"], "up": ["\($0)-up.wav"]])
        })
        let json: [String: Any] = [
            "id": UUID().uuidString,
            "metadata": ["name": "Test", "brand": "Test", "author": "Test"],
            "license": ["type": "MIT", "url": ""],
            "sounds": sounds
        ]
        return try JSONDecoder().decode(SoundpackConfig.self, from: JSONSerialization.data(withJSONObject: json))
    }

    @Test(arguments: ["backspace", "del"])
    func backspacePlaysItsOwnSoundUnderEitherName(name: String) throws {
        let sound = try makeConfig(keys: [name]).sound(for: KeyMapper.fromKeyCode(backspaceKeyCode))
        #expect(sound?.down == ["\(name)-down.wav"])
        #expect(sound?.up == ["\(name)-up.wav"])
    }

    @Test func backspaceIsNotMistakenForForwardDelete() throws {
        // mechvibes2thock.py writes "backspace" for Backspace and "del" for Forward Delete
        let config = try makeConfig(keys: ["backspace", "del"])
        #expect(config.sound(for: KeyMapper.fromKeyCode(backspaceKeyCode))?.down == ["backspace-down.wav"])
    }

    @Test func keysWithoutTheirOwnSoundPlayTheDefault() throws {
        let config = try makeConfig(keys: ["enter"])
        #expect(config.sound(for: KeyMapper.fromKeyCode(backspaceKeyCode))?.down == ["default-down.wav"])
        #expect(config.sound(for: "a")?.down == ["default-down.wav"])
        #expect(config.sound(for: "enter")?.down == ["enter-down.wav"])
    }
}
