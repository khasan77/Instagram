//
//  MessengerTableViewCell.swift
//  Instagram
//
//  Created by Хасан Магомедов on 14.05.2026.
//

import UIKit

final class MessengerTableViewCell: UITableViewCell {

    static let identifier = "MessengerTableViewCell"

    // MARK: - UI Components
    
    private lazy var nicknameLabel = LabelFactory.makeLabel(text: "", size: 14, weight: .semibold, color: .label)
    private lazy var messageLabel = LabelFactory.makeLabel(text: "", size: 13, color: .secondaryLabel)
    private lazy var timeLabel = LabelFactory.makeLabel(text: "", size: 12, color: .tertiaryLabel)
    
    private lazy var textStackView = StackViewFactory.makeStackView(spacing: 3, axis: .vertical)
    private lazy var rowStackView = StackViewFactory.makeStackView(spacing: 12, axis: .horizontal, alignment: .center)

    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 24
        imageView.clipsToBounds = true
        return imageView
    }()

    private let unreadDot: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBlue
        view.layer.cornerRadius = 5
        view.isHidden = true
        return view
    }()

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure

    func configure(with conversation: Conversation) {
        nicknameLabel.text = conversation.user.username
        messageLabel.text = conversation.lastMessage
        timeLabel.text = conversation.timeAgo
        avatarImageView.image = UIImage(named: conversation.user.avatarName) ?? UIImage(systemName: "person.crop.circle.fill")
        unreadDot.isHidden = conversation.isRead
        nicknameLabel.font = .systemFont(ofSize: 14, weight: conversation.isRead ? .regular : .semibold)
    }
}

// MARK: - Layout

extension MessengerTableViewCell {

    private func setupLayout() {
        setupRowStackViewLayout()
        setupAvatarImageViewLayout()
        setupUnreadDotViewLayout()
    }
    
    private func setupRowStackViewLayout() {
        textStackView.addArrangedSubview(nicknameLabel)
        textStackView.addArrangedSubview(messageLabel)
        
        rowStackView.addArrangedSubview(avatarImageView)
        rowStackView.addArrangedSubview(textStackView)
        rowStackView.addArrangedSubview(UIView())
        rowStackView.addArrangedSubview(timeLabel)
        rowStackView.addArrangedSubview(unreadDot)
        
        contentView.addSubview(rowStackView)
        
        rowStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: ComponentMetrics.module).isActive = true
        rowStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: ComponentMetrics.doubleModule).isActive = true
        rowStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -ComponentMetrics.doubleModule).isActive = true
        rowStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -ComponentMetrics.module).isActive = true
    }
    
    private func setupAvatarImageViewLayout() {
        avatarImageView.widthAnchor.constraint(equalToConstant: ComponentMetrics.doubleModule * 3).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: ComponentMetrics.doubleModule * 3).isActive = true
    }
    
    private func setupUnreadDotViewLayout() {
        unreadDot.widthAnchor.constraint(equalToConstant: ComponentMetrics.module).isActive = true
        unreadDot.heightAnchor.constraint(equalToConstant: ComponentMetrics.module).isActive = true
    }
}
