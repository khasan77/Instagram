//
//  UserService.swift
//  Instagram
//
// Единственное место, которое знает о структуре коллекции "users" в Firestore.
// Отвечает за сохранение профиля при регистрации и чтение статистики.
//

import FirebaseFirestore

final class UserService {
    
    static let shared = UserService()
    private init() {}
    
    private let db = Firestore.firestore()
    
    // Создаёт документ пользователя при регистрации.
    // Вызывается в фоне — не блокирует переход на главный экран.
    func saveProfile(
        uid: String,
        username: String,
        fullName: String,
        email: String,
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        db.collection("users").document(uid).setData([
            "uid": uid,
            "username": username,
            "fullName": fullName,
            "email": email,
            "followersCount": 0,
            "followingCount": 0,
            "postsCount": 0,
            "createdAt": Timestamp()
        ]) { error in
            DispatchQueue.main.async {
                if let error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        }
    }
    
    // Загружает счётчики профиля (публикации, подписчики, подписки) из Firestore.
    func fetchStats(uid: String, completion: @escaping (_ posts: Int, _ followers: Int, _ following: Int) -> Void) {
        db.collection("users").document(uid).getDocument { snapshot, _ in
            let data = snapshot?.data() ?? [:]
            let posts = data["postsCount"] as? Int ?? 0
            let followers = data["followersCount"] as? Int ?? 0
            let following = data["followingCount"] as? Int ?? 0
            DispatchQueue.main.async { completion(posts, followers, following) }
        }
    }
    
    // метод для чтения профиля
    func fetchProfile(uid: String, completion: @escaping (User?) -> Void) {
        db.collection("users").document(uid).getDocument { snapshot, _ in
            guard
                let data = snapshot?.data(),
                let username = data["username"] as? String
            else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            
            let user = User(username: username, avatarName: "")
            DispatchQueue.main.async { completion(user) }
        }
    }
}
