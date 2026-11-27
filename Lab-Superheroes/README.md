# Heroes · Lab: Superheroes List & Detail with a Real API

**Student:** Alikhan Myngbay

Loads all 563 heroes from the [Superhero API](https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json)
with one request, lists them in a table and opens a designed detail page on tap.
UI is built in the Storyboard; networking uses only `URLSession` and `Codable`.

## Data flow (for the defence)

1. `HeroesViewController.viewDidLoad` starts the activity indicator and calls `HeroService.fetchAllHeroes`.
2. `URLSession.shared.dataTask` downloads `all.json` on a **background** queue.
3. In the completion handler the JSON is decoded with `JSONDecoder` into `[Hero]` (still in the background).
4. `DispatchQueue.main.async` passes the result back to the **main thread**: UIKit is not thread-safe,
   and every UI update (stopping the spinner, `reloadData()`, setting images) must happen on the main thread.
5. The table view asks the data source for cells; `HeroCell.configure(with:)` sets the name and the gender mark every time,
   so fast scrolling never shows wrong data from a reused cell.
6. Tapping a row triggers the `showHeroDetail` segue; `prepare(for:sender:)` passes the selected `Hero` forward,
   so the detail page does **not** download it again. Only the image is downloaded there
   (`URLSession` → `Data` → `UIImage(data:)`), with a placeholder and a spinner until it arrives.

## Messy data

All text fields are optional in the models. `HeroText.display(_:)` turns `"-"`, `null`, empty strings, `"0 cm"`, `"0 kg"`
and `"- lb"` into **"Unknown"**, so nothing raw or broken is shown and nothing crashes.

## List cell

Shows only the **name** and the **gender as an icon + colour**: `figure.stand` (blue) for Male,
`figure.stand.dress` (pink) for Female and `questionmark` (gray) for unknown `"-"`.
The cell is interactive: while touched, the card springs down to 95% and fades a little.

## Detail page: properties and how they are shown

| # | Property | Group | Presentation |
|---|---|---|---|
| — | Image (`lg`) and name | images, root | Large 4:5 card with placeholder + spinner, heavy 34 pt title |
| 1–6 | Intelligence, Strength, Speed, Durability, Power, Combat | powerstats | Six rows with an SF Symbol, an **animated progress bar** coloured red/orange/green by value and the number; total power in the header; **tap the card to replay** the animation |
| 7 | Full name | biography | Subtitle under the name |
| 8 | Publisher | biography | Tinted chip with a book icon |
| 9 | Alignment | biography | Coloured chip: green "Hero", red "Villain", orange "Neutral" |
| 10–15 | Gender, Race, Height, Weight, Eye color, Hair color | appearance | **Appearance** tab of the segmented info card (height/weight show both metric and imperial) |
| 16–19 | Aliases, Place of birth, First appearance, Alter egos | biography | **Biography** tab |
| 20–23 | Occupation, Base, Teams, Relatives | work, connections | **Work** tab |

The segmented control switches sections with a cross-dissolve animation. Colours support Dark Mode.

## Screenshots

| List | Detail (hero 1) | Detail (hero 2) |
|---|---|---|
| ![List](Screenshots/list.png) | ![Detail 1](Screenshots/detail1.png) | ![Detail 2](Screenshots/detail2.png) |
