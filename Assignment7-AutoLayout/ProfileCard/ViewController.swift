//
//  ViewController.swift
//  ProfileCard
//
//  The whole layout lives in Main.storyboard. This file only fills the views with data.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet private weak var avatarImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var handleLabel: UILabel!
    @IBOutlet private weak var postsValueLabel: UILabel!
    @IBOutlet private weak var followersValueLabel: UILabel!
    @IBOutlet private weak var followingValueLabel: UILabel!
    @IBOutlet private weak var followButton: UIButton!
    @IBOutlet private weak var aboutLabel: UILabel!

    private let profile = Profile.sample
    private var isFollowing = false

    override func viewDidLoad() {
        super.viewDidLoad()
        fillData()
    }

    @IBAction private func followButtonTapped(_ sender: UIButton) {
        isFollowing.toggle()
        fillData()
    }

    @IBAction private func messageButtonTapped(_ sender: UIButton) {
        let alert = UIAlertController(
            title: "New message",
            message: "Chat with @\(profile.handle) is coming soon.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func fillData() {
        let followers = profile.followers + (isFollowing ? 1 : 0)

        avatarImageView.image = UIImage(named: profile.avatarImageName)
        nameLabel.text = profile.name
        handleLabel.text = "@\(profile.handle) · \(profile.city)"
        postsValueLabel.text = profile.posts.formatted(.number.notation(.compactName))
        followersValueLabel.text = followers.formatted(.number.notation(.compactName))
        followingValueLabel.text = profile.following.formatted(.number.notation(.compactName))
        aboutLabel.text = profile.about

        followButton.configuration?.title = isFollowing ? "Following" : "Follow"
        followButton.configuration?.image = UIImage(systemName: isFollowing ? "checkmark" : "person.badge.plus")
    }
}
