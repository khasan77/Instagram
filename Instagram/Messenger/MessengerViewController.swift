//
//  MessengerViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 13.05.2026.
//

import UIKit

final class MessengerViewController: UIViewController {

    private let mainView = MessengerView()
    private let viewModel = MessengerViewModel()

    private let searchController: UISearchController = {
        let controller = UISearchController(searchResultsController: nil)
        controller.searchBar.placeholder = "Search"
        controller.obscuresBackgroundDuringPresentation = false
        controller.searchBar.searchBarStyle = .minimal
        return controller
    }()

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        definesPresentationContext = true
        searchController.searchResultsUpdater = self
        
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false

        mainView.tableView.dataSource = self
        mainView.tableView.delegate = self
    }
}

// MARK: - UITableViewDataSource

extension MessengerViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.conversations.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: MessengerTableViewCell.identifier,
            for: indexPath
        ) as? MessengerTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.conversations[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate

extension MessengerViewController: UITableViewDelegate {}

// MARK: - UISearchResultsUpdating

extension MessengerViewController: UISearchResultsUpdating {

    func updateSearchResults(for searchController: UISearchController) {}
}
