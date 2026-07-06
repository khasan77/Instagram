//
//  UserProfileViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 17.06.2026.
//

import UIKit

final class UserProfileViewController: UIViewController {

    private let mainView = ProfileView()
    private let viewModel: UserProfileViewModel

    // MARK: - Init

    init(user: SearchUser) {
        self.viewModel = UserProfileViewModel(user: user)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = viewModel.user.username

        mainView.profileHeaderView.configure(
            avatar: nil,
            posts: 0,
            followers: 0,
            following: 0,
            name: viewModel.user.fullName,
            bio: "",
            link: ""
        )

        if let url = URL(string: viewModel.user.avatarUrl), !viewModel.user.avatarUrl.isEmpty {
            mainView.profileHeaderView.avatarImageView.loadImage(from: url)
        }

        mainView.profileHeaderView.profileButtonsView.onFollowTapped = { [weak self] in
            guard let self else { return }
            if viewModel.isFollowing {
                viewModel.unfollow()
            } else {
                viewModel.follow()
            }
        }

        // Блокируем кнопку пока идёт запрос — защита от двойного нажатия
        viewModel.onLoadingChanged = { [weak self] isLoading in
            self?.mainView.profileHeaderView.profileButtonsView.followButton.isEnabled = !isLoading
        }

        // Статус загружен — обновляем кнопку
        viewModel.onFollowingStatusLoaded = { [weak self] isFollowing in
            self?.mainView.profileHeaderView.profileButtonsView.configure(isFollowing: isFollowing)
        }

        // После follow/unfollow — обновляем кнопку и счётчики
        viewModel.onFollowingStatusChanged = { [weak self] isFollowing in
            self?.mainView.profileHeaderView.profileButtonsView.configure(isFollowing: isFollowing)
        }

        // Статистика загружена или изменилась — обновляем счётчики
        viewModel.onStatsLoaded = { [weak self] in
            guard let self else { return }
            mainView.profileHeaderView.profileStatsView.configure(
                posts: viewModel.postsCount,
                followers: viewModel.followersCount,
                following: viewModel.followingCount
            )
        }

        viewModel.fetchStats()
        viewModel.fetchIsFollowing()
    }
}
