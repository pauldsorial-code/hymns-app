import Foundation
import AVFoundation
import Combine

@MainActor
final class AudioManager: NSObject, ObservableObject, AVAudioPlayerDelegate, AVAudioRecorderDelegate {
    @Published var isPlaying: Bool = false
    @Published var playingFileName: String? = nil
    @Published var currentTime: Double = 0
    @Published var duration: Double = 0
    @Published var playbackRate: Float = 1.0
    @Published var isLooping: Bool = false

    @Published var isRecording: Bool = false
    @Published var recordingElapsed: Double = 0
    @Published var lastError: String? = nil

    private var player: AVAudioPlayer?
    private var recorder: AVAudioRecorder?
    private var timer: Timer?
    private var activeRecordingURL: URL?

    func play(url: URL, identifier: String) {
        stopPlayback()
        do {
            #if os(iOS)
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default)
            try session.setActive(true)
            #endif
            let audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer.delegate = self
            audioPlayer.enableRate = true
            audioPlayer.rate = playbackRate
            audioPlayer.numberOfLoops = isLooping ? -1 : 0
            audioPlayer.prepareToPlay()
            audioPlayer.play()

            self.player = audioPlayer
            self.playingFileName = identifier
            self.duration = audioPlayer.duration
            self.currentTime = 0
            self.isPlaying = true
            startTimer()
        } catch {
            lastError = "Unable to play audio: \(error.localizedDescription)"
        }
    }

    func togglePlayPause() {
        guard let player else { return }
        if player.isPlaying {
            player.pause()
            isPlaying = false
        } else {
            player.rate = playbackRate
            player.play()
            isPlaying = true
        }
    }

    func seek(to time: Double) {
        guard let player else { return }
        player.currentTime = max(0, min(time, player.duration))
        currentTime = player.currentTime
    }

    func setRate(_ rate: Float) {
        playbackRate = rate
        player?.rate = rate
    }

    func toggleLoop() {
        isLooping.toggle()
        player?.numberOfLoops = isLooping ? -1 : 0
    }

    func stopPlayback() {
        player?.stop()
        player = nil
        isPlaying = false
        playingFileName = nil
        currentTime = 0
        duration = 0
        stopTimerIfIdle()
    }

    func startRecording(to url: URL) {
        stopPlayback()
        lastError = nil

        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
            try session.setActive(true)
        } catch {
            lastError = "Audio session error: \(error.localizedDescription)"
            return
        }
        #endif

        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]

        do {
            let rec = try AVAudioRecorder(url: url, settings: settings)
            rec.delegate = self
            rec.prepareToRecord()
            rec.record()
            self.recorder = rec
            self.activeRecordingURL = url
            self.recordingElapsed = 0
            self.isRecording = true
            startTimer()
        } catch {
            lastError = "Unable to start recording: \(error.localizedDescription)"
        }
    }

    func stopRecording() -> (url: URL, duration: Double)? {
        guard let rec = recorder, let url = activeRecordingURL else { return nil }
        let elapsed = max(rec.currentTime, recordingElapsed)
        rec.stop()
        recorder = nil
        activeRecordingURL = nil
        isRecording = false
        stopTimerIfIdle()
        return (url, elapsed)
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self else { return }
                if let p = self.player, p.isPlaying {
                    self.currentTime = p.currentTime
                }
                if let r = self.recorder, r.isRecording {
                    self.recordingElapsed = r.currentTime
                }
            }
        }
    }

    private func stopTimerIfIdle() {
        if !isPlaying && !isRecording {
            timer?.invalidate()
            timer = nil
        }
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            if !self.isLooping {
                self.isPlaying = false
                self.currentTime = 0
                self.stopTimerIfIdle()
            }
        }
    }
}
