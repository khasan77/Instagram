//
//  NavigationTabFactory.swift
//  Instagram
//
//  Created by Хасан Магомедов on 22.06.2026.
//

import UIKit

struct NavigationTabFactory {
    
    static func makeNavigationTab(
        viewController: UIViewController,
        image: UIImage?,
        selectedImage: UIImage?
    ) -> UINavigationController {
        let navigationController = UINavigationController(rootViewController: viewController)
        navigationController.tabBarItem = UITabBarItem(
            title: nil,
            image: image,
            selectedImage: selectedImage
        )
        navigationController.navigationBar.tintColor = .black
        return navigationController
    }
}
