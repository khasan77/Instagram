//
//  ProfileHeaderView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 07.05.2026.
//

import UIKit

class ProfileHeaderView: UIView {

    // MARK: - UI Components
    
    let profileStatsView = ProfileStatsView()
    let profileInfoView = ProfileInfoView()
    let profileButtonsView = ProfileButtonsView()
    
    let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.backgroundColor = .systemGray5
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = ComponentMetrics.module * 5
        return imageView
    }()
    
    private let topRowStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = ComponentMetrics.halfModule * 5 
        return stackView
    }()
    
    private let mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 14
        return stackView
    }()
    
    // MARK: - Init

    init() {
        super.init(frame: .zero)
        stackViewLayout()
        avatarImageViewLayout()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(
        avatar: UIImage?,
        posts: Int,
        followers: Int,
        following: Int,
        name: String,
        bio: String,
        link: String
    ) {
        avatarImageView.image = avatar
        profileStatsView.configure(posts: posts, followers: followers, following: following)
        profileInfoView.configure(name: name, bio: bio, link: link)
    }

}

// MARK: - Layout

private extension ProfileHeaderView {
    
    func avatarImageViewLayout() {
        avatarImageView.widthAnchor.constraint(equalToConstant: ComponentMetrics.doubleModule * 5).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: ComponentMetrics.doubleModule * 5).isActive = true
    }
    
    func setupLayout() {
        profileButtonsView.heightAnchor.constraint(equalToConstant: ComponentMetrics.doubleModule * 2).isActive = true
    }
    
    func stackViewLayout() {
        addSubview(mainStackView)
        
        topRowStackView.addArrangedSubview(avatarImageView)
        topRowStackView.addArrangedSubview(profileStatsView)
        
        mainStackView.addArrangedSubview(topRowStackView)
        mainStackView.addArrangedSubview(profileInfoView)
        mainStackView.addArrangedSubview(profileButtonsView)
        
        mainStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: ComponentMetrics.doubleModule).isActive = true
        mainStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -ComponentMetrics.doubleModule).isActive = true
        mainStackView.topAnchor.constraint(equalTo: topAnchor, constant: ComponentMetrics.doubleModule).isActive = true
        mainStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -ComponentMetrics.doubleModule).isActive = true
    }
}
