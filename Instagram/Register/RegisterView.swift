//
//  RegisterView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 26.04.2026.
//

import UIKit

final class RegisterView: UIView {

    private let registerHeaderView = RegisterHeaderView()
    private let registerFormView = RegisterFormView()
    private let registerFooterView = RegisterFooterView()
    
    // MARK: - UI Components

    var emailTextField: UITextField { registerFormView.emailTextField }
    var fullNameTextField: UITextField { registerFormView.fullNameTextField }
    var usernameTextField: UITextField { registerFormView.usernameTextField }
    var passwordTextField: UITextField { registerFormView.passwordTextField }
    
    var signUpButton: UIButton { registerFormView.signUpButton }
    var loginButton: UIButton { registerFooterView.loginButton }
    
    private lazy var contentStackView = StackViewFactory.makeStackView(
        spacing: ComponentMetrics.doubleModule * 2,
        axis: .vertical
    )
    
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

extension RegisterView {

    private func setupLayout() {
        setupContentStackViewLayout()
        setupRegisterFooterViewLayout()
    }

    private func setupContentStackViewLayout() {
        addSubview(contentStackView)
        
        contentStackView.addArrangedSubview(logoLabel)
        contentStackView.addArrangedSubview(registerHeaderView)
        contentStackView.addArrangedSubview(registerFormView)
        
        contentStackView.topAnchor.constraint(
            equalTo: safeAreaLayoutGuide.topAnchor,
            constant: ComponentMetrics.doubleModule * 4
        ).isActive = true
        
        contentStackView.leadingAnchor.constraint(
            equalTo: leadingAnchor,
            constant: ComponentMetrics.module * 3
        ).isActive = true
        
        contentStackView.trailingAnchor.constraint(
            equalTo: trailingAnchor,
            constant: -ComponentMetrics.module * 3
        ).isActive = true
    }

    private func setupRegisterFooterViewLayout() {
        addSubview(registerFooterView)
        
        registerFooterView.bottomAnchor.constraint(
            equalTo: safeAreaLayoutGuide.bottomAnchor,
            constant: -ComponentMetrics.module * 2
        ).isActive = true
        
        contentStackView.bottomAnchor.constraint(
            lessThanOrEqualTo: registerFooterView.topAnchor,
            constant: -ComponentMetrics.module * 2
        ).isActive = true
        
        registerFooterView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        registerFooterView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
    }
}
