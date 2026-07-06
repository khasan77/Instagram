//
//  LabelFactory.swift
//  Instagram
//
//  Created by Хасан Магомедов on 22.06.2026.
//

import UIKit

struct LabelFactory {
    
    static func makeLabel(
        text: String,
        size: CGFloat = 14,
        weight: UIFont.Weight = .regular,
        color: UIColor = .black,
        numberOfLines: Int = 1
    ) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = text
        label.font = .systemFont(ofSize: size, weight: weight)
        label.textColor = color
        label.numberOfLines = numberOfLines
        return label
    }
    
    static func makeInstagramLogoLabel(size: CGFloat = 70) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Instagram"
        label.font = Fonts.billabong(size: size)
        label.textAlignment = .center
        return label
    }
}
