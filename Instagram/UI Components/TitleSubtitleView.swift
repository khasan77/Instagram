//
//  TitleSubtitleView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 07.05.2026.
//

import UIKit

final class TitleSubtitleView: UIView {
    
    // MARK: - UI Components
    
    private let countLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textAlignment = .center
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        return label
    }()

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .fill
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()
    
    // MARK: - Init

    init() {
        super.init(frame: .zero)
        setupStackViewLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(count: String, title: String) {
        countLabel.text = count
        titleLabel.text = title
    }
}

// MARK: - Layout

extension TitleSubtitleView {
    
    private func setupStackViewLayout() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(countLabel)
        stackView.addArrangedSubview(titleLabel)
        
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
}
