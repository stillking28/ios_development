//
//  ViewController.swift
//  DalaPlayer
//
//  Layout is built in Main.storyboard with nested stack views.
//  This controller keeps the player state and refreshes the whole screen from it.
//

import AVFoundation
import UIKit

class ViewController: UIViewController {

    @IBOutlet private weak var coverImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var artistLabel: UILabel!
    @IBOutlet private weak var positionLabel: UILabel!
    @IBOutlet private weak var playPauseButton: UIButton!

    // MARK: - State (the single source of truth for the screen)

    private let tracks = TrackLibrary.tracks
    private var currentIndex = 0
    private var isPlaying = false

    /// Stored as a property so the player lives as long as the screen does.
    private var player: AVAudioPlayer?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        configureAudioSession()
        loadCurrentTrack()
        refreshUI()
    }

    // MARK: - Actions

    @IBAction private func playPauseTapped(_ sender: UIButton) {
        if isPlaying {
            player?.pause()
            isPlaying = false
        } else {
            if player == nil {
                loadCurrentTrack()
            }
            isPlaying = player?.play() ?? false
        }
        refreshUI()
    }

    @IBAction private func nextTapped(_ sender: UIButton) {
        switchTrack(by: 1)
    }

    @IBAction private func previousTapped(_ sender: UIButton) {
        switchTrack(by: -1)
    }

    // MARK: - Playback

    /// Moves to another track with wrap-around and keeps the play state.
    private func switchTrack(by offset: Int) {
        let wasPlaying = isPlaying
        currentIndex = (currentIndex + offset + tracks.count) % tracks.count
        loadCurrentTrack()

        if wasPlaying {
            isPlaying = player?.play() ?? false
        }
        refreshUI()
    }

    private func loadCurrentTrack() {
        player?.stop()
        player = nil

        let track = tracks[currentIndex]
        let fileURL = Bundle.main.url(forResource: track.fileName, withExtension: TrackLibrary.fileExtension)
            ?? Bundle.main.url(forResource: track.fileName, withExtension: TrackLibrary.fileExtension, subdirectory: "Audio")
        guard let url = fileURL else {
            reportProblem("File \(track.fileName).\(TrackLibrary.fileExtension) is missing from the app bundle.")
            return
        }

        do {
            let newPlayer = try AVAudioPlayer(contentsOf: url)
            newPlayer.delegate = self
            newPlayer.prepareToPlay()
            player = newPlayer
        } catch {
            reportProblem("Could not play \(track.fileName): \(error.localizedDescription)")
        }
    }

    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
        } catch {
            print("⚠️ Audio session error: \(error)")
        }
    }

    /// A missing or broken file never crashes the app: we print the problem and show an alert.
    private func reportProblem(_ message: String) {
        print("⚠️ \(message)")
        isPlaying = false

        guard view.window != nil, presentedViewController == nil else { return }
        let alert = UIAlertController(title: "Playback problem", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - UI

    private func refreshUI() {
        let track = tracks[currentIndex]

        coverImageView.image = UIImage(named: track.coverImageName)
        titleLabel.text = track.title
        artistLabel.text = track.artist
        positionLabel.text = "Track \(currentIndex + 1) of \(tracks.count)"

        let symbolName = isPlaying ? "pause.fill" : "play.fill"
        playPauseButton.configuration?.image = UIImage(systemName: symbolName)
        playPauseButton.accessibilityLabel = isPlaying ? "Pause" : "Play"
    }
}

// MARK: - AVAudioPlayerDelegate

extension ViewController: AVAudioPlayerDelegate {

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        // When a track finishes, the next one starts automatically.
        DispatchQueue.main.async {
            self.switchTrack(by: 1)
        }
    }
}
