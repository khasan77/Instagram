//
//  CommentViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 20.05.2026.
//

import UIKit

final class CommentViewController: UIViewController {

    private let mainView = CommentView()
    private let viewModel: CommentViewModel
    
    // Передаёт актуальное количество комментариев в ленту (при загрузке и при добавлении)
    var onCommentsCountUpdated: ((Int) -> Void)?

    // MARK: - Init

    init(post: Post) {
        self.viewModel = CommentViewModel(post: post)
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

        title = "Комментарии"

        mainView.tableView.dataSource = self
        mainView.tableView.delegate = self

        mainView.commentTextField.delegate = self
        mainView.commentTextField.addTarget(self, action: #selector(textChanged), for: .editingChanged)
        mainView.sendButton.addTarget(self, action: #selector(sendTapped), for: .touchUpInside)

        // Кнопка «Отправить» управляется через ViewModel — не VC
        viewModel.onSendEnabledChanged = { [weak self] canSend in
            self?.mainView.sendButton.isEnabled = canSend
        }

        // Когда Firestore вернул список — перезагружаем таблицу и сообщаем ленте реальный счётчик
        viewModel.onCommentsLoaded = { [weak self] in
            guard let self else { return }
            self.mainView.tableView.reloadData()
            self.onCommentsCountUpdated?(self.viewModel.comments.count)
        }

        // Когда добавлен новый комментарий — вставляем строку и обновляем счётчик
        viewModel.onNewCommentSaved = { [weak self] in
            guard let self else { return }
            let newIndex = IndexPath(row: self.viewModel.comments.count - 1, section: 0)
            self.mainView.tableView.insertRows(at: [newIndex], with: .automatic)
            self.mainView.tableView.scrollToRow(at: newIndex, at: .bottom, animated: true)
            self.onCommentsCountUpdated?(self.viewModel.comments.count)
        }

        viewModel.fetchComments()

        setupKeyboardObservers()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Actions

    // Пробрасываем изменение текста в ViewModel — она решает, активна ли кнопка
    @objc private func textChanged() {
        viewModel.textChanged(mainView.commentTextField.text ?? "")
    }

    @objc private func sendTapped() {
        let text = viewModel.inputText
        guard !text.isEmpty else { return }

        // Отправляем через ViewModel; вставка строки произойдёт в onNewCommentSaved
        viewModel.addComment(text)

        mainView.commentTextField.text = ""
        // Сбрасываем состояние кнопки через ViewModel
        viewModel.textChanged("")
    }
}

// MARK: - UITableViewDataSource

extension CommentViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.comments.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: CommentTableViewCell.identifier,
            for: indexPath
        ) as? CommentTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.comments[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate

extension CommentViewController: UITableViewDelegate {}

// MARK: - UITextFieldDelegate

extension CommentViewController: UITextFieldDelegate {

    // Тап на Return на клавиатуре = отправить
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        sendTapped()
        return true
    }
}

// MARK: - Keyboard Handling

extension CommentViewController {

    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let duration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }

        // Увеличиваем нижний safeArea inset на высоту клавиатуры —
        // inputBar прибит к safeAreaLayoutGuide и автоматически поднимается
        let keyboardHeight = keyboardFrame.height - view.safeAreaInsets.bottom
        additionalSafeAreaInsets.bottom = keyboardHeight

        UIView.animate(withDuration: duration) {
            self.view.layoutIfNeeded()
        }
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        guard let duration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }

        // Возвращаем inset на место
        additionalSafeAreaInsets.bottom = 0

        UIView.animate(withDuration: duration) {
            self.view.layoutIfNeeded()
        }
    }
}
