//
//  FollowService.swift
//  Instagram
//
// Единственное место, которое знает о подписках в Firestore.
// ViewModels вызывают методы этого сервиса — не зависят от Firebase SDK.
//

import FirebaseFirestore

final class FollowService {

    static let shared = FollowService()
    private init() {}

    private let db = Firestore.firestore()

    // Проверяем: подписан ли myUid на targetUid
    func isFollowing(
        myUid: String,
        targetUid: String,
        completion: @escaping (Bool) -> Void
    ) {
        db.collection("users").document(myUid)
            .collection("following").document(targetUid)
            .getDocument { snapshot, _ in
                DispatchQueue.main.async {
                    completion(snapshot?.exists ?? false)
                }
            }
    }

    // Подписаться
    func follow(
        myUid: String,
        targetUid: String,
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        let batch = db.batch()

        let myUserRef = db.collection("users").document(myUid)
        let targetUserRef = db.collection("users").document(targetUid)

        batch.setData(
            ["uid": targetUid],
            forDocument: myUserRef.collection("following").document(targetUid)
        )
        batch.setData(
            ["uid": myUid],
            forDocument: targetUserRef.collection("followers").document(myUid)
        )

        batch.updateData(
            ["followingCount": FieldValue.increment(Int64(1))],
            forDocument: myUserRef
        )
        batch.updateData(
            ["followersCount": FieldValue.increment(Int64(1))],
            forDocument: targetUserRef
        )

        batch.commit { error in
            DispatchQueue.main.async {
                if let error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        }
    }

    // Отписаться
    func unfollow(
        myUid: String,
        targetUid: String,
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        let batch = db.batch()

        let myUserRef = db.collection("users").document(myUid)
        let targetUserRef = db.collection("users").document(targetUid)

        batch.deleteDocument(myUserRef.collection("following").document(targetUid))
        batch.deleteDocument(targetUserRef.collection("followers").document(myUid))

        batch.updateData(
            ["followingCount": FieldValue.increment(Int64(-1))],
            forDocument: myUserRef
        )
        batch.updateData(
            ["followersCount": FieldValue.increment(Int64(-1))],
            forDocument: targetUserRef
        )

        batch.commit { error in
            DispatchQueue.main.async {
                if let error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        }
    }
}
