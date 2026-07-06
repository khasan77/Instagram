//
//  ProfileViewModel.swift
//  Instagram
//
// Управляет состоянием экрана своего профиля.
// Для данных — UserService, для выхода — AuthService.
//

import Foundation

final class ProfileViewModel {

    // MARK: - State

    private(set) var postsCount: Int = 0
    private(set) var followersCount: Int = 0
    private(set) var followingCount: Int = 0
    
    private(set) var username = ""

    // MARK: - Callbacks

    var onStatsLoaded: (() -> Void)?
    var onSignedOut: (() -> Void)?
    var onProfileNameLoaded: (() -> Void)? // имя профиля

    // MARK: - Actions

    // Загружает актуальную статистику профиля из Firestore
    func fetchStats() {
        guard let uid = UserSession.shared.currentUid else { return }

        UserService.shared.fetchStats(uid: uid) { [weak self] posts, followers, following in
            guard let self else { return }
            self.postsCount = posts
            self.followersCount = followers
            self.followingCount = following
            self.onStatsLoaded?()
        }
    }

    // Выходит из аккаунта и очищает локальную сессию
    func signOut() {
        AuthService.shared.signOut()
        UserSession.shared.clear()
        onSignedOut?()
    }
    
    func loadProfileName() {
        username = UserSession.shared.currentUser?.username ?? ""
        onProfileNameLoaded?()
    }
}
