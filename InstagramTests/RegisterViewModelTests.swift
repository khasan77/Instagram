//
//  RegisterViewModelTests.swift
//  InstagramTests
//
//  Created by Хасан Магомедов on 29.06.2026.
//

import XCTest
@testable import Instagram

final class RegisterViewModelTests: XCTestCase {

    func test_signUpTappedShowsError_whenEmailEmpty() {
        let viewModel = RegisterViewModel()
        var errorMessage: String?
        viewModel.onValidationError = { errorMessage = $0 }
        viewModel.emailOrPhoneChanged("")
        viewModel.fullNameChanged("John")
        viewModel.usernameChanged("john")
        viewModel.passwordChanged("123456")
        viewModel.signUpTapped()
        XCTAssertEqual(errorMessage, "Введите номер телефона или email")
    }
    
    func test_signUpTappedShowsError_whenUsernameEmpty() {
        let viewModel = RegisterViewModel()
        var errorMessage: String?
        viewModel.onValidationError = { errorMessage = $0 }
        viewModel.emailOrPhoneChanged("john@mail.com")
        viewModel.fullNameChanged("John")
        viewModel.usernameChanged("")
        viewModel.passwordChanged("123456")
        viewModel.signUpTapped()
        XCTAssertEqual(errorMessage, "Введите имя пользователя")
    }
}
