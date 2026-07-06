//
//  SceneDelegate.swift
//  Instagram
//
// Отвечает только за создание окна.
// Все решения о навигации — в AppCoordinator.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    private var coordinator: AppCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        self.window = window
        
        // Заглушка, чтобы окно не было пустым (чёрным) во время загрузки профиля
        let placeholder = UIViewController()
        placeholder.view.backgroundColor = .systemBackground
        window.rootViewController = placeholder
        
        window.makeKeyAndVisible()

        coordinator = AppCoordinator(window: window)
        coordinator?.start()
    }
}
