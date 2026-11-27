//
//  HeroCell.swift
//  Heroes
//
//  The layout lives in the prototype cell of Main.storyboard.
//

import UIKit

class HeroCell: UITableViewCell {

    static let reuseIdentifier = "HeroCell"

    @IBOutlet private weak var cardView: UIView!
    @IBOutlet private weak var genderBadgeView: UIView!
    @IBOutlet private weak var genderImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!

    /// Every field is set on every call, so a reused cell never shows another hero's data.
    func configure(with hero: Hero) {
        let gender = hero.gender

        nameLabel.text = hero.name
        genderImageView.image = UIImage(systemName: gender.symbolName)
        genderImageView.tintColor = gender.color
        genderBadgeView.backgroundColor = gender.color.withAlphaComponent(0.15)
        accessibilityLabel = "\(hero.name), \(gender.title)"
    }

    /// Press-down effect: the card shrinks and fades a little while the finger is on it.
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)

        UIView.animate(
            withDuration: highlighted ? 0.15 : 0.45,
            delay: 0,
            usingSpringWithDamping: 0.55,
            initialSpringVelocity: 0.8,
            options: [.allowUserInteraction, .beginFromCurrentState]
        ) {
            self.cardView.transform = highlighted ? CGAffineTransform(scaleX: 0.95, y: 0.95) : .identity
            self.cardView.alpha = highlighted ? 0.8 : 1
        }
    }
}
