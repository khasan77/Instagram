//
//  HomeScreenViewModel.swift
//  Instagram
//
// Управляет лентой постов: загрузка, лайки, счётчики комментариев.
// ViewController не знает о порядке запросов — только подписывается на колбэки.
//

import Foundation

final class HomeScreenViewModel {

    private(set) var posts: [Post] = []

    // MARK: - Callbacks (единый паттерн для всех экранов)

    // Посты обновились — перезагрузить таблицу
    var onPostsUpdated: (() -> Void)?
    // Новый пост добавлен в начало — вставить первую строку с анимацией
    var onNewPostAdded: (() -> Void)?

    // MARK: - Public

    // Точка входа: загружает посты, кэш, затем реальные счётчики.
    // ViewController вызывает только этот метод — порядок операций скрыт внутри.
    func loadFeed() {
        guard let myUid = UserSession.shared.currentUid else {
            onPostsUpdated?()
            return
        }

        PostService.shared.fetchFeed(myUid: myUid) { [weak self] posts in
            guard let self else { return }
            self.posts = posts
            self.loadCachedCommentsCounts()
            self.onPostsUpdated?()

            self.fetchCommentsCounts { [weak self] in
                self?.onPostsUpdated?()
            }
        }
    }

    // Добавляет пост в начало ленты (оптимистичный UI при создании поста)
    func addPost(_ post: Post) {
        posts.insert(post, at: 0)
        onNewPostAdded?()
    }

    // Переключает лайк локально и синхронизирует с Firestore
    func toggleLike(at index: Int) {
        guard let myUid = UserSession.shared.currentUid else { return }

        posts[index].isLiked.toggle()
        let isLiked = posts[index].isLiked
        posts[index].likesCount += isLiked ? 1 : -1

        let postId = posts[index].id
        PostService.shared.toggleLike(myUid: myUid, postId: postId, isLiked: isLiked)
    }

    // Устанавливает точное значение счётчика комментариев после закрытия экрана комментов
    func setCommentsCount(_ count: Int, at index: Int) {
        posts[index].commentsCount = count
    }

    // MARK: - Private methods

    // Восстанавливает счётчики из UserDefaults до ответа Firestore
    private func loadCachedCommentsCounts() {
        for (index, post) in posts.enumerated() {
            let cached = UserDefaults.standard.integer(forKey: "commentsCount_\(post.id)")
            posts[index].commentsCount = cached
        }
    }

    // Загружает реальные счётчики комментариев из Firestore и обновляет кэш
    private func fetchCommentsCounts(completion: @escaping () -> Void) {
        let postIds = posts.map { $0.id }

        PostService.shared.fetchCommentsCounts(postIds: postIds) { [weak self] counts in
            guard let self else { return }

            for (index, post) in self.posts.enumerated() {
                let count = counts[post.id] ?? 0
                self.posts[index].commentsCount = count
                UserDefaults.standard.set(count, forKey: "commentsCount_\(post.id)")
            }
            completion()
        }
    }
}
