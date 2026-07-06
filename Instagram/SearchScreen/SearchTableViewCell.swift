//
//  SearchTableViewCell.swift
//  Instagram
//
//  Created by Хасан Магомедов on 14.06.2026.
//

import UIKit

final class SearchTableViewCell: UITableViewCell {
    
    static let identifier = "SearchTableViewCell"
    
    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 22
        return imageView
    }()
    
    private let usernameLabel: UILabel = {
        let username = UILabel()
        username.translatesAutoresizingMaskIntoConstraints = false
        username.font = .systemFont(ofSize: 13, weight: .semibold)
        return username
    }()
    
    private let fullnameLabel: UILabel = {
        let fullname = UILabel()
        fullname.translatesAutoresizingMaskIntoConstraints = false
        fullname.font = .systemFont(ofSize: 12, weight: .regular)
        fullname.textColor = .systemGray
        return fullname
    }()
    
    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with user: SearchUser) {
        usernameLabel.text = user.username
        fullnameLabel.text = user.fullName

        if let url = URL(string: user.avatarUrl), !user.avatarUrl.isEmpty {
            avatarImageView.loadImage(from: url)
        } else {
            avatarImageView.image = UIImage(systemName: "person.crop.circle.fill")
            avatarImageView.tintColor = .systemGray3
        }
    }
}

// MARK: - Layout

extension SearchTableViewCell {
    
    private func setupLayout() {
        setupAvatarImageViewLayout()
        setupUsernameLabelLayout()
        setupFullNameLabelLayout()
    }
    
    private func setupAvatarImageViewLayout() {
        contentView.addSubview(avatarImageView)

        avatarImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16).isActive = true
        avatarImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
        avatarImageView.widthAnchor.constraint(equalToConstant: 44).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 44).isActive = true
    }

    private func setupUsernameLabelLayout() {
        contentView.addSubview(usernameLabel)

        usernameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 12).isActive = true
        usernameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16).isActive = true
        usernameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12).isActive = true
    }

    private func setupFullNameLabelLayout() {
        contentView.addSubview(fullnameLabel)

        fullnameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 12).isActive = true
        fullnameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16).isActive = true
        fullnameLabel.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: 4).isActive = true
        fullnameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12).isActive = true
    }
}
