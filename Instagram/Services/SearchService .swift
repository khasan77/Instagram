//
//  SearchService.swift
//  Instagram
//
// Единственное место, которое знает как искать пользователей в Firestore.
//

import FirebaseFirestore

final class SearchService {

    static let shared = SearchService()
    private init() {}

    private let db = Firestore.firestore()

    func searchUsers(
        query: String,
        completion: @escaping ([SearchUser]) -> Void
    ) {
        // \u{f8ff} — последний символ Unicode, корректно ограничивает prefix-поиск
        db.collection("users")
            .whereField("username", isGreaterThanOrEqualTo: query)
            .whereField("username", isLessThan: query + "\u{f8ff}")
            .getDocuments { snapshot, error in
                guard let snapshot, error == nil else {
                    DispatchQueue.main.async { completion([]) }
                    return
                }

                let users: [SearchUser] = snapshot.documents.compactMap { doc in
                    let data = doc.data()
                    guard let username = data["username"] as? String else { return nil }
                    let fullName = data["fullName"] as? String ?? ""
                    let avatarUrl = data["avatarUrl"] as? String ?? ""
                    return SearchUser(
                        uid: doc.documentID,
                        username: username,
                        fullName: fullName,
                        avatarUrl: avatarUrl
                    )
                }

                DispatchQueue.main.async {
                    completion(users)
                }
            }
    }
}
