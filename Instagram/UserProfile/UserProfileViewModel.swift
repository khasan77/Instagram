//
//  UserProfileViewModel.swift
//  Instagram
//
//  Created by Хасан Магомедов on 17.06.2026.
//

import Foundation

final class UserProfileViewModel {

    let user: SearchUser
    
    private(set) var isFollowing: Bool = false
    private(set) var postsCount: Int = 0
    private(set) var followersCount: Int = 0
    private(set) var followingCount: Int = 0

    var onFollowingStatusLoaded: ((Bool) -> Void)?
    var onFollowingStatusChanged: ((Bool) -> Void)?
    var onStatsLoaded: (() -> Void)?
    // Блокирует кнопку пока идёт запрос — защита от двойного нажатия
    var onLoadingChanged: ((Bool) -> Void)?

    // uid текущего пользователя
    private var myUid: String { UserSession.shared.currentUid ?? "" }

    init(user: SearchUser) {
        self.user = user
    }

    // Загружаем статистику профиля (посты, подписчики, подписки)
    func fetchStats() {
        UserService.shared.fetchStats(uid: user.uid) { [weak self] posts, followers, following in
            guard let self else { return }
            self.postsCount     = posts
            self.followersCount = followers
            self.followingCount = following
            self.onStatsLoaded?()
        }
    }

    // Проверяем, подписан ли текущий пользователь на этого
    func fetchIsFollowing() {
        FollowService.shared.isFollowing(myUid: myUid, targetUid: user.uid) { [weak self] following in
            guard let self else { return }
            self.isFollowing = following
            self.onFollowingStatusLoaded?(following)
        }
    }

    // Подписываемся: создаём документы в following/followers и обновляем счётчики
    func follow() {
        onLoadingChanged?(true)

        FollowService.shared.follow(myUid: myUid, targetUid: user.uid) { [weak self] result in
            guard let self else { return }
            self.onLoadingChanged?(false)

            guard case .success = result else { return }

            self.isFollowing = true
            self.followersCount += 1
            self.onFollowingStatusChanged?(true)
            self.onStatsLoaded?()
        }
    }

    // Отписываемся: удаляем документы и уменьшаем счётчики
    func unfollow() {
        onLoadingChanged?(true)

        FollowService.shared.unfollow(myUid: myUid, targetUid: user.uid) { [weak self] result in
            guard let self else { return }
            self.onLoadingChanged?(false)

            guard case .success = result else { return }

            self.isFollowing = false
            self.followersCount = max(0, self.followersCount - 1)
            self.onFollowingStatusChanged?(false)
            self.onStatsLoaded?()
        }
    }
}
