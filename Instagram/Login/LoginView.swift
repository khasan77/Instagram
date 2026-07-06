//
//  LoginView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 16.04.2026.
//

import UIKit

final class LoginView: UIView {

    private let loginFormView = LoginFormView()
    private let orSeparatorRow = OrSeparatorRowView()
    private let bottomLine = SeparatorView()

    // MARK: - UI Elements

    var usernameTextField: UITextField { loginFormView.usernameTextField }
    var passwordTextField: UITextField { loginFormView.passwordTextField }
    
    var forgetPasswordButton: UIButton { loginFormView.forgetPasswordButton }
    var loginButton: UIButton { loginFormView.loginButton }

    var facebookButton = ButtonFactory.makeButton(title: "Войти через Facebook", fontSize: 20, image: UIImage(named: "facebook"))
    var registerButton = ButtonFactory.makeButton(title: "Зарегистрируйтесь", fontSize: 15, image: nil)

    var questionLabel = LabelFactory.makeLabel(text: "У вас нет аккаунта?")
    
    var signUpStackView = StackViewFactory.makeStackView(spacing: ComponentMetrics.halfModule, axis: .horizontal, alignment: .center)

    private let logoLabel = LabelFactory.makeInstagramLogoLabel()

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        backgroundColor = .systemBackground
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Layout

extension LoginView {

    private func setupLayout() {
        setupLogoLabelLayout()
        setupLoginFormViewLayout()
        setupOrSeparatorLayout()
        setupFacebookButtonLayout()
        setupSignUpRowLayout()
        setupBottomLineLayout()
    }

    private func setupLogoLabelLayout() {
        addSubview(logoLabel)

        logoLabel.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true

        logoLabel.topAnchor.constraint(
            equalTo: safeAreaLayoutGuide.topAnchor,
            constant: ComponentMetrics.doubleModule * 9
        ).isActive = true
    }

    private func setupLoginFormViewLayout() {
        addSubview(loginFormView)
        
        loginFormView.topAnchor.constraint(
            equalTo: logoLabel.bottomAnchor,
            constant: ComponentMetrics.doubleModule * 3
        ).isActive = true
        
        loginFormView.leadingAnchor.constraint(
            equalTo: leadingAnchor,
            constant: ComponentMetrics.module * 3
        ).isActive = true
        
        loginFormView.trailingAnchor.constraint(
            equalTo: trailingAnchor,
            constant: -ComponentMetrics.module * 3
        ).isActive = true
    }

    private func setupOrSeparatorLayout() {
        addSubview(orSeparatorRow)

        orSeparatorRow.leadingAnchor.constraint(
            equalTo: leadingAnchor,
            constant: ComponentMetrics.module * 3
        ).isActive = true
        
        orSeparatorRow.trailingAnchor.constraint(
            equalTo: trailingAnchor,
            constant: -ComponentMetrics.module * 3
        ).isActive = true
        
        orSeparatorRow.topAnchor.constraint(
            equalTo: loginButton.bottomAnchor,
            constant: ComponentMetrics.module * 3
        ).isActive = true
    }

    private func setupFacebookButtonLayout() {
        addSubview(facebookButton)

        facebookButton.topAnchor.constraint(
            equalTo: orSeparatorRow.bottomAnchor,
            constant: ComponentMetrics.module * 6
        ).isActive = true

        facebookButton.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }

    private func setupSignUpRowLayout() {
        addSubview(signUpStackView)
        signUpStackView.addArrangedSubview(questionLabel)
        signUpStackView.addArrangedSubview(registerButton)

        signUpStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        signUpStackView.bottomAnchor.constraint(
            equalTo: safeAreaLayoutGuide.bottomAnchor,
            constant: -ComponentMetrics.module * 2
        ).isActive = true
    }

    private func setupBottomLineLayout() {
        addSubview(bottomLine)

        bottomLine.bottomAnchor.constraint(
            equalTo: signUpStackView.topAnchor,
            constant: -ComponentMetrics.module * 2
        ).isActive = true
        
        bottomLine.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        bottomLine.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
    }
}
