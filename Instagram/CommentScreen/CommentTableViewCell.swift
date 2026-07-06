//
//  CommentTableViewCell.swift
//  Instagram
//
//  Created by Хасан Магомедов on 20.05.2026.
//

import UIKit

final class CommentTableViewCell: UITableViewCell {

    static let identifier = "CommentTableViewCell"

    // MARK: - UI Components

    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 16
        imageView.clipsToBounds = true
        return imageView
    }()

    private lazy var usernameLabel = LabelFactory.makeLabel(text: "", size: 13, weight: .bold, color: .label)
    private lazy var commentLabel = LabelFactory.makeLabel(text: "", size: 14, color: .label, numberOfLines: 0)
    private lazy var timeLabel = LabelFactory.makeLabel(text: "", size: 12, color: .systemGray)

    private lazy var textStackView = StackViewFactory.makeStackView(spacing: 4, axis: .vertical)
    private lazy var rowStackView = StackViewFactory.makeStackView(spacing: 12, axis: .horizontal, alignment: .top)

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure

    func configure(with comment: Comment) {
        usernameLabel.text = comment.user.username
        commentLabel.text = comment.text
        timeLabel.text = comment.timeAgo
        avatarImageView.image = UIImage(named: comment.user.avatarName)
            ?? UIImage(systemName: "person.crop.circle.fill")
    }
}

// MARK: - Layout

extension CommentTableViewCell {
    
    private func setupLayout() {
        setupRowStackViewLayout()
        setupTextStackView()
        setupAvatarImageView()
    }
    
    private func setupRowStackViewLayout() {
        contentView.addSubview(rowStackView)
        
        rowStackView.addArrangedSubview(avatarImageView)
        rowStackView.addArrangedSubview(textStackView)
        
        rowStackView.topAnchor.constraint(
            equalTo: contentView.topAnchor,
            constant: ComponentMetrics.halfModule * 3
        ).isActive = true
        
        rowStackView.leadingAnchor.constraint(
            equalTo: contentView.leadingAnchor,
            constant: ComponentMetrics.doubleModule
        ).isActive = true
        
        rowStackView.trailingAnchor.constraint(
            equalTo: contentView.trailingAnchor,
            constant: -ComponentMetrics.doubleModule
        ).isActive = true
        
        rowStackView.bottomAnchor.constraint(
            equalTo: contentView.bottomAnchor,
            constant: -ComponentMetrics.halfModule * 3
        ).isActive = true
    }
    
    private func setupTextStackView() {
        textStackView.addArrangedSubview(usernameLabel)
        textStackView.addArrangedSubview(commentLabel)
        textStackView.addArrangedSubview(timeLabel)
    }
    
    private func setupAvatarImageView() {
        avatarImageView.widthAnchor.constraint(equalToConstant: 32).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 32).isActive = true
    }
}
