//
//  AuthService.swift
//  Instagram
//
// Единственное место в приложении, которое знает о Firebase Auth.
// ViewModels вызывают методы этого сервиса — и не зависят от конкретного SDK.
//

import FirebaseAuth

final class AuthService {

    static let shared = AuthService()
    private init() {}

    // Вход по email + пароль. Возвращает успех или ошибку от Firebase.
    func signIn(email: String, password: String, completion: @escaping (Result<Void, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { _, error in
            if let error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }

    // Регистрация нового пользователя. При успехе возвращает uid созданного аккаунта.
    func register(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error {
                completion(.failure(error))
            } else if let uid = result?.user.uid {
                completion(.success(uid))
            }
        }
    }

    // Выход из аккаунта. Ошибку игнорируем — на практике signOut не падает.
    func signOut() {
        try? Auth.auth().signOut()
    }
    
    // Простая проверка — залогинен ли пользователь прямо сейчас
    var isLoggedIn: Bool {
        Auth.auth().currentUser != nil
    }
    
    var currentUid: String? {
        Auth.auth().currentUser?.uid
    }
}
