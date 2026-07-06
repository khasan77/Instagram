//
//  RegisterFooterView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 04.05.2026.
//

import UIKit

final class RegisterFooterView: UIView {

    let loginButton = ButtonFactory.makeButton(title: "Войти", fontSize: 15, image: nil)

    private let bottomLine = SeparatorView()
    
    private lazy var loginPromptLabel = LabelFactory.makeLabel(text: "Уже есть аккаунт?")
    
    private lazy var loginFooterStackView = StackViewFactory.makeStackView(
        spacing: ComponentMetrics.halfModule,
        axis: .horizontal,
        alignment: .center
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

extension RegisterFooterView {

    private func setupLayout() {
        addSubview(bottomLine)
        addSubview(loginFooterStackView)

        loginFooterStackView.addArrangedSubview(loginPromptLabel)
        loginFooterStackView.addArrangedSubview(loginButton)

        NSLayoutConstraint.activate([
            bottomLine.topAnchor.constraint(equalTo: topAnchor),
            bottomLine.leadingAnchor.constraint(equalTo: leadingAnchor),
            bottomLine.trailingAnchor.constraint(equalTo: trailingAnchor),

            loginFooterStackView.topAnchor.constraint(
                equalTo: bottomLine.bottomAnchor,
                constant: ComponentMetrics.module * 2
            ),
            loginFooterStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            loginFooterStackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
