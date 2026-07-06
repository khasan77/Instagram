//
//  UIViewControllerExtension.swift
//  Instagram
//
//  Created by Хасан Магомедов on 17.05.2026.
//

import UIKit

extension UIViewController {

    func embedChild(_ child: UIViewController, in container: UIView) {
        addChild(child)
        container.addSubview(child.view)
        child.view.translatesAutoresizingMaskIntoConstraints = false
        
        child.view.topAnchor.constraint(equalTo: container.topAnchor).isActive = true
        child.view.leadingAnchor.constraint(equalTo: container.leadingAnchor).isActive = true
        child.view.trailingAnchor.constraint(equalTo: container.trailingAnchor).isActive = true
        child.view.bottomAnchor.constraint(equalTo: container.bottomAnchor).isActive = true
        
        child.didMove(toParent: self)
    }
}
