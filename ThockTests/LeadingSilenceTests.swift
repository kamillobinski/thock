import AVFoundation
import Testing
@testable import Thock

struct LeadingSilenceTests {
    private func makeBuffer(_ channels: [[Float]]) -> AVAudioPCMBuffer {
        let format = AVAudioFormat(standardFormatWithSampleRate: 44100, channels: AVAudioChannelCount(channels.count))!
        let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(channels[0].count))!
        buffer.frameLength = buffer.frameCapacity
        for (index, samples) in channels.enumerated() {
            samples.withUnsafeBufferPointer {
                buffer.floatChannelData![index].update(from: $0.baseAddress!, count: samples.count)
            }
        }
        return buffer
    }

    private func samples(of buffer: AVAudioPCMBuffer, channel: Int) -> [Float] {
        Array(UnsafeBufferPointer(start: buffer.floatChannelData![channel], count: Int(buffer.frameLength)))
    }

    /// Frames kept before the attack at the 44.1 kHz these buffers use
    private let fadeFrames = 44

    @Test func keepsAFadeInBeforeTheAttack() {
        // Noise below the threshold, then the attack starts in the right channel
        let noise = [Float](repeating: 0.004, count: 200)
        let buffer = makeBuffer([noise + [0, 1, 0.5], noise + [0.5, 1, 0.5]])
        LeadingSilence.trim(buffer)

        let left = samples(of: buffer, channel: 0)
        let right = samples(of: buffer, channel: 1)
        #expect(left.count == fadeFrames + 3)
        #expect(Array(left.suffix(3)) == [0, 1, 0.5])
        #expect(Array(right.suffix(3)) == [0.5, 1, 0.5])

        // The noise rises from silence to its recorded level just before the attack
        let fade = left.prefix(fadeFrames)
        #expect(fade.first == 0)
        #expect(zip(fade, fade.dropFirst()).allSatisfy { $0 < $1 })
        #expect(abs(fade[fadeFrames / 2] - 0.002) < 0.00001)
        #expect(Array(right.prefix(fadeFrames)) == Array(fade))
    }

    @Test func dropsTheQuietLeadInBeforeTheHit() {
        // A key rustling on its way down, well above silence, then the hit
        let rustle = (0..<1000).map { Float($0 % 2 == 0 ? 0.15 : -0.15) }
        let buffer = makeBuffer([rustle + [1, 0.5]])
        LeadingSilence.trim(buffer)
        #expect(buffer.frameLength == AVAudioFrameCount(fadeFrames + 2))
        #expect(Array(samples(of: buffer, channel: 0).suffix(2)) == [1, 0.5])
    }

    @Test func keepsAnEarlyClickBeforeTheHit() {
        // A clicky switch clicks at a fifth of the level of the hit that follows
        let silence = [Float](repeating: 0, count: 200)
        let click: [Float] = [0.2, -0.2] + [Float](repeating: 0.05, count: 300)
        let buffer = makeBuffer([silence + click + [1, 0.5]])
        LeadingSilence.trim(buffer)
        #expect(Array(samples(of: buffer, channel: 0).dropFirst(fadeFrames)) == click + [1, 0.5])
    }

    @Test func measuresSilenceAgainstTheSoundsOwnPeak() {
        // The same sound at a hundredth of the level trims at the same frame
        let noise = [Float](repeating: 0.00004, count: 200)
        let buffer = makeBuffer([noise + [0.005, 0.01, 0.005]])
        LeadingSilence.trim(buffer)
        #expect(buffer.frameLength == AVAudioFrameCount(fadeFrames + 3))
    }

    @Test func leavesSoundsThatStartWithinTheFadeInAlone() {
        let sound = [Float](repeating: 0.004, count: fadeFrames) + [1, 0.5]
        let buffer = makeBuffer([sound])
        LeadingSilence.trim(buffer)
        #expect(samples(of: buffer, channel: 0) == sound)
    }

    @Test func keepsSoundsThatStartImmediately() {
        let buffer = makeBuffer([[0.9, 0.1, 0]])
        LeadingSilence.trim(buffer)
        #expect(samples(of: buffer, channel: 0) == [0.9, 0.1, 0])
    }

    @Test func leavesSilentSoundsAlone() {
        let buffer = makeBuffer([[0, 0, 0, 0]])
        LeadingSilence.trim(buffer)
        #expect(buffer.frameLength == 4)
    }
}
