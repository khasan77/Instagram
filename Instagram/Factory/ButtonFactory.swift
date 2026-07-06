//
//  ButtonFactory.swift
//  Instagram
//
//  Created by Хасан Магомедов on 22.06.2026.
//

import UIKit

struct ButtonFactory {
    
    static func makeButton(title: String, fontSize: CGFloat, image: UIImage?, iconSize: CGFloat = 21) -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.systemBlue, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: fontSize)
        button.setTitle(title, for: .normal)
        
        if let image = image {
            let resized = image.resized(to: CGSize(width: iconSize, height: iconSize))
            button.setImage(resized, for: .normal)
            button.imageEdgeInsets = UIEdgeInsets(top: 0, left: -8, bottom: 0, right: 8)
        }
        
        return button
    }
    
    static func makeIconButton(
        systemName: String,
        size: CGFloat = 22,
        tintColor: UIColor = .black,
        weight: UIImage.SymbolWeight = .semibold
    ) -> UIButton {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(pointSize: size, weight: weight)
        button.setImage(UIImage(systemName: systemName, withConfiguration: config), for: .normal)
        button.tintColor = tintColor
        return button
    }
}
