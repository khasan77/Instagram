//
//  RegisterFormView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 04.05.2026.
//

import UIKit

final class RegisterFormView: UIView {

    let emailTextField = TextFieldFactory.makeTextField(placeholder: "Моб. телефон или эл. адрес", secureText: false)
    let fullNameTextField = TextFieldFactory.makeTextField(placeholder: "Имя и фамилия", secureText: false)
    let usernameTextField = TextFieldFactory.makeTextField(placeholder: "Имя пользователя", secureText: false)
    let passwordTextField = TextFieldFactory.makeTextField(placeholder: "Пароль", secureText: true)

    let signUpButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Регистрация", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.heightAnchor.constraint(equalToConstant: ComponentMetrics.halfModule * 15).isActive = true
        return button
    }()

    private lazy var stackView = StackViewFactory.makeStackView(
        spacing: ComponentMetrics.halfModule,
        axis: .vertical
    )

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Layout

extension RegisterFormView {

    private func setupLayout() {
        addSubview(stackView)

        stackView.addArrangedSubview(emailTextField)
        stackView.addArrangedSubview(fullNameTextField)
        stackView.addArrangedSubview(usernameTextField)
        stackView.addArrangedSubview(passwordTextField)
        
        stackView.addArrangedSubview(signUpButton)

        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        
        stackView.setCustomSpacing(ComponentMetrics.doubleModule * 2, after: passwordTextField)
    }
}
