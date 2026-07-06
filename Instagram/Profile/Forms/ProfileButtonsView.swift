//
//  ProfileButtonsView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 07.05.2026.
//

import UIKit

final class ProfileButtonsView: UIView {
    
    var onFollowTapped: (() -> Void)?
    
    let followButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitle("Follow", for: .normal)
        button.layer.cornerRadius = ComponentMetrics.module
        return button
    }()
    
    private let messageButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .systemGray5
        button.setTitle("Message", for: .normal)
        button.layer.cornerRadius = ComponentMetrics.module
        return button
    }()

    private let moreButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .black
        button.setImage(UIImage(systemName: "person.badge.plus"), for: .normal)
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = ComponentMetrics.module
        return button
    }()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 4
        return stackView
    }()
    
    // MARK: - Init
    
    init() {
        super.init(frame: .zero)
        setupStackViewLayout()
        
        followButton.addTarget(self, action: #selector(handleFollowTapped), for: .touchUpInside)
    }
    
    @objc private func handleFollowTapped() {
        onFollowTapped?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(isFollowing: Bool) {
        if isFollowing {
            followButton.setTitle("Вы подписаны", for: .normal)
            followButton.backgroundColor = .systemGray5
            followButton.setTitleColor(.label, for: .normal)
        } else {
            followButton.setTitle("Follow", for: .normal)
            followButton.backgroundColor = .systemBlue
            followButton.setTitleColor(.white, for: .normal)
        }
    }
    
    // MARK: - Layout
    
    private func setupStackViewLayout() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(followButton)
        stackView.addArrangedSubview(messageButton)
        stackView.addArrangedSubview(moreButton)
        
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
}
