//
//  DishCell.swift
//  CuisineNavigator
//
//  The layout of this cell lives in the prototype cell of Main.storyboard.
//

import UIKit

class DishCell: UITableViewCell {

    static let reuseIdentifier = "DishCell"

    @IBOutlet private weak var dishImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!

    /// The list cell shows only the image and the title.
    func configure(with item: FavoriteItem) {
        dishImageView.image = UIImage(named: item.imageName)
        titleLabel.text = item.title
    }
}
