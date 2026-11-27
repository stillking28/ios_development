# Dala Player · Lab: Music Player (UIStackView & Auto Layout)

**Student:** Alikhan Myngbay

A single-screen music player: square cover, title, artist and Previous / Play-Pause / Next controls
that play 10 audio files bundled with the app.

## Layout (Main.storyboard only)

- Vertical **root stack** → cover `UIImageView`, a vertical **labels stack** (position, title, artist)
  and a horizontal **controls stack** (`fillEqually`) with three buttons (`backward.fill`, `play.fill`/`pause.fill`, `forward.fill`).
- Only four constraints place the root stack: leading/trailing **20 pt** to the Safe Area, **centered vertically**,
  and `top ≥ Safe Area + 20` as a guard. One more constraint keeps the cover **1:1**.
- No layout code in Swift.

## Data and playback

- `Track` struct (`title`, `artist`, `fileName`, `coverImageName`); the list lives in `TrackLibrary.tracks`.
- 10 MP3 files in the `Audio` folder (part of the app target) and 10 covers in `Assets.xcassets`.
- `Bundle.main.url(forResource:withExtension:)` + `AVAudioPlayer`. The player is a stored property, so it lives as long as the screen.
- Play/Pause toggles playback and the icon; Next/Previous wrap around and keep the play state;
  `audioPlayerDidFinishPlaying` starts the next track automatically.
- A missing or broken file is handled with `guard`/`do-catch`: a clear `print` plus an alert, no crash.
- The current index and play state are kept in one place; `refreshUI()` redraws the whole screen after every tap.

**Audio licence:** all 10 tracks and covers were generated procedurally for this project
(synthesised dombra-like plucks, drones and drums), so they are free of any copyright. Each file is ~0.6 MB.

## Screenshots and recording

| iPhone SE (3rd gen) | iPhone 16 Pro Max |
|---|---|
| ![SE](Screenshots/se.png) | ![Pro Max](Screenshots/promax.png) |

Screen recording (play, pause, next, previous, wrap-around): [Screenshots/demo.mp4](Screenshots/demo.mp4)
