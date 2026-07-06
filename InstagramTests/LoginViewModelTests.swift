//
//  LoginViewModelTests.swift
//  InstagramTests
//
//  Created by Хасан Магомедов on 29.06.2026.
//

import XCTest
@testable import Instagram

final class LoginViewModelTests: XCTestCase {

    func test_loginTappedShowsError_whenEmailEmpty() {
        // Arrange
        let viewModel = LoginViewModel()
        var errorMessage: String?
        viewModel.onValidationError = { errorMessage = $0 }
        // Act
        viewModel.usernameChanged("")
        viewModel.passwordChanged("123456")
        viewModel.loginTapped()
        // Assert
        XCTAssertEqual(errorMessage, "Введите email")
    }
    func test_loginTappedShowsError_whenPasswordTooShort() {
        // Arrange
        let viewModel = LoginViewModel()
        var errorMessage: String?
        viewModel.onValidationError = { errorMessage = $0 }
        // Act
        viewModel.usernameChanged("test@mail.com")
        viewModel.passwordChanged("123")
        viewModel.loginTapped()
        // Assert
        XCTAssertEqual(errorMessage, "Пароль должен быть не менее 6 символов")
    }
}
