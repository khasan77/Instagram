//
//  RegisterHeaderView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 27.04.2026.
//

import UIKit

final class RegisterHeaderView: UIView {
    
    private let orSeparator = OrSeparatorRowView()

    private let termsLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Регистрируясь, вы принимаете наши Условия, Политику в отношении данных и Политику в отношении файлов cookie."
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    lazy var facebookButton = ButtonFactory.makeButton(
        title: "Войти через Facebook",
        fontSize: 20,
        image: UIImage(named: "facebook")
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

extension RegisterHeaderView {
    
    private func setupLayout() {
        setupTermsLabelConstraints()
        setupFacebookButtonConstraints()
        setupOrSeparatorRowConstraints()
    }

    private func setupTermsLabelConstraints() {
        addSubview(termsLabel)
        
        termsLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        termsLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: ComponentMetrics.doubleModule * 2).isActive = true
        termsLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -ComponentMetrics.doubleModule * 2).isActive = true
    }

    private func setupFacebookButtonConstraints() {
        addSubview(facebookButton)
        
        facebookButton.topAnchor.constraint(
            equalTo: termsLabel.bottomAnchor,
            constant: ComponentMetrics.doubleModule * 2
        ).isActive = true
        
        facebookButton.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }

    private func setupOrSeparatorRowConstraints() {
        addSubview(orSeparator)

        orSeparator.topAnchor.constraint(
            equalTo: facebookButton.bottomAnchor,
            constant: ComponentMetrics.doubleModule * 2
        ).isActive = true
        
        orSeparator.leadingAnchor.constraint(equalTo: leadingAnchor, constant: ComponentMetrics.module * 3).isActive = true
        orSeparator.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -ComponentMetrics.module * 3).isActive = true
        orSeparator.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
}
