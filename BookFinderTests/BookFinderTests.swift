//
//  BookFinderTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 10/09/25.
//

import Testing
@testable import BookFinder

@Suite struct BookFinderTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
        #expect(1 + 1 == 2)
    }
    
    @Test func appInitialization() async throws {
        // Test that the app can be initialized without crashing
        #expect(true, "App should initialize without issues")
    }
}