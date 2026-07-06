//
//  PostTableViewCell.swift
//  Instagram
//
//  Created by Хасан Магомедов on 15.05.2026.
//

import UIKit

final class PostTableViewCell: UITableViewCell {
    
    static let identifier = "PostTableViewCell"
    
    var onLikeTapped: (() -> Void)?
    var onCommentTapped: (() -> Void)?
    var doubleTapLiked: (() -> Void)?
    
    // MARK: - UI Components
    
    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.cornerRadius = 20
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let postImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let heartImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "heart.fill")
        imageView.tintColor = .systemRed
        imageView.alpha = 0
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 0, y: 0, width: ComponentMetrics.doubleModule * 5, height: ComponentMetrics.doubleModule * 5)
        return imageView
    }()
    
    private lazy var usernameLabel = LabelFactory.makeLabel(text: "", size: 15, weight: .bold, color: .label)
    private lazy var likesLabel = LabelFactory.makeLabel(text: "", size: 14, weight: .bold, color: .label)
    private lazy var captionLabel = LabelFactory.makeLabel(text: "", size: 13, color: .label, numberOfLines: 0)
    private lazy var timeLabel = LabelFactory.makeLabel(text: "", size: 12, color: .systemGray)
    private lazy var commentsCountLabel = LabelFactory.makeLabel(text: "", size: 14, weight: .semibold, color: .label)
    
    private lazy var likeButton = ButtonFactory.makeIconButton(systemName: "heart")
    private lazy var commentButton = ButtonFactory.makeIconButton(systemName: "bubble.right")
    private lazy var shareButton = ButtonFactory.makeIconButton(systemName: "paperplane")
    private lazy var saveButton = ButtonFactory.makeIconButton(systemName: "bookmark")
    private lazy var optionsButton = ButtonFactory.makeIconButton(systemName: "ellipsis")

    private lazy var contentStackView = StackViewFactory.makeStackView(spacing: 8, axis: .vertical)
    private lazy var headerStackView = StackViewFactory.makeStackView(spacing: 8, axis: .horizontal, alignment: .center)
    private lazy var actionsStackView = StackViewFactory.makeStackView(spacing: 16, axis: .horizontal)
    private lazy var commentStackView = StackViewFactory.makeStackView(spacing: 4, axis: .horizontal, alignment: .center)
    private lazy var labelsStackView = StackViewFactory.makeStackView(spacing: 8, axis: .vertical)
    
    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupLayout()
        
        likeButton.addTarget(self, action: #selector(likeButtonTapped), for: .touchUpInside)
        commentButton.addTarget(self, action: #selector(commentButtonTapped), for: .touchUpInside)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Configure

    func configure(with post: Post) {
        usernameLabel.text = post.user.username
        if post.likesCount > 0 {
            likesLabel.isHidden = false
            likesLabel.text = "\(post.likesCount) likes"
        } else {
            likesLabel.isHidden = true
        }
        
        let config = UIImage.SymbolConfiguration(pointSize: 26, weight: .regular)
        let imageName = post.isLiked ? "heart.fill" : "heart"
        likeButton.setImage(UIImage(systemName: imageName, withConfiguration: config), for: .normal)
        likeButton.tintColor = post.isLiked ? .systemRed : .black
        
        captionLabel.text = post.caption
        timeLabel.text = post.timeAgo
        // Приоритет: URL из Storage → UIImage из памяти → имя из Assets
        if let url = URL(string: post.imageUrl), !post.imageUrl.isEmpty {
            postImageView.loadImage(from: url)
        } else {
            postImageView.image = post.image ?? UIImage(named: post.imageName)
        }
        avatarImageView.image = UIImage(named: post.user.avatarName) ?? UIImage(systemName: "person.crop.circle.fill")
        commentsCountLabel.text = post.commentsCount > 0 ? "\(post.commentsCount)" : ""
    }

    // Обновляет только кнопку лайка и счётчик — без пересоздания всей ячейки.
    // Используется после двойного тапа, чтобы не прерывать анимацию сердца.
    func updateLikeButton(isLiked: Bool, likesCount: Int) {
        let config = UIImage.SymbolConfiguration(pointSize: 26, weight: .regular)
        let imageName = isLiked ? "heart.fill" : "heart"
        likeButton.setImage(UIImage(systemName: imageName, withConfiguration: config), for: .normal)
        likeButton.tintColor = isLiked ? .systemRed : .black

        if likesCount > 0 {
            likesLabel.isHidden = false
            likesLabel.text = "\(likesCount) likes"
        } else {
            likesLabel.isHidden = true
        }
    }
    
    // MARK: - Private methods
    
    @objc
    private func likeButtonTapped() {
        onLikeTapped?()
    }
    
    @objc
    private func commentButtonTapped() {
        onCommentTapped?()
    }
    
    @objc
    private func imageDoubleTapped(_ gesture: UITapGestureRecognizer) {
        // Сообщаем ViewController о тапе — он обновит модель и вызовет updateLikeButton
        doubleTapLiked?()

        // Берём координату тапа в системе координат postImageView.
        // Это позволяет разместить сердце именно там, куда нажал пользователь
        let tapLocation = gesture.location(in: postImageView)
        heartImageView.center = tapLocation

        // Анимация: сердце появляется из маленького в полный размер, потом исчезает.
        // scaleX/Y: 0.5 — начальный размер вдвое меньше финального.
        heartImageView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        heartImageView.alpha = 0

        UIView.animate(withDuration: 0.3, animations: {
            self.heartImageView.alpha = 1
            self.heartImageView.transform = .identity  // возвращаем к нормальному размеру
        }) { _ in
            // После появления — пауза 0.5с, затем плавно исчезает
            UIView.animate(withDuration: 0.3, delay: 0.5) {
                self.heartImageView.alpha = 0
            }
        }
    }
}

// MARK: - Layout

extension PostTableViewCell {

    private func setupLayout() {
        setupHeaderStackView()
        setupActionsStackView()
        setupContentStackView()
        setupLabelsStackView()
        setupAvatarImageView()
        setupPostImageView()
    }

    private func setupHeaderStackView() {
        headerStackView.addArrangedSubview(avatarImageView)
        headerStackView.addArrangedSubview(usernameLabel)
        headerStackView.addArrangedSubview(UIView())
        headerStackView.addArrangedSubview(optionsButton)
        
        headerStackView.setHorizontalPadding(12)
    }

    private func setupActionsStackView() {
        // Кнопка комментария + счётчик рядом
        commentStackView.addArrangedSubview(commentButton)
        commentStackView.addArrangedSubview(commentsCountLabel)

        actionsStackView.addArrangedSubview(likeButton)
        actionsStackView.addArrangedSubview(commentStackView)
        actionsStackView.addArrangedSubview(shareButton)
        actionsStackView.addArrangedSubview(UIView())
        actionsStackView.addArrangedSubview(saveButton)
        
        actionsStackView.setHorizontalPadding(12)
    }

    private func setupContentStackView() {
        contentView.addSubview(contentStackView)

        contentStackView.addArrangedSubview(headerStackView)
        contentStackView.addArrangedSubview(postImageView)
        contentStackView.addArrangedSubview(actionsStackView)
        contentStackView.addArrangedSubview(labelsStackView)

        contentStackView.topAnchor.constraint(
            equalTo: contentView.topAnchor,
            constant: ComponentMetrics.module
        ).isActive = true
        
        contentStackView.bottomAnchor.constraint(
            equalTo: contentView.bottomAnchor,
            constant: -ComponentMetrics.module
        ).isActive = true
        
        contentStackView.leadingAnchor.constraint(
            equalTo: contentView.leadingAnchor
        ).isActive = true
        
        contentStackView.trailingAnchor.constraint(
            equalTo: contentView.trailingAnchor
        ).isActive = true
    }
    
    private func setupLabelsStackView() {
        labelsStackView.addArrangedSubview(likesLabel)
        labelsStackView.addArrangedSubview(captionLabel)
        labelsStackView.addArrangedSubview(timeLabel)
        
        labelsStackView.setHorizontalPadding(12)
    }

    private func setupAvatarImageView() {
        avatarImageView.widthAnchor.constraint(
            equalToConstant: ComponentMetrics.doubleModule * 2
        ).isActive = true
        
        avatarImageView.heightAnchor.constraint(
            equalToConstant: ComponentMetrics.doubleModule * 2
        ).isActive = true
    }

    private func setupPostImageView() {
        postImageView.addSubview(heartImageView)
        
        let doubleTap = UITapGestureRecognizer(target: self, action: #selector(imageDoubleTapped(_:)))
        doubleTap.numberOfTapsRequired = 2
        postImageView.isUserInteractionEnabled = true
        postImageView.addGestureRecognizer(doubleTap)
        
        postImageView.heightAnchor.constraint(equalTo: postImageView.widthAnchor).isActive = true
    }
}

