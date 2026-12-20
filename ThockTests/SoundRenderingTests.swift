import Foundation
import Testing
@testable import Thock

struct SoundRenderingTests {
    /// Frames of output that carry signal when one sound is rendered on its own
    private func renderedFrames(of sound: SoundManager.PCMSound) -> Int {
        let manager = SoundManager(audioOutputEnabled: false)
        manager.enqueue(sound, pitchVariation: 0, latencyId: nil, position: nil, source: .keyboard)
        var output = [Float](repeating: 0, count: 1024)
        output.withUnsafeMutableBufferPointer {
            manager.renderSamples(into: $0.baseAddress!, frameCount: 512)
        }
        return stride(from: 0, to: output.count, by: 2).count { output[$0] != 0 }
    }

    // The offline manager renders at 44.1 kHz
    @Test func soundsPlayAtTheirRecordedSampleRate() {
        let samples = [Float](repeating: 0.8, count: 200)
        #expect(renderedFrames(of: .init(data: samples, frameCount: 100, sampleRate: 44100)) == 100)
        #expect(renderedFrames(of: .init(data: samples, frameCount: 100, sampleRate: 22050)) == 200)
        #expect(renderedFrames(of: .init(data: samples, frameCount: 100, sampleRate: 88200)) == 50)
    }

    @Test func keepsFractionalPositionAcrossRenderBlocks() {
        // A 48 kHz sound on the 44.1 kHz offline output: most output frames fall between source frames
        let frameCount = 300
        let ramp = (0..<frameCount).map { 0.1 + Float($0) * 0.001 }
        let sound = SoundManager.PCMSound(data: ramp.flatMap { [$0, -$0] }, frameCount: frameCount, sampleRate: 48000)
        let manager = SoundManager(audioOutputEnabled: false)
        manager.enqueue(sound, pitchVariation: 0, latencyId: nil, position: nil, source: .keyboard)

        let blockFrames = 64
        var output = [Float](repeating: 0, count: 5 * blockFrames * 2)
        output.withUnsafeMutableBufferPointer { buffer in
            for block in 0..<5 {
                manager.renderSamples(into: buffer.baseAddress! + block * blockFrames * 2, frameCount: blockFrames)
            }
        }

        let step = 48000.0 / 44100.0
        let gain = output[0] / ramp[0]
        let playedFrames = Int((Double(frameCount) / step).rounded(.up))
        for frame in 0..<(5 * blockFrames) {
            let position = Double(frame) * step
            if frame >= playedFrames {
                #expect(output[frame * 2] == 0, "The sound ends after \(playedFrames) frames")
            } else if position >= 1, position <= Double(frameCount - 2) {
                let expected = (0.1 + Float(position) * 0.001) * gain
                #expect(abs(output[frame * 2] - expected) < 0.0001)
                #expect(abs(output[frame * 2 + 1] + expected) < 0.0001)
            }
        }
    }

    @Test func recoveryDetachesTheNewestVoiceBeforeTeardownCallbacksRender() throws {
        let manager = SoundManager(audioOutputEnabled: false)
        let older = SoundManager.PCMSound(data: Array(repeating: 0.8, count: 1024), frameCount: 512)
        let newest = SoundManager.PCMSound(data: Array(repeating: -0.4, count: 8), frameCount: 4)
        let position = SoundPosition(azimuth: 30, elevation: -10)
        let latencyID = UUID()
        manager.enqueue(older, pitchVariation: 0, latencyId: nil, position: nil, source: .keyboard)
        manager.enqueue(newest, pitchVariation: 0, latencyId: latencyID, position: position,
                        source: .mouse, playbackRate: 1.25)

        var output = [Float](repeating: 0, count: 64)
        let retained = try #require(manager.stopPlayback(preservingLatestSound: true) {
            // Model render callbacks that still run while the output stops. A late
            // snapshot would consume the short newest voice and retain the older one.
            for _ in 0..<3 {
                output.withUnsafeMutableBufferPointer {
                    manager.renderSamples(into: $0.baseAddress!, frameCount: 32)
                }
                #expect(output.allSatisfy { $0 == 0 }, "Teardown callbacks must not render pending voices")
            }
        })
        #expect(retained.sound === newest)
        #expect(retained.rate == 1.25)
        #expect(retained.source == .mouse)
        #expect(retained.position == position)
        #expect(retained.latencyId == latencyID)
        #expect(retained.sourcePosition == 0)
    }

    @Test func rendersIOCyclesLargerThanTheConfiguredBuffer() {
        let manager = SoundManager(audioOutputEnabled: false)
        // Every frame and channel differs, so a repeated block or swapped channels would show
        let samples = (0..<3000).flatMap { frame -> [Float] in
            let left = 0.1 + Float(frame) * 0.0002
            return [left, -left / 2]
        }
        let sound = SoundManager.PCMSound(data: samples, frameCount: 3000)
        manager.enqueue(sound, pitchVariation: 0, latencyId: nil, position: nil, source: .keyboard)

        // More frames than the largest buffer setting, so the cycle spans several render blocks
        let frames = 4096
        var output = [Float](repeating: 0, count: frames * 2)
        output.withUnsafeMutableBufferPointer {
            manager.fillOutput($0.baseAddress!, frameCount: frames)
        }

        let gain = output[0] / samples[0]
        #expect(gain > 0)
        for (index, sample) in samples.enumerated() {
            #expect(abs(output[index] - sample * gain) < 0.0001, "The sound continues across block boundaries")
        }
        #expect(output.dropFirst(samples.count).allSatisfy { $0 == 0 })
    }
}
