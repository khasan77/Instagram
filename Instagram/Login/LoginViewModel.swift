//
//  LoginViewModel.swift
//  Instagram
//
// Отвечает только за валидацию полей и координацию с AuthService.
// Не знает ничего о Firebase SDK напрямую.
//

import Foundation

final class LoginViewModel {

    // MARK: - Callbacks

    var onLoginSuccess: (() -> Void)?
    var onValidationError: ((String) -> Void)?

    // MARK: - Input

    private var email: String = ""
    private var password: String = ""

    func usernameChanged(_ value: String) { email = value }
    func passwordChanged(_ value: String) { password = value }

    // MARK: - Actions

    func loginTapped() {
        guard !email.isEmpty else {
            onValidationError?("Введите email")
            return
        }
        guard password.count >= 6 else {
            onValidationError?("Пароль должен быть не менее 6 символов")
            return
        }

        // Делегируем Firebase Auth в сервис — ViewModel не зависит от SDK
        AuthService.shared.signIn(email: email, password: password) { [weak self] result in
            switch result {
            case .success:
                self?.onLoginSuccess?()
            case .failure(let error):
                self?.onValidationError?(error.localizedDescription)
            }
        }
    }
}
