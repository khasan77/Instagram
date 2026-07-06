//
//  CommentService.swift
//  Instagram
//
// Единственное место, которое знает о подколлекции posts/{postId}/comments.
//

import FirebaseFirestore

final class CommentService {

    static let shared = CommentService()
    private init() {}

    private let db = Firestore.firestore()

    private func commentsRef(postId: String) -> CollectionReference {
        db.collection("posts").document(postId).collection("comments")
    }

    // Загружает комментарии поста, отсортированные по времени
    func fetchComments(
        postId: String,
        completion: @escaping ([Comment]) -> Void
    ) {
        commentsRef(postId: postId)
            .order(by: "timestamp", descending: false)
            .getDocuments { snapshot, error in
                guard let snapshot, error == nil else {
                    DispatchQueue.main.async { completion([]) }
                    return
                }

                let comments: [Comment] = snapshot.documents.compactMap { doc in
                    Self.parseComment(from: doc)
                }

                DispatchQueue.main.async {
                    completion(comments)
                }
            }
    }

    // Сохраняет комментарий в Firestore (в фоне, без ожидания UI)
    func addComment(
        postId: String,
        username: String,
        avatarName: String,
        text: String
    ) {
        let data: [String: Any] = [
            "username": username,
            "avatarName": avatarName,
            "text": text,
            "timestamp": FieldValue.serverTimestamp()
        ]
        commentsRef(postId: postId).addDocument(data: data)
    }

    // MARK: - Parsing

    private static func parseComment(from doc: QueryDocumentSnapshot) -> Comment? {
        let data = doc.data()
        guard let username = data["username"] as? String,
              let text = data["text"] as? String else { return nil }

        let avatarName = data["avatarName"] as? String ?? ""
        let user = User(username: username, avatarName: avatarName)

        return Comment(id: doc.documentID, user: user, text: text, timeAgo: "")
    }
}
