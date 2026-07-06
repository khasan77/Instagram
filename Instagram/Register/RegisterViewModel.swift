//
//  RegisterViewModel.swift
//  Instagram
//
// Отвечает только за валидацию полей и координацию с AuthService + UserService.
// Firebase Auth и Firestore — за пределами этого файла.
//

import Foundation

final class RegisterViewModel {
    
    private var isSigningUp = false

    // MARK: - Callbacks

    var onSignUpSuccess: (() -> Void)?
    var onValidationError: ((String) -> Void)?

    // MARK: - Input

    private var emailOrPhone: String = ""
    private var fullName: String = ""
    private var username: String = ""
    private var password: String = ""

    func emailOrPhoneChanged(_ value: String) { emailOrPhone = value }
    func fullNameChanged(_ value: String)     { fullName = value }
    func usernameChanged(_ value: String)     { username = value }
    func passwordChanged(_ value: String)     { password = value }

    // MARK: - Actions

    func signUpTapped() {
        guard !isSigningUp else { return }   // блокируем повторный тап
        
        guard !emailOrPhone.isEmpty else {
            onValidationError?("Введите номер телефона или email")
            return
        }
        guard !fullName.isEmpty else {
            onValidationError?("Введите имя")
            return
        }
        guard !username.isEmpty else {
            onValidationError?("Введите имя пользователя")
            return
        }
        guard password.count >= 6 else {
            onValidationError?("Пароль должен быть не менее 6 символов")
            return
        }
        
        isSigningUp = true   // взводим флаг только перед реальным сетевым запросом

        // Шаг 1: создаём аккаунт в Firebase Auth через сервис
        AuthService.shared.register(email: emailOrPhone, password: password) { [weak self] result in
            guard let self else { return }
            switch result {
            case .failure(let error):
                self.isSigningUp = false 
                self.onValidationError?(error.localizedDescription)
            case .success(let uid):
                // Шаг 2: сохраняем профиль в Firestore в фоне — не ждём завершения
                UserService.shared.saveProfile(
                    uid: uid,
                    username: self.username,
                    fullName: self.fullName,
                    email: self.emailOrPhone
                ) { result in
                    switch result {
                    case .success:
                        self.onSignUpSuccess?()
                    case .failure(let error):
                        self.onValidationError?(error.localizedDescription)
                    }
                }
            }
        }
    }
}
