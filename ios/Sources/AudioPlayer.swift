import AVFoundation
import Foundation

@MainActor
final class AudioPlayer: ObservableObject {
    @Published private(set) var title = "Choose a song"
    @Published private(set) var isPlaying = false
    @Published private(set) var progress: Double = 0
    @Published private(set) var duration: Double = 0
    @Published private(set) var message = "Import an audio file to start listening."

    private var player: AVAudioPlayer?
    private var timer: Timer?

    func load(url: URL) {
        let accessGranted = url.startAccessingSecurityScopedResource()
        defer {
            if accessGranted { url.stopAccessingSecurityScopedResource() }
        }

        do {
            let data = try Data(contentsOf: url)
            let audio = try AVAudioPlayer(data: data)
            audio.prepareToPlay()
            player?.stop()
            player = audio
            title = url.deletingPathExtension().lastPathComponent
            duration = audio.duration
            progress = 0
            isPlaying = false
            message = "Ready to play"
            startProgressTimer()
        } catch {
            message = "Could not open this audio file."
        }
    }

    func togglePlayback() {
        guard let player else {
            message = "Import a song first."
            return
        }
        if player.isPlaying {
            player.pause()
            isPlaying = false
            message = "Paused"
        } else {
            player.play()
            isPlaying = true
            message = "Now playing"
        }
    }

    func seek(to value: Double) {
        guard let player else { return }
        let newTime = min(max(value, 0), duration)
        player.currentTime = newTime
        progress = newTime
    }

    func skip(seconds: Double) {
        seek(to: progress + seconds)
    }

    func formattedTime(_ value: Double) -> String {
        guard value.isFinite else { return "0:00" }
        let seconds = max(0, Int(value))
        return "\(seconds / 60):" + String(format: "%02d", seconds % 60)
    }

    private func startProgressTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self, let player = self.player else { return }
                self.progress = player.currentTime
                self.isPlaying = player.isPlaying
                if !player.isPlaying && player.currentTime >= player.duration {
                    self.message = "Finished"
                }
            }
        }
    }

    deinit {
        timer?.invalidate()
    }
}
