//
//  FavoriteCell.swift
//  KazakhCuisine
//
//  The layout of this cell lives in the prototype cell of Main.storyboard.
//

import UIKit

class FavoriteCell: UITableViewCell {

    static let reuseIdentifier = "FavoriteCell"

    @IBOutlet private weak var dishImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var subtitleLabel: UILabel!
    /// Five star image views, ordered by their `tag` (1...5) in the storyboard.
    @IBOutlet private var starImageViews: [UIImageView]!

    /// Fully resets the reused cell from one item.
    func configure(with item: FavoriteItem) {
        dishImageView.image = UIImage(named: item.imageName)
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle

        for starImageView in starImageViews {
            let isFilled = starImageView.tag <= item.rating
            starImageView.image = UIImage(systemName: isFilled ? "star.fill" : "star")
        }
        accessibilityLabel = "\(item.title), \(item.subtitle), rating \(item.rating) of 5"
    }
}
