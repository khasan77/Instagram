//
//  CreatePostView.swift
//  Instagram
//
// Верстка экрана создания поста: превью фото + поле подписи.
// Никакой логики — только layout и configure().
//

import UIKit

final class CreatePostView: UIView {

    // MARK: - UI Components

    private let postImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()

    private let separatorView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemGray5
        return view
    }()

    // Открытый — ViewController навешивает делегат и читает текст
    let captionTextView: UITextView = {
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = .systemFont(ofSize: 15)
        textView.textColor = .placeholderText
        textView.text = "Добавьте подпись..."
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        return textView
    }()

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        backgroundColor = .systemBackground
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure

    // Вызывается из ViewController один раз — подставляет выбранное фото
    func configure(with image: UIImage) {
        postImageView.image = image
    }
}

// MARK: - Layout

extension CreatePostView {

    private func setupLayout() {
        addSubview(postImageView)
        addSubview(separatorView)
        addSubview(captionTextView)

        NSLayoutConstraint.activate([
            // Фото занимает всю ширину, высота = ширина (квадрат)
            postImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            postImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            postImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            postImageView.heightAnchor.constraint(equalTo: postImageView.widthAnchor),

            separatorView.topAnchor.constraint(equalTo: postImageView.bottomAnchor),
            separatorView.leadingAnchor.constraint(equalTo: leadingAnchor),
            separatorView.trailingAnchor.constraint(equalTo: trailingAnchor),
            separatorView.heightAnchor.constraint(equalToConstant: 1),

            captionTextView.topAnchor.constraint(equalTo: separatorView.bottomAnchor),
            captionTextView.leadingAnchor.constraint(equalTo: leadingAnchor),
            captionTextView.trailingAnchor.constraint(equalTo: trailingAnchor),
            captionTextView.heightAnchor.constraint(equalToConstant: 120)
        ])
    }
}
