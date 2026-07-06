//
//  RegisterViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 26.04.2026.
//

import UIKit

final class RegisterViewController: UIViewController {

    private let mainView = RegisterView()
    private let viewModel = RegisterViewModel()

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        bindViewModel()
        setupActions()
        setupKeyboardObservers()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        removeKeyboardObservers()
    }

    // Координатор (через LoginVC) подписывается на этот колбэк
    var onSignUpSuccess: (() -> Void)?

    private func bindViewModel() {
        viewModel.onSignUpSuccess = { [weak self] in
            self?.onSignUpSuccess?()
        }

        viewModel.onValidationError = { [weak self] message in
            let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }
    }

    private func setupActions() {
        mainView.emailTextField.addTarget(self, action: #selector(emailChanged), for: .editingChanged)
        mainView.fullNameTextField.addTarget(self, action: #selector(fullNameChanged), for: .editingChanged)
        mainView.usernameTextField.addTarget(self, action: #selector(usernameChanged), for: .editingChanged)
        mainView.passwordTextField.addTarget(self, action: #selector(passwordChanged), for: .editingChanged)

        mainView.signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
        mainView.loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        mainView.emailTextField.delegate = self
        mainView.fullNameTextField.delegate = self
        mainView.usernameTextField.delegate = self
        mainView.passwordTextField.delegate = self
    }

    @objc private func emailChanged() {
        viewModel.emailOrPhoneChanged(mainView.emailTextField.text ?? "")
    }

    @objc private func fullNameChanged() {
        viewModel.fullNameChanged(mainView.fullNameTextField.text ?? "")
    }

    @objc private func usernameChanged() {
        viewModel.usernameChanged(mainView.usernameTextField.text ?? "")
    }

    @objc private func passwordChanged() {
        viewModel.passwordChanged(mainView.passwordTextField.text ?? "")
    }

    @objc private func signUpTapped() {
        view.endEditing(true)
        viewModel.signUpTapped()
    }

    @objc private func loginTapped() {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITextFieldDelegate

extension RegisterViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case mainView.emailTextField:
            mainView.fullNameTextField.becomeFirstResponder()
        case mainView.fullNameTextField:
            mainView.usernameTextField.becomeFirstResponder()
        case mainView.usernameTextField:
            mainView.passwordTextField.becomeFirstResponder()
        default:
            view.endEditing(true)
            viewModel.signUpTapped()
        }
        return true
    }
}

// MARK: - Keyboard Handling

extension RegisterViewController {

    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    private func removeKeyboardObservers() {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        UIView.animate(withDuration: 0.3) {
            self.view.frame.origin.y = -keyboardFrame.height / 2
        }
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.3) {
            self.view.frame.origin.y = 0
        }
    }
}
