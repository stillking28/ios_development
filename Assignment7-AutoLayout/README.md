# Profile · Assignment 7 (Auto Layout), Variant A

**Student:** Alikhan Myngbay

A profile screen built in UIKit with a **Storyboard only**. Every view and constraint is set in Interface Builder,
**no `UIStackView`** is used, and Swift only fills in the data (`ViewController.fillData()`).

| Requirement | How it is done |
|---|---|
| Avatar 96 × 96 circle, centered | Width = 96, Height = 96, Center X; `layer.cornerRadius = 48` as a User Defined Runtime Attribute, Clip to Bounds |
| Name up to 2 lines, centered | `Lines = 2`, alignment center, leading/trailing 16 |
| Stats: 3 equal columns with dividers | Three column views chained leading→trailing with two 1 pt dividers; columns 2 and 3 have **Equal Widths** to column 1 |
| Follow and Message | Follow.leading = 16, Message.leading = Follow.trailing + **12**, Message.trailing = 16, **Equal Widths**, Height = **48** |
| About wraps with no line limit | `Lines = 0`, pinned to the bottom of the content view |
| Side margins 16 pt, inside safe area | Scroll view is pinned to the Safe Area; every row has leading/trailing 16 |
| Long text test | The sample profile uses the name **"Maximilian Alexander von Habsburg"** (wraps to 2 lines) |

The content sits in a `UIScrollView` (content view pinned to the Content Layout Guide, width equal to the Frame Layout Guide),
so a long About text never gets clipped on iPhone SE (3rd gen).

## Screenshots

| iPhone SE (3rd gen) | iPhone 16 Pro Max |
|---|---|
| ![SE](Screenshots/se.png) | ![Pro Max](Screenshots/promax.png) |
