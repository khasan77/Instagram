//
//  ProfileViewController.swift
//  Instagram
//
// Отвечает только за UI профиля и навигацию.
// Бизнес-логика (выход, загрузка данных) — в ProfileViewModel.
//

import UIKit

final class ProfileViewController: UIViewController {

    // MainTabBarController подписывается и пробрасывает координатору
    var onSignedOut: (() -> Void)?

    private let mainView = ProfileView()
    private let tabContainerViewController = ProfileContainerViewController()
    
    private let viewModel = ProfileViewModel()

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Выйти",
            style: .plain,
            target: self,
            action: #selector(signOutTapped)
        )

        mainView.profileHeaderView.configure(
            avatar: nil,
            posts: 0,
            followers: 0,
            following: 0,
            name: viewModel.username,
            bio: "",
            link: ""
        )

        // Когда статистика загружена — обновляем счётчики в шапке профиля
        viewModel.onStatsLoaded = { [weak self] in
            guard let self else { return }
            mainView.profileHeaderView.profileStatsView.configure(
                posts: viewModel.postsCount,
                followers: viewModel.followersCount,
                following: viewModel.followingCount
            )
        }

        // ViewModel сигнализирует о выходе — пробрасываем координатору
        viewModel.onSignedOut = { [weak self] in
            self?.onSignedOut?()
        }
        
        viewModel.onProfileNameLoaded = { [weak self] in
            self?.title = self?.viewModel.username
        }

        embedChild(tabContainerViewController, in: mainView.tabHostView)
        
        viewModel.loadProfileName()
    }

    // Перезагружаем статистику при каждом возврате на вкладку
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.loadProfileName()
        viewModel.fetchStats()
    }

    // MARK: - Private

    @objc private func signOutTapped() {
        viewModel.signOut()
    }
}
