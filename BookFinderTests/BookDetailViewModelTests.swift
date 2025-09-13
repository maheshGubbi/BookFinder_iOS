//
//  BookDetailViewModelTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 10/09/25.
//

import Testing
@testable import BookFinder
import Combine

@Suite struct BookDetailViewModelTests {
    var viewModel: BookDetailViewModel!
    var mockRepository: MockBookRepository!
    
    init() {
        mockRepository = MockBookRepository()
        viewModel = BookDetailViewModel(repository: mockRepository)
    }
    
    @Test func loadBookDetailsSuccess() async throws {
        // Arrange
        let workId = "/works/OL123W"
        let expectedDetail = BookDetail(
            workId: workId,
            title: "Test Book",
            description: "Test description",
            firstPublishYear: 2020,
            subjects: ["Fiction"],
            subjectPlaces: nil,
            subjectPeople: nil,
            subjectTimes: nil
        )
        mockRepository.bookDetail = expectedDetail
        
        // Act
        viewModel.loadBookDetails(workId: workId)
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Assert
        #expect(viewModel.bookDetail?.title == "Test Book")
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test func loadBookDetailsFailure() async throws {
        // Arrange
        let workId = "/works/OL123W"
        mockRepository.shouldFail = true
        
        // Act
        viewModel.loadBookDetails(workId: workId)
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Assert
        #expect(viewModel.bookDetail == nil)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage != nil)
    }
    
    @Test func toggleSaveBook() async throws {
        // Arrange
        let book = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        
        // Initially not saved
        #expect(viewModel.isSaved == false)
        
        // Act - Toggle to save
        viewModel.toggleSaveBook(book: book)
        
        // Assert
        #expect(viewModel.isSaved == true)
        
        // Act - Toggle to unsave
        viewModel.toggleSaveBook(book: book)
        
        // Assert
        #expect(viewModel.isSaved == false)
    }
    
    @Test func saveBookWithDetails() async throws {
        // Arrange
        let book = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        
        let detail = BookDetail(
            workId: "/works/OL123W",
            title: "Test Book",
            description: "Detailed description",
            firstPublishYear: 2020,
            subjects: ["Fiction"],
            subjectPlaces: nil,
            subjectPeople: nil,
            subjectTimes: nil
        )
        
        // Initially not saved
        #expect(viewModel.isSaved == false)
        
        // Act
        viewModel.saveBookWithDetails(book, detail: detail)
        
        // Assert
        #expect(viewModel.isSaved == true)
    }
}