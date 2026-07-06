//
//  MainTabBarController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 04.05.2026.
//

import UIKit

final class MainTabBarController: UITabBarController {

    // Координатор подписывается и показывает экран логина при выходе
    var onSignedOut: (() -> Void)?

    private var profileViewController: UINavigationController {
        let viewController = ProfileViewController()
        // Пробрасываем сигнал выхода координатору
        viewController.onSignedOut = { [weak self] in
            self?.onSignedOut?()
        }
        let navigationController = UINavigationController(rootViewController: viewController)
        navigationController.tabBarItem = UITabBarItem(
            title: nil,
            image: UIImage(systemName: "person.crop.circle"),
            selectedImage: UIImage(systemName: "person.crop.circle.fill")
        )
        navigationController.navigationBar.tintColor = .black
        return navigationController
    }
    
    private var searchViewController = NavigationTabFactory.makeNavigationTab(
        viewController: SearchViewController(),
        image: UIImage(systemName: "magnifyingglass"),
        selectedImage: UIImage(systemName: "magnifyingglass.fill")
    )
    
    private var messengerViewController = NavigationTabFactory.makeNavigationTab(
        viewController: MessengerViewController(),
        image: UIImage(systemName: "paperplane"),
        selectedImage: UIImage(systemName: "paperplane.fill")
    )
    
    private var homeScreenViewController = NavigationTabFactory.makeNavigationTab(
        viewController: HomeScreenViewController(),
        image: UIImage(systemName: "house"),
        selectedImage: UIImage(systemName: "house.fill")
    )

    override func viewDidLoad() {
        super.viewDidLoad()

        viewControllers = [homeScreenViewController, searchViewController, messengerViewController, profileViewController]
    }
}
