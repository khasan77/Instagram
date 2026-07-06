//
//  PostService.swift
//  Instagram
//
// Единственное место, которое знает о коллекции "posts" и лайках в Firestore.
//

import FirebaseFirestore

final class PostService {

    static let shared = PostService()
    private init() {}

    private let db = Firestore.firestore()

    // MARK: - Feed

    // Загружает ленту: подписки + свои посты + пометка isLiked
    func fetchFeed(
        myUid: String,
        completion: @escaping ([Post]) -> Void
    ) {
        // Шаг 1: uid тех, на кого подписаны
        db.collection("users").document(myUid).collection("following")
            .getDocuments { [weak self] snapshot, _ in
                guard let self else {
                    DispatchQueue.main.async { completion([]) }
                    return
                }

                var feedUids = snapshot?.documents.map { $0.documentID } ?? []
                feedUids.append(myUid)
                let uidsChunk = Array(feedUids.prefix(30))

                // Шаг 2: посты этих пользователей
                self.db.collection("posts")
                    .whereField("userId", in: uidsChunk)
                    .getDocuments { [weak self] postsSnapshot, error in
                        guard let self, let postsSnapshot, error == nil else {
                            DispatchQueue.main.async { completion([]) }
                            return
                        }

                        let parsed: [Post] = postsSnapshot.documents.compactMap { doc in
                            Self.parsePost(from: doc)
                        }

                        let timestamps: [String: Date] = postsSnapshot.documents.reduce(into: [:]) { dict, doc in
                            dict[doc.documentID] = (doc.data()["timestamp"] as? Timestamp)?.dateValue() ?? .distantPast
                        }
                        let sorted = parsed.sorted {
                            (timestamps[$0.id] ?? .distantPast) > (timestamps[$1.id] ?? .distantPast)
                        }

                        // Шаг 3: какие посты уже лайкнуты
                        self.db.collection("users").document(myUid).collection("likedPosts")
                            .getDocuments { likedSnapshot, _ in
                                var posts = sorted
                                let likedIds = Set(likedSnapshot?.documents.map { $0.documentID } ?? [])
                                for i in posts.indices {
                                    posts[i].isLiked = likedIds.contains(posts[i].id)
                                }
                                DispatchQueue.main.async {
                                    completion(posts)
                                }
                            }
                    }
            }
    }

    // MARK: - Likes

    func toggleLike(myUid: String, postId: String, isLiked: Bool) {
        let postRef = db.collection("posts").document(postId)
        let likedRef = db.collection("users").document(myUid)
            .collection("likedPosts").document(postId)

        postRef.updateData(["likesCount": FieldValue.increment(Int64(isLiked ? 1 : -1))])

        if isLiked {
            likedRef.setData(["postId": postId])
        } else {
            likedRef.delete()
        }
    }

    // MARK: - Comments count

    // Возвращает словарь postId → количество комментариев
    func fetchCommentsCounts(
        postIds: [String],
        completion: @escaping ([String: Int]) -> Void
    ) {
        guard !postIds.isEmpty else {
            DispatchQueue.main.async { completion([:]) }
            return
        }

        let group = DispatchGroup()
        var result: [String: Int] = [:]
        let lock = NSLock()

        for postId in postIds {
            group.enter()
            db.collection("posts").document(postId).collection("comments")
                .getDocuments { snapshot, _ in
                    let count = snapshot?.documents.count ?? 0
                    lock.lock()
                    result[postId] = count
                    lock.unlock()
                    group.leave()
                }
        }

        group.notify(queue: .main) {
            completion(result)
        }
    }
    
    // MARK: - Save post

    // Сохраняет пост в Firestore и инкрементирует postsCount у пользователя
    func savePost(
        postId: String,
        uid: String,
        username: String,
        avatarName: String,
        imageUrl: String,
        caption: String
    ) {
        let postData: [String: Any] = [
            "userId": uid,
            "username": username,
            "avatarName": avatarName,
            "imageUrl": imageUrl,
            "caption": caption,
            "likesCount": 0,
            "timestamp": FieldValue.serverTimestamp()
        ]
        db.collection("posts").document(postId).setData(postData)
        db.collection("users").document(uid)
            .updateData(["postsCount": FieldValue.increment(Int64(1))])
    }

    // MARK: - Parsing

    private static func parsePost(from doc: QueryDocumentSnapshot) -> Post? {
        let data = doc.data()
        guard let username = data["username"] as? String,
              let imageUrl = data["imageUrl"] as? String,
              let caption = data["caption"] as? String,
              let likesCount = data["likesCount"] as? Int else { return nil }

        let avatarName = data["avatarName"] as? String ?? ""
        let userId = data["userId"]     as? String ?? ""
        let user = User(username: username, avatarName: avatarName)

        return Post(
            id: doc.documentID,
            userId: userId,
            user: user,
            imageUrl: imageUrl,
            likesCount: likesCount,
            caption: caption,
            timeAgo: "Недавно"
        )
    }
}
