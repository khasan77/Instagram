//
//  SearchViewModel.swift
//

import Foundation

final class SearchViewModel {

    private(set) var users: [SearchUser] = []

    var onUsersUpdated: (() -> Void)?

    func searchUsers(query: String) {
        // Пустой запрос — локальная логика UI, сервис не нужен
        guard !query.isEmpty else {
            users = []
            onUsersUpdated?()
            return
        }

        SearchService.shared.searchUsers(query: query) { [weak self] foundUsers in
            guard let self else { return }
            self.users = foundUsers
            self.onUsersUpdated?()
        }
    }
}
