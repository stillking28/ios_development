# Kazakh Cuisine Navigator · Lab: Favorites Navigator

**Student:** Alikhan Myngbay  ·  **Theme:** Kazakh cuisine

A list of 20 Kazakh dishes inside a `UINavigationController`. Tapping a dish opens a Detail screen with
a large image, title, subtitle, star rating and a description of the dish and its traditions.

## What goes where

- **Main.storyboard:** the navigation controller (initial view controller, *Prefers Large Titles* on), the list screen
  titled "Kazakh Cuisine", the prototype cell (image + title only), the **Show** segue `showDetail` from the cell
  to the Detail screen (small title), and all Auto Layout.
- **Swift:** the data model (`FavoriteItem`, `FavoritesLibrary`), the table view data source,
  `prepare(for:sender:)` (checks the identifier, casts `segue.destination`, uses `tableView.indexPathForSelectedRow`)
  and filling outlets in `DetailViewController.viewDidLoad`. No `pushViewController`, `instantiateViewController`,
  constraints, anchors or frames in code.
- The tapped row is deselected when you come back (also with the interactive edge swipe).
- Detail image: Aspect Fill + Clip to Bounds with a 4:3 aspect ratio; description `Lines = 0`; the screen scrolls.
- Both screens share one style: `AppBackground` colour (light/dark), the teal accent, system fonts, 16–20 pt spacing.
- Custom **App Icon** (1024×1024, no transparency) and a **Launch Screen** with the logo centered by constraints
  on the same background colour; it supports Dark Mode through the `AppBackground` colour set.

## Screenshots

| List | Detail | Launch Screen | App Icon |
|---|---|---|---|
| ![List](Screenshots/list.png) | ![Detail](Screenshots/detail.png) | ![Launch](Screenshots/launch.png) | ![Icon](Screenshots/home.png) |
