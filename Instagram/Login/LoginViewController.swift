//
//  LoginViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 16.04.2026.
//

import UIKit

final class LoginViewController: UIViewController {

    // Координатор подписывается на этот колбэк и переключает рут
    var onLoginSuccess: (() -> Void)?

    private let mainView = LoginView()
    private let viewModel = LoginViewModel()

    // MARK: - Lifecycle

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        bindViewModel()
        setupActions()
    }

    // MARK: - Private methods

    private func bindViewModel() {
        // Логин успешен — пробрасываем координатору, он решает куда идти
        viewModel.onLoginSuccess = { [weak self] in
            self?.onLoginSuccess?()
        }

        viewModel.onValidationError = { [weak self] message in
            let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }
    }

    private func setupActions() {
        mainView.usernameTextField.addTarget(self, action: #selector(usernameChanged), for: .editingChanged)
        mainView.passwordTextField.addTarget(self, action: #selector(passwordChanged), for: .editingChanged)
        mainView.loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        mainView.registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)

        mainView.usernameTextField.delegate = self
        mainView.passwordTextField.delegate = self
    }

    @objc private func registerTapped() {
        let registerVC = RegisterViewController()
        // Передаём тот же колбэк — после регистрации координатор покажет главный экран
        registerVC.onSignUpSuccess = onLoginSuccess
        navigationController?.pushViewController(registerVC, animated: true)
    }

    @objc private func usernameChanged() {
        viewModel.usernameChanged(mainView.usernameTextField.text ?? "")
    }

    @objc private func passwordChanged() {
        viewModel.passwordChanged(mainView.passwordTextField.text ?? "")
    }

    @objc private func loginTapped() {
        view.endEditing(true)
        viewModel.loginTapped()
    }
}

// MARK: - UITextFieldDelegate

extension LoginViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case mainView.usernameTextField:
            mainView.passwordTextField.becomeFirstResponder()
        default:
            view.endEditing(true)
            viewModel.loginTapped()
        }
        return true
    }
}
