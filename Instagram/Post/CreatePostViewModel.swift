//
//  CreatePostViewModel.swift
//  Instagram
//
// Вся бизнес-логика создания поста: сжатие фото, загрузка на Cloudinary, сохранение в Firestore.
// ViewController не знает ничего о сети и БД — только вызывает sharePost() и реагирует на колбэки.
//

import UIKit

final class CreatePostViewModel {

    let selectedImage: UIImage
    private let user: User

    // MARK: - Callbacks

    // ViewController слушает эти три события и обновляет UI
    var onLoading: ((Bool) -> Void)?      // запустить / остановить спиннер
    var onError: ((String) -> Void)?      // показать алерт с ошибкой
    var onPostCreated: ((Post) -> Void)?  // пост готов — добавить в ленту и уйти назад

    init(selectedImage: UIImage) {
        self.selectedImage = selectedImage
        // Берём текущего юзера из сессии; fallback на пустого, если вдруг nil
        self.user = UserSession.shared.currentUser ?? User(username: "", avatarName: "")
    }

    // MARK: - Public

    // Точка входа: ViewController вызывает этот метод при нажатии «Поделиться»
    // Флоу: сжатие → Cloudinary → onPostCreated → Firestore (в фоне)
    func sharePost(caption: String) {
        let resized = selectedImage.resized(maxDimension: 600)
        guard let imageData = resized.jpegData(compressionQuality: 0.4) else { return }

        onLoading?(true)

        ImageUploadService.shared.upload(imageData: imageData) { [weak self] result in
            guard let self else { return }
            switch result {
            case .failure(let error):
                DispatchQueue.main.async {
                    self.onLoading?(false)
                    self.onError?("Ошибка загрузки фото: \(error.localizedDescription)")
                }
            case .success(let imageUrl):
                let postId = UUID().uuidString
                let post = Post(
                    id: postId,
                    user: self.user,
                    image: self.selectedImage,
                    imageUrl: imageUrl,
                    likesCount: 0,
                    caption: caption,
                    timeAgo: "Только что"
                )

                DispatchQueue.main.async {
                    self.onLoading?(false)
                    self.onPostCreated?(post)
                }

                let uid = UserSession.shared.currentUid ?? ""
                PostService.shared.savePost(
                    postId: postId,
                    uid: uid,
                    username: self.user.username,
                    avatarName: self.user.avatarName,
                    imageUrl: imageUrl,
                    caption: caption
                )
            }
        }
    }
}
