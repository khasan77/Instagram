//
//  UIStackView+Extensions.swift
//  Instagram
//
//  Created by Хасан Магомедов on 15.05.2026.
//

import UIKit

extension UIStackView {
    func setHorizontalPadding(_ padding: CGFloat) {
        isLayoutMarginsRelativeArrangement = true
        layoutMargins = UIEdgeInsets(top: 0, left: padding, bottom: 0, right: padding)
    }
}
