//
//  FavoriteItem.swift
//  CuisineNavigator
//

/// One dish of the list. The list shows only `imageName` and `title`, the Detail screen shows everything.
struct FavoriteItem {
    let title: String
    let subtitle: String
    let imageName: String
    /// From 0 to 5.
    let rating: Int
    let description: String
}
