//
//  OrSeparatorRowView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 27.04.2026.
//

import UIKit

final class OrSeparatorRowView: UIStackView {

    private let leftLine = SeparatorView()
    private let rightLine = SeparatorView()
    private let orLabel: UILabel

    init(text: String = "ИЛИ", interItemSpacing: CGFloat? = nil) {
        orLabel = LabelFactory.makeLabel(text: text)
        let spacing = interItemSpacing ?? ComponentMetrics.doubleModule
        super.init(frame: .zero)
        
        translatesAutoresizingMaskIntoConstraints = false
        axis = .horizontal
        alignment = .center
        distribution = .fill
        self.spacing = spacing
        
        setupLayout()
    }

    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLayout() {
        addArrangedSubview(leftLine)
        addArrangedSubview(orLabel)
        addArrangedSubview(rightLine)

        leftLine.setContentHuggingPriority(.defaultLow, for: .horizontal)
        rightLine.setContentHuggingPriority(.defaultLow, for: .horizontal)
        orLabel.setContentHuggingPriority(.required, for: .horizontal)
        leftLine.widthAnchor.constraint(equalTo: rightLine.widthAnchor).isActive = true
    }
}
