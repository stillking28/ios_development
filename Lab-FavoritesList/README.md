# Kazakh Cuisine · Lab: Favorites List (UITableView & Custom Cells)

**Student:** Alikhan Myngbay  ·  **Theme:** Kazakh cuisine (20 dishes)

A `UITableView` with a custom cell: dish image, title, subtitle and a 0–5 rating drawn with `star.fill` / `star` SF Symbols.

- `FavoriteItem` struct (title, subtitle, imageName, rating); all 20 items live in `FavoritesLibrary.items`.
- Each dish has its own image in `Assets.xcassets` (illustrations generated for this project).
- `FavoriteCell` (own file) contains only `@IBOutlet`s and `configure(with:)`, which fully resets the reused cell.
- The prototype cell is designed in `Main.storyboard` (class `FavoriteCell`, reuse identifier `FavoriteCell`).
  Layout: outer horizontal stack → fixed 80×80 image + vertical stack (title, subtitle, horizontal stack of 5 stars).
  Constraints exist only on the image and on the outer stack; the chain goes from the top to the bottom of the cell,
  so the row height follows the content and long titles wrap instead of overlapping.
- The table view fills the Safe Area; `dequeueReusableCell(withIdentifier:for:)` + cast to `FavoriteCell`.

## Screenshots and recording

| iPhone SE (3rd gen) | iPhone 16 Pro Max |
|---|---|
| ![SE](Screenshots/se.png) | ![Pro Max](Screenshots/promax.png) |

Scrolling through the whole list: [Screenshots/scroll.mp4](Screenshots/scroll.mp4)
