//
//  TextFieldFactory.swift
//  Instagram
//
//  Created by Хасан Магомедов on 22.06.2026.
//

import UIKit

struct TextFieldFactory {
    
    static func makeTextField(placeholder: String, secureText: Bool) -> UITextField {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.isSecureTextEntry = secureText
        
        textField.heightAnchor.constraint(equalToConstant: ComponentMetrics.halfModule * 15).isActive = true
        
        return textField
    }
}
