//
//  LoginFormView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 04.05.2026.
//

import UIKit

final class LoginFormView: UIView {
    
    let usernameTextField = TextFieldFactory.makeTextField(placeholder: "Электронный адрес", secureText: false)
    let passwordTextField = TextFieldFactory.makeTextField(placeholder: "Пароль", secureText: true)
    
    let forgetPasswordButton = ButtonFactory.makeButton(title: "Забыли пароль?", fontSize: 15, image: nil)

    let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Войти", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.heightAnchor.constraint(equalToConstant: ComponentMetrics.halfModule * 15).isActive = true
        return button
    }()

    private lazy var stackView = StackViewFactory.makeStackView(
        spacing: ComponentMetrics.halfModule * 3,
        axis: .vertical
    )

    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        
        forgetPasswordButton.contentHorizontalAlignment = .right
        
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension LoginFormView {
    
    private func setupLayout() {
        addSubview(stackView)

        stackView.addArrangedSubview(usernameTextField)
        stackView.addArrangedSubview(passwordTextField)
        stackView.addArrangedSubview(forgetPasswordButton)
        stackView.addArrangedSubview(loginButton)
        
        stackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        
        stackView.setCustomSpacing(ComponentMetrics.module * 5, after: forgetPasswordButton)
    }
}
