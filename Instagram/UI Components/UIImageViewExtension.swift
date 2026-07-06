//
//  UIImageViewExtension.swift
//  Instagram
//
//  Created by Хасан Магомедов on 12.06.2026.
//

import UIKit

extension UIImage {

    // Уменьшает изображение до maxDimension если оно больше — чтобы вписаться в лимит Firestore
    func resized(maxDimension: CGFloat) -> UIImage {
        let scale = min(maxDimension / size.width, maxDimension / size.height, 1.0)
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        return UIGraphicsImageRenderer(size: newSize).image { _ in
            draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}

extension UIImageView {

    private static let cache = NSCache<NSString, UIImage>()

    // Загружает изображение по URL с кэшированием в памяти
    func loadImage(from url: URL) {
        let key = url.absoluteString as NSString

        // Если картинка уже в кэше — показываем мгновенно
        if let cached = UIImageView.cache.object(forKey: key) {
            image = cached
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data, let downloaded = UIImage(data: data) else { return }
            UIImageView.cache.setObject(downloaded, forKey: key)
            DispatchQueue.main.async {
                self?.image = downloaded
            }
        }.resume()
    }
}
