//
//  StackViewFactory.swift
//  Instagram
//
//  Created by Хасан Магомедов on 22.06.2026.
//

import UIKit

struct StackViewFactory {
    
    static func makeStackView(
        spacing: CGFloat,
        axis: NSLayoutConstraint.Axis,
        alignment: UIStackView.Alignment = .fill
    ) -> UIStackView {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = axis
        stackView.alignment = alignment
        stackView.distribution = .fill
        stackView.spacing = spacing
        return stackView
    }
}
