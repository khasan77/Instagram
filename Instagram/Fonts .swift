//
//  Fonts .swift
//  Instagram
//
//  Created by Хасан Магомедов on 15.05.2026.
//

import UIKit

struct Fonts {

    static func billabong(size: CGFloat) -> UIFont {
        UIFont(name: "Billabong", size: size) ?? UIFont.systemFont(ofSize: size, weight: .medium)
    }
}
