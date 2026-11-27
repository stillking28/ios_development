//
//  HeroDetailViewController.swift
//  Heroes
//
//  Every view and constraint of this screen lives in Main.storyboard.
//  The controller only fills the outlets and runs the small animations.
//

import UIKit

class HeroDetailViewController: UIViewController {

    /// Passed forward by the list in `prepare(for:sender:)`.
    var hero: Hero?

    // Header
    @IBOutlet private weak var heroImageView: UIImageView!
    @IBOutlet private weak var imageActivityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var fullNameLabel: UILabel!
    @IBOutlet private weak var publisherButton: UIButton!
    @IBOutlet private weak var alignmentButton: UIButton!

    // Power stats card: six rows, each view is tagged 0...5 in the storyboard.
    @IBOutlet private weak var totalPowerLabel: UILabel!
    @IBOutlet private var statProgressViews: [UIProgressView]!
    @IBOutlet private var statValueLabels: [UILabel]!

    // Info card: segmented control + six rows tagged 0...5.
    @IBOutlet private weak var sectionControl: UISegmentedControl!
    @IBOutlet private weak var infoRowsStackView: UIStackView!
    @IBOutlet private var infoRowViews: [UIStackView]!
    @IBOutlet private var infoTitleLabels: [UILabel]!
    @IBOutlet private var infoValueLabels: [UILabel]!

    private let service = HeroService()
    private var imageTask: URLSessionDataTask?
    private var didAnimateStats = false

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let hero else { return }

        title = hero.name
        fillHeader(with: hero)
        fillStats(with: hero)
        showInfoSection(at: sectionControl.selectedSegmentIndex)
        loadImage(for: hero)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if !didAnimateStats {
            didAnimateStats = true
            animateStats()
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isMovingFromParent {
            imageTask?.cancel()
        }
    }

    // MARK: - Actions

    @IBAction private func sectionChanged(_ sender: UISegmentedControl) {
        UIView.transition(with: infoRowsStackView, duration: 0.25, options: .transitionCrossDissolve) {
            self.showInfoSection(at: sender.selectedSegmentIndex)
        }
    }

    @IBAction private func statsCardTapped(_ sender: UITapGestureRecognizer) {
        animateStats()
    }

    // MARK: - Filling

    private func fillHeader(with hero: Hero) {
        nameLabel.text = hero.name
        fullNameLabel.text = HeroText.clean(hero.biography.fullName) ?? "Real name unknown"

        publisherButton.configuration?.title = HeroText.display(hero.biography.publisher)

        let alignment = hero.alignment
        alignmentButton.configuration?.title = alignment.title
        alignmentButton.configuration?.image = UIImage(systemName: alignment.symbolName)
        alignmentButton.tintColor = alignment.color
    }

    private func fillStats(with hero: Hero) {
        let stats = hero.powerStats
        totalPowerLabel.text = "Total \(hero.totalPower)"

        for (index, label) in sortedByTag(statValueLabels).enumerated() where index < stats.count {
            label.text = stats[index].value.map(String.init) ?? "?"
        }
        for (index, progressView) in sortedByTag(statProgressViews).enumerated() where index < stats.count {
            progressView.progressTintColor = PowerColor.color(for: stats[index].value)
            progressView.setProgress(0, animated: false)
        }
    }

    /// Fills the bars from zero, one after another.
    private func animateStats() {
        guard let hero else { return }
        let stats = hero.powerStats

        for (index, progressView) in sortedByTag(statProgressViews).enumerated() where index < stats.count {
            let target = Float(stats[index].value ?? 0) / 100
            progressView.setProgress(0, animated: false)
            progressView.layoutIfNeeded()

            UIView.animate(withDuration: 0.8, delay: 0.08 * Double(index), options: .curveEaseOut) {
                progressView.setProgress(target, animated: true)
            }
        }
    }

    private func showInfoSection(at index: Int) {
        guard let hero else { return }

        let sections = [hero.appearanceRows, hero.biographyRows, hero.workRows]
        let rows = sections.indices.contains(index) ? sections[index] : []

        let rowViews = sortedByTag(infoRowViews)
        let titleLabels = sortedByTag(infoTitleLabels)
        let valueLabels = sortedByTag(infoValueLabels)

        for position in rowViews.indices {
            let hasRow = position < rows.count
            rowViews[position].isHidden = !hasRow
            if hasRow, position < titleLabels.count, position < valueLabels.count {
                titleLabels[position].text = rows[position].title
                valueLabels[position].text = rows[position].value
            }
        }
    }

    // MARK: - Image

    private func loadImage(for hero: Hero) {
        guard let url = hero.imageURL else { return }

        imageActivityIndicator.startAnimating()
        imageTask = service.fetchImageData(from: url) { [weak self] data in
            guard let self else { return }

            self.imageActivityIndicator.stopAnimating()
            guard let data, let image = UIImage(data: data) else {
                print("⚠️ Could not load image for \(hero.name)")
                return
            }

            UIView.transition(with: self.heroImageView, duration: 0.3, options: .transitionCrossDissolve) {
                self.heroImageView.contentMode = .scaleAspectFill
                self.heroImageView.image = image
            }
        }
    }

    // MARK: - Helpers

    /// Outlet collections have no guaranteed order, so rows are matched by their storyboard tag.
    private func sortedByTag<View: UIView>(_ views: [View]) -> [View] {
        return views.sorted { $0.tag < $1.tag }
    }
}
