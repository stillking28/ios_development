//
//  DetailViewController.swift
//  CuisineNavigator
//

import UIKit

class DetailViewController: UIViewController {

    /// Set by the list in `prepare(for:sender:)` before the screen is shown.
    var item: FavoriteItem?

    @IBOutlet private weak var dishImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var subtitleLabel: UILabel!
    @IBOutlet private weak var ratingLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    /// Five star image views, ordered by their `tag` (1...5) in the storyboard.
    @IBOutlet private var starImageViews: [UIImageView]!

    override func viewDidLoad() {
        super.viewDidLoad()
        fillOutlets()
    }

    private func fillOutlets() {
        guard let item else { return }

        title = item.title
        dishImageView.image = UIImage(named: item.imageName)
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
        descriptionLabel.text = item.description
        ratingLabel.text = "\(item.rating).0 / 5"

        for starImageView in starImageViews {
            let isFilled = starImageView.tag <= item.rating
            starImageView.image = UIImage(systemName: isFilled ? "star.fill" : "star")
        }
    }
}
