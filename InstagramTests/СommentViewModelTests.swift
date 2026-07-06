//
//  InstagramTests.swift
//  InstagramTests
//
//  Created by Хасан Магомедов on 29.06.2026.
//

import XCTest
@testable import Instagram

final class СommentViewModelTests: XCTestCase {

    private func makePost() -> Post {
        Post(
            user: User(username: "test", avatarName: ""),
            likesCount: 0,
            caption: "caption",
            timeAgo: "now"
        )
    }
    
    func test_sendButtonDisabled_whenTextIsEmpty() {
        // Arrange
        let viewModel = CommentViewModel(post: makePost())
        var canSend = true
        viewModel.onSendEnabledChanged = { canSend = $0 }
        // Act
        viewModel.textChanged("   ")
        // Assert
        XCTAssertFalse(canSend)
    }
    
    func test_sendButtonEnabled_whenTextNotEmpty() {
        // Arrange
        let viewModel = CommentViewModel(post: makePost())
        var canSend = false
        viewModel.onSendEnabledChanged = { canSend = $0 }
        // Act
        viewModel.textChanged("hello")
        // Assert
        XCTAssertTrue(canSend)
    }

    func test_inputTextUpdated_whenTextChanged() {
        // Arrange
        let viewModel = CommentViewModel(post: makePost())
        // Act
        viewModel.textChanged("new text")
        // Assert
        XCTAssertEqual(viewModel.inputText, "new text")
    }
    
    func test_addCommentAppendsComment_andCallsCallback() {
        // Arrange
        let viewModel = CommentViewModel(post: makePost())
        var callbackCalled = false
        viewModel.onNewCommentSaved = { callbackCalled = true }
        // Act
        viewModel.addComment("My comment")
        // Assert
        XCTAssertEqual(viewModel.comments.count, 1)
        XCTAssertEqual(viewModel.comments.first?.text, "My comment")
        XCTAssertTrue(callbackCalled)
    }
}
