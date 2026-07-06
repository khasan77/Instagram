//
//  SearchViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 14.06.2026.
//

import UIKit

final class SearchViewController: UIViewController {

    private let mainView = SearchView()
    private let viewModel = SearchViewModel()

    private let searchController: UISearchController = {
        let searchController = UISearchController()
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Поиск"
        return searchController
    }()

    // MARK: - Lifecycle

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false

        searchController.searchResultsUpdater = self

        mainView.tableView.dataSource = self
        mainView.tableView.delegate = self

        // Когда Firestore вернул результаты — перезагружаем таблицу
        viewModel.onUsersUpdated = { [weak self] in
            self?.mainView.tableView.reloadData()
        }
    }
}

// MARK: - UISearchResultsUpdating

extension SearchViewController: UISearchResultsUpdating {

    func updateSearchResults(for searchController: UISearchController) {
        let query = searchController.searchBar.text?.trimmingCharacters(in: .whitespaces) ?? ""
        viewModel.searchUsers(query: query)
    }
}

// MARK: - UITableViewDataSource

extension SearchViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: SearchTableViewCell.identifier,
            for: indexPath
        ) as? SearchTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.users[indexPath.row])
        cell.selectionStyle = .none
        return cell
    }
}

// MARK: - UITableViewDelegate

extension SearchViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let user = viewModel.users[indexPath.row]
        let profileVC = UserProfileViewController(user: user)
        navigationController?.pushViewController(profileVC, animated: true)
    }
}
