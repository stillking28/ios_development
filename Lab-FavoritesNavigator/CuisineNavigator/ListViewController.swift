//
//  ListViewController.swift
//  CuisineNavigator
//
//  Navigation (Show segue "showDetail" from the prototype cell) is set up in Main.storyboard.
//

import UIKit

class ListViewController: UIViewController {

    static let showDetailSegue = "showDetail"

    @IBOutlet private weak var tableView: UITableView!

    private let items = FavoritesLibrary.items

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        deselectSelectedRow(animated: animated)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == Self.showDetailSegue,
              let detailViewController = segue.destination as? DetailViewController,
              let indexPath = tableView.indexPathForSelectedRow
        else {
            return
        }

        // Only data goes forward. The Detail screen fills its own outlets.
        detailViewController.item = items[indexPath.row]
    }

    /// Deselects the tapped row when we come back, following the interactive swipe-back gesture.
    private func deselectSelectedRow(animated: Bool) {
        guard let indexPath = tableView.indexPathForSelectedRow else { return }

        guard let coordinator = transitionCoordinator else {
            tableView.deselectRow(at: indexPath, animated: animated)
            return
        }

        coordinator.animate { _ in
            self.tableView.deselectRow(at: indexPath, animated: true)
        } completion: { context in
            if context.isCancelled {
                self.tableView.selectRow(at: indexPath, animated: false, scrollPosition: .none)
            }
        }
    }
}

// MARK: - UITableViewDataSource

extension ListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: DishCell.reuseIdentifier, for: indexPath)
        guard let dishCell = cell as? DishCell else {
            return cell
        }

        dishCell.configure(with: items[indexPath.row])
        return dishCell
    }
}
