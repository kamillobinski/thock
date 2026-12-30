import AVFoundation
import Accelerate

/// Drops the dead air and quiet lead-in a recording carries before its attack, so a sound starts when its key does.
enum LeadingSilence {
    /// Samples quieter than this fraction of the sound's peak count as lead-in (-15 dB).
    /// High enough to skip the rustle of a key on its way down, low enough to keep the early click of a clicky switch.
    static let threshold: Float = 0.18

    /// Seconds kept before the attack and faded in, so the trimmed sound starts without a click
    static let fadeIn = 0.001

    /// Removes the lead-in from a buffer in place, keeping a short fade-in before the attack.
    /// Silent and empty buffers are left alone, and so are sounds that start within the fade-in.
    static func trim(_ buffer: AVAudioPCMBuffer) {
        guard let channels = buffer.floatChannelData else { return }
        let frameCount = Int(buffer.frameLength)
        let channelCount = Int(buffer.format.channelCount)

        var peak: Float = 0
        for channel in 0..<channelCount {
            var channelPeak: Float = 0
            vDSP_maxmgv(channels[channel], 1, &channelPeak, vDSP_Length(frameCount))
            peak = max(peak, channelPeak)
        }
        let floor = peak * threshold
        guard floor > 0 else { return }

        // The attack is the first frame where any channel rises above the floor
        let attack = (0..<channelCount).compactMap { channel in
            (0..<frameCount).first { abs(channels[channel][$0]) >= floor }
        }.min() ?? 0
        let fadeFrames = Int(buffer.format.sampleRate * fadeIn)
        let start = attack - fadeFrames
        guard start > 0 else { return }

        for channel in 0..<channelCount {
            memmove(channels[channel], channels[channel] + start, (frameCount - start) * MemoryLayout<Float>.size)
            for frame in 0..<fadeFrames {
                channels[channel][frame] *= Float(frame) / Float(fadeFrames)
            }
        }
        buffer.frameLength = AVAudioFrameCount(frameCount - start)
    }
}
