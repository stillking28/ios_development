//
//  ViewController.swift
//  DastarkhanRoulette
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet private weak var cardView: UIView!
    @IBOutlet private weak var cardImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var counterLabel: UILabel!

    private let favorites = FavoritesLibrary.all
    private var currentIndex: Int?
    private var spinCount = 0

    @IBAction private func spinButtonTapped(_ sender: UIButton) {
        guard let nextIndex = randomIndex(differentFrom: currentIndex) else { return }

        currentIndex = nextIndex
        spinCount += 1
        show(favorites[nextIndex])
    }

    /// Returns a random index of `favorites` that is never equal to the previous one.
    private func randomIndex(differentFrom previousIndex: Int?) -> Int? {
        let candidates = favorites.indices.filter { $0 != previousIndex }
        return candidates.randomElement()
    }

    private func show(_ favorite: Favorite) {
        let image = UIImage(named: favorite.imageName)
        let spinText = "Spin #\(spinCount) · \(favorites.count) favorites"

        // Image, title and description are updated together inside one transition.
        UIView.transition(with: cardView, duration: 0.4, options: .transitionFlipFromRight) {
            self.cardImageView.image = image
            self.titleLabel.text = favorite.title
            self.descriptionLabel.text = favorite.description
            self.counterLabel.text = spinText
        }
    }
}
