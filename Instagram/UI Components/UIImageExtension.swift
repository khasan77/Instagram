//
//  UIImageExtension.swift
//  Instagram
//
//  Created by Хасан Магомедов on 24.04.2026.
//

import UIKit

// MARK: - UIImage Extension

extension UIImage {
    func resized(to size: CGSize) -> UIImage {
        UIGraphicsImageRenderer(size: size).image { _ in
            draw(in: CGRect(origin: .zero, size: size))
        }
    }
}
