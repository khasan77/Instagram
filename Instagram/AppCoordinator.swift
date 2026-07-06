//
//  AppCoordinator.swift
//  Instagram
//
// Единственный объект, который знает о навигации между потоками Auth и Main.
// SceneDelegate создаёт его и вызывает start() — больше ничего не решает.
//

import UIKit

final class AppCoordinator {

    private let window: UIWindow

    init(window: UIWindow) {
        self.window = window
    }

    // Точка входа: определяем с какого экрана начать
    func start() {
        if AuthService.shared.isLoggedIn {
            showMainFlow()
        } else {
            showAuthFlow()
        }
    }

    // Загружаем данные юзера и показываем главный таб бар
    func showMainFlow() {
        guard let uid = AuthService.shared.currentUid else {
            showAuthFlow()
            return
        }
        
        UserService.shared.fetchProfile(uid: uid) { [weak self] user in
            guard let self else { return }
            
            guard let user else {
                self.showAuthFlow()
                return
            }
            
            UserSession.shared.setSession(uid: uid, user: user)
            
            let tabBar = MainTabBarController()
            tabBar.onSignedOut = { [weak self] in
                self?.showAuthFlow()
            }
            self.window.rootViewController = tabBar
        }
    }

    // Показываем экран логина
    func showAuthFlow() {
        UserSession.shared.clear()
        let loginVC = LoginViewController()
        loginVC.onLoginSuccess = { [weak self] in
            self?.showMainFlow()
        }
        let nav = UINavigationController(rootViewController: loginVC)
        nav.navigationBar.isHidden = true
        window.rootViewController = nav
    }
}
