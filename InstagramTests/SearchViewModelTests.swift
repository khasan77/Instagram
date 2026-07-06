//
//  SearchViewModelTests.swift
//  InstagramTests
//
//  Created by Хасан Магомедов on 29.06.2026.
//

import XCTest
@testable import Instagram

final class SearchViewModelTests: XCTestCase {

    func test_searchUsersClearsUsers_whenQueryEmpty() {
        // Arrange
        let viewModel = SearchViewModel()
        var updatesCount = 0
        viewModel.onUsersUpdated = { updatesCount += 1 }

        // Act
        viewModel.searchUsers(query: "")

        // Assert
        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertEqual(updatesCount, 1)
    }
}
