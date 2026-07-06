//
//  CreatePostViewController.swift
//  Instagram
//
// Отвечает только за UI: показывает выбранное фото и поле подписи.
// Вся логика (загрузка, сохранение) делегируется в CreatePostViewModel через колбэки.
//

import UIKit
import PhotosUI

final class CreatePostViewController: UIViewController {

    private let mainView = CreatePostView()
    private let viewModel: CreatePostViewModel

    // Колбэк наружу — HomeScreenViewController вставит пост в ленту
    var onPostCreated: ((Post) -> Void)?

    // MARK: - Init

    init(selectedImage: UIImage) {
        self.viewModel = CreatePostViewModel(selectedImage: selectedImage)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Новый пост"
        mainView.configure(with: viewModel.selectedImage)
        mainView.captionTextView.delegate = self

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Поделиться",
            style: .done,
            target: self,
            action: #selector(shareTapped)
        )

        bindViewModel()
    }

    // MARK: - Private

    // Подписываемся на события ViewModel: спиннер, ошибка, готовый пост
    private func bindViewModel() {
        viewModel.onLoading = { [weak self] isLoading in
            self?.setLoading(isLoading)
        }
        viewModel.onError = { [weak self] message in
            self?.showError(message)
        }
        viewModel.onPostCreated = { [weak self] post in
            // Передаём пост в ленту и возвращаемся на главный экран
            self?.onPostCreated?(post)
            self?.navigationController?.popToRootViewController(animated: true)
        }
    }

    // Читаем подпись из поля и запускаем флоу публикации в ViewModel
    @objc private func shareTapped() {
        let caption = mainView.captionTextView.textColor == .placeholderText
            ? ""
            : mainView.captionTextView.text ?? ""
        viewModel.sharePost(caption: caption)
    }

    // Блокируем кнопку «Поделиться» и показываем спиннер пока идёт загрузка
    private func setLoading(_ loading: Bool) {
        navigationItem.rightBarButtonItem?.isEnabled = !loading
        if loading {
            let spinner = UIActivityIndicatorView(style: .medium)
            spinner.startAnimating()
            navigationItem.leftBarButtonItem = UIBarButtonItem(customView: spinner)
        } else {
            navigationItem.leftBarButtonItem = nil
        }
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - UITextViewDelegate

// Имитируем placeholder: при фокусе убираем подсказку, при потере — возвращаем если пусто
extension CreatePostViewController: UITextViewDelegate {

    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == .placeholderText {
            textView.text = ""
            textView.textColor = .label
        }
    }

    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Добавьте подпись..."
            textView.textColor = .placeholderText
        }
    }
}
