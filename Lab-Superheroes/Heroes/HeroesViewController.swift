//
//  HeroesViewController.swift
//  Heroes
//
//  The list screen. Navigation (Show segue "showHeroDetail" from the prototype cell) is set up in Main.storyboard.
//

import UIKit

class HeroesViewController: UIViewController {

    static let showDetailSegue = "showHeroDetail"

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    private let service = HeroService()
    private var heroes: [Hero] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        loadHeroes()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let indexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: indexPath, animated: animated)
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == Self.showDetailSegue,
              let detailViewController = segue.destination as? HeroDetailViewController,
              let indexPath = tableView.indexPathForSelectedRow
        else {
            return
        }

        // The hero is passed forward; the detail page never downloads it again.
        detailViewController.hero = heroes[indexPath.row]
    }

    // MARK: - Loading

    /// Loads all.json once. The completion runs on the main thread (see `HeroService`).
    private func loadHeroes() {
        activityIndicator.startAnimating()
        tableView.isHidden = true

        service.fetchAllHeroes { [weak self] result in
            guard let self else { return }

            self.activityIndicator.stopAnimating()
            switch result {
            case .success(let heroes):
                self.heroes = heroes
                self.tableView.isHidden = false
                self.tableView.reloadData()
            case .failure(let error):
                print("⚠️ Could not load heroes: \(error)")
                self.showLoadingError(error)
            }
        }
    }

    private func showLoadingError(_ error: Error) {
        let alert = UIAlertController(
            title: "Could not load heroes",
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Try again", style: .default) { [weak self] _ in
            self?.loadHeroes()
        })
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource

extension HeroesViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return heroes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HeroCell.reuseIdentifier, for: indexPath)
        guard let heroCell = cell as? HeroCell else {
            return cell
        }

        heroCell.configure(with: heroes[indexPath.row])
        return heroCell
    }
}
