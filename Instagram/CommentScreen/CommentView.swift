//
//  CommentView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 20.05.2026.
//

import UIKit

final class CommentView: UIView {

    // MARK: - UI Components

    let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(CommentTableViewCell.self, forCellReuseIdentifier: CommentTableViewCell.identifier)
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.keyboardDismissMode = .interactive
        return tableView
    }()

    // Панель ввода комментария внизу
    let inputBar: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBackground
        return view
    }()

    private let topSeparator: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemGray5
        return view
    }()

    // Аватар залогиненного пользователя (пока захардкожен)
    let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "person.crop.circle.fill")
        imageView.tintColor = .systemGray3
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 16
        imageView.clipsToBounds = true
        return imageView
    }()

    let commentTextField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.placeholder = "Добавьте комментарий..."
        field.font = .systemFont(ofSize: 14)
        field.returnKeyType = .send
        return field
    }()

    let sendButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Отправить", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.setTitleColor(.systemGray3, for: .disabled)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        button.isEnabled = false
        return button
    }()

    // Constraint для подъёма inputBar при появлении клавиатуры
    //var inputBarBottomConstraint: NSLayoutConstraint!

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        backgroundColor = .systemBackground
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Layout

extension CommentView {

    private func setupLayout() {
        setupInputBarLayout()
        setupTableViewLayout()
        setupAvatarImageViewLayout()
        setupSendButtonLayout()
        setupCommentTextFieldLayout()
        setupTopSeparatorLayout()
    }
    private func setupInputBarLayout() {
        addSubview(inputBar)
        
        inputBar.addSubview(topSeparator)
        inputBar.addSubview(avatarImageView)
        inputBar.addSubview(commentTextField)
        inputBar.addSubview(sendButton)
        
        inputBar.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor).isActive = true
        inputBar.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        inputBar.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
    }
    
    private func setupTableViewLayout() {
        addSubview(tableView)
        
        // tableView занимает всё пространство над inputBar
        tableView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        tableView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        tableView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        tableView.bottomAnchor.constraint(equalTo: inputBar.topAnchor).isActive = true
    }
    
    private func setupAvatarImageViewLayout() {
        avatarImageView.leadingAnchor.constraint(equalTo: inputBar.leadingAnchor, constant: 12).isActive = true
        avatarImageView.centerYAnchor.constraint(equalTo: inputBar.centerYAnchor).isActive = true
        avatarImageView.widthAnchor.constraint(equalToConstant: 32).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 32).isActive = true
        avatarImageView.topAnchor.constraint(equalTo: inputBar.topAnchor, constant: 10).isActive = true
        avatarImageView.bottomAnchor.constraint(equalTo: inputBar.bottomAnchor, constant: -10).isActive = true
    }
    
    private func setupSendButtonLayout() {
        sendButton.leadingAnchor.constraint(equalTo: commentTextField.trailingAnchor, constant: 8).isActive = true
        sendButton.trailingAnchor.constraint(equalTo: inputBar.trailingAnchor, constant: -12).isActive = true
        sendButton.centerYAnchor.constraint(equalTo: inputBar.centerYAnchor).isActive = true
    }
    
    private func setupCommentTextFieldLayout() {
        commentTextField.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 12).isActive = true
        commentTextField.centerYAnchor.constraint(equalTo: inputBar.centerYAnchor).isActive = true
    }
    
    private func setupTopSeparatorLayout() {
        topSeparator.topAnchor.constraint(equalTo: inputBar.topAnchor).isActive = true
        topSeparator.leadingAnchor.constraint(equalTo: inputBar.leadingAnchor).isActive = true
        topSeparator.trailingAnchor.constraint(equalTo: inputBar.trailingAnchor).isActive = true
        topSeparator.heightAnchor.constraint(equalToConstant: 0.5).isActive = true
    }
}
