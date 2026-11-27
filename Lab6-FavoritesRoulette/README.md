# Dastarkhan Roulette · Lab 6

**Student:** Alikhan Myngbay

A single-screen UIKit app that shows a random card from my 10 favorite dishes of Kazakh cuisine.
Every tap on **Spin the Roulette** flips the card and shows a new dish: image, title and description change together.
The same dish never appears twice in a row.

## How it is built

- iOS App template, Storyboard interface, Swift. Display name: *Dastarkhan Roulette*.
- `Favorite` struct (title, description, imageName); the 10 favorites live in `FavoritesLibrary.all`.
- `Main.storyboard` uses `UIImageView`, `UILabel` and `UIButton`. **Auto Layout is turned off**
  (no constraints in any storyboard): the views use autoresizing masks, so the card stretches on bigger iPhones,
  the image keeps its proportions (Aspect Fill + Clip to Bounds) and the description shrinks its font if needed.
- On launch the screen shows a "Ready to spin?" card, not empty views.
- No force unwraps outside `@IBOutlet` declarations.
- Custom `LaunchScreen.storyboard` (logo + app name on the app's background colour, no constraints)
  and a custom 1024×1024 `AppIcon` without transparency.

## Screenshots

| Launch screen | Main screen | Home Screen icon |
|---|---|---|
| ![Launch](Screenshots/launch.png) | ![Main](Screenshots/main.png) | ![Icon](Screenshots/home.png) |
