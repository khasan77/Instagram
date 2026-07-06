//
//  ProfileStatsView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 07.05.2026.
//

import UIKit

final class ProfileStatsView: UIView {
    
    private let postsView = TitleSubtitleView()
    private let followersView = TitleSubtitleView()
    private let followingView = TitleSubtitleView()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.axis = .horizontal
        stackView.spacing = 12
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
    
    func configure(posts: Int, followers: Int, following: Int) {
        postsView.configure(count: "\(posts)", title: "Posts")
        followersView.configure(count: "\(followers)", title: "Followers")
        followingView.configure(count: "\(following)", title: "Following")
    }
}

// MARK: - Layout

extension ProfileStatsView {
    
    private func setupStackViewLayout() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(postsView)
        stackView.addArrangedSubview(followersView)
        stackView.addArrangedSubview(followingView)
        
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
}
