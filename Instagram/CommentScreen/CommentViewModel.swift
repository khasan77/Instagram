//
//  CommentViewModel.swift
//  Instagram
//
//  Created by Хасан Магомедов on 20.05.2026.
//

import Foundation

final class CommentViewModel {

    let post: Post
    private(set) var comments: [Comment] = []

    var onCommentsLoaded: (() -> Void)?
    var onNewCommentSaved: (() -> Void)?
    // Вызывается при каждом изменении текста поля — ViewController обновляет кнопку «Отправить»
    var onSendEnabledChanged: ((Bool) -> Void)?

    // Текущий текст поля ввода — хранится в ViewModel, VC только передаёт изменения
    private(set) var inputText: String = ""

    init(post: Post) {
        self.post = post
    }

    // Загружаем все комментарии для данного поста, отсортированные по времени
    func fetchComments() {
        CommentService.shared.fetchComments(postId: post.id) { [weak self] comments in
            guard let self else { return }
            self.comments = comments
            self.onCommentsLoaded?()
        }
    }

    // Вызывается при каждом изменении текста — проверяет можно ли отправить
    func textChanged(_ text: String) {
        inputText = text
        let canSend = !text.trimmingCharacters(in: .whitespaces).isEmpty
        onSendEnabledChanged?(canSend)
    }

    // Оптимистичное обновление: сначала показываем комментарий мгновенно,
    // затем тихо сохраняем в Firestore в фоне
    func addComment(_ text: String) {
        let currentUser = UserSession.shared.currentUser ?? User(username: "unknown", avatarName: "")

        // 1. Сразу показываем в UI — без ожидания сети
        let comment = Comment(
            id: UUID().uuidString,
            user: currentUser,
            text: text,
            timeAgo: "Только что"
        )
        comments.append(comment)
        onNewCommentSaved?()

        // 2. Сохраняем в Firestore через сервис — в фоне
        CommentService.shared.addComment(
            postId: post.id,
            username: currentUser.username,
            avatarName: currentUser.avatarName,
            text: text
        )
    }
}
