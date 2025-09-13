//
//  BookSearchViewModelTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 10/09/25.
//

import Testing
@testable import BookFinder
import Combine

struct BookSearchViewModelTests {
    var viewModel: BookSearchViewModel!
    var mockRepository: MockBookRepository!
    
    init() {
        mockRepository = MockBookRepository()
        viewModel = BookSearchViewModel(repository: mockRepository)
    }
    
    @Test func testSearchBooksSuccess() async throws {
        let expectedBooks = [
            Book(workId: "/works/OL123W", title: "Test Book", authorName: ["Test Author"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        ]
        mockRepository.searchResponse = BookSearchResponse(docs: expectedBooks, numFound: 1, start: 0)
        
        viewModel.searchBooks(query: "test")
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        #expect(viewModel.books.count == 1)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test func testSearchBooksFailure() async throws {
        mockRepository.shouldFail = true
        
        viewModel.searchBooks(query: "test")
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        #expect(viewModel.books.isEmpty == true)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage != nil)
    }
    
    @Test func testLoadMoreBooks() async throws {
        let firstPageBooks = [
            Book(workId: "/works/OL123W", title: "Test Book 1", authorName: ["Test Author"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        ]
        let secondPageBooks = [
            Book(workId: "/works/OL124W", title: "Test Book 2", authorName: ["Test Author"], coverId: 123457, firstPublishYear: 2021, isbn: ["987654321"])
        ]
        
        mockRepository.searchResponse = BookSearchResponse(docs: firstPageBooks, numFound: 2, start: 0)
        viewModel.searchBooks(query: "test")
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        #expect(viewModel.books.count == 1)
        
        // Set up second page response
        mockRepository.searchResponse = BookSearchResponse(docs: secondPageBooks, numFound: 2, start: 1)
        viewModel.loadMoreBooks()
        
        // Wait a bit for the async operation
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        #expect(viewModel.books.count == 2)
    }
}

// Mock repository for testing
class MockBookRepository: BookRepositoryProtocol {
    var shouldFail = false
    var searchResponse: BookSearchResponse?
    var bookDetail: BookDetail?
    var savedBooks: [SavedBook] = []
    
    func searchBooks(query: String, page: Int) -> AnyPublisher<BookSearchResponse, Error> {
        if shouldFail {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        return Just(searchResponse ?? BookSearchResponse(docs: [], numFound: 0, start: 0))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    func fetchBookDetails(workId: String) -> AnyPublisher<BookDetail, Error> {
        if shouldFail {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        return Just(bookDetail ?? BookDetail(workId: workId, title: "Test Book", description: nil, firstPublishYear: nil, subjects: nil, subjectPlaces: nil, subjectPeople: nil, subjectTimes: nil))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    func saveBook(_ book: SavedBook) -> Bool {
        savedBooks.removeAll { $0.id == book.id }
        savedBooks.append(book)
        return true
    }
    
    func removeBook(withId id: String) -> Bool {
        savedBooks.removeAll { $0.id == id }
        return true
    }
    
    func isBookSaved(withId id: String) -> Bool {
        return savedBooks.contains { $0.id == id }
    }
    
    func getAllSavedBooks() -> [SavedBook] {
        return savedBooks
    }
}
