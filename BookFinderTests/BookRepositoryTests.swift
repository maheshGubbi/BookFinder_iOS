//
//  BookRepositoryTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 10/09/25.
//

import Testing
@testable import BookFinder
import Combine

// Mock implementations for testing
class MockNetworkService: NetworkServiceProtocol {
    var shouldFail = false
    var searchResponse: BookSearchResponse?
    var bookDetail: BookDetail?
    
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
}

class MockLocalStorageService: LocalStorageServiceProtocol {
    var savedBooks: [SavedBook] = []
    var shouldFail = false
    
    func saveBook(_ book: SavedBook) -> Bool {
        if shouldFail { return false }
        savedBooks.removeAll { $0.id == book.id }
        savedBooks.append(book)
        return true
    }
    
    func removeBook(withId id: String) -> Bool {
        if shouldFail { return false }
        savedBooks.removeAll { $0.id == id }
        return true
    }
    
    func isBookSaved(withId id: String) -> Bool {
        return savedBooks.contains { $0.id == id }
    }
    
    func getAllSavedBooks() -> [SavedBook] {
        return savedBooks
    }
    
    func getSavedBook(withId id: String) -> SavedBook? {
        return savedBooks.first { $0.id == id }
    }
}

@Suite struct BookRepositoryTests {
    var repository: BookRepository!
    var mockNetworkService: MockNetworkService!
    var mockLocalStorageService: MockLocalStorageService!
    
    @Test mutating func initRepository() {
        mockNetworkService = MockNetworkService()
        mockLocalStorageService = MockLocalStorageService()
        repository = BookRepository(
            networkService: mockNetworkService,
            localStorageService: mockLocalStorageService
        )
    }
    
    @Test func searchBooksSuccess() async throws {
        // Arrange
        let expectedBooks = [
            Book(workId: "/works/OL123W", title: "Test Book", authorName: ["Test Author"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        ]
        mockNetworkService.searchResponse = BookSearchResponse(docs: expectedBooks, numFound: 1, start: 0)
        
        // Act
        let publisher = repository.searchBooks(query: "test", page: 1)
        
        // Assert
        let result = try await publisher.collect()
        #expect(result.count == 1)
        #expect(result.first?.docs.count == 1)
        #expect(result.first?.docs.first?.title == "Test Book")
    }
    
    @Test func searchBooksFailure() async throws {
        // Arrange
        mockNetworkService.shouldFail = true
        
        // Act
        let publisher = repository.searchBooks(query: "test", page: 1)
        
        // Assert
        await #expect(throws: NetworkError.self) {
            _ = try await publisher.collect()
        }
    }
    
    @Test func saveBook() async throws {
        // Arrange
        let book = Book(workId: "/works/OL123W", title: "Test Book", authorName: ["Test Author"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        let savedBook = SavedBook(from: book)
        
        // Act
        let result = repository.saveBook(savedBook)
        
        // Assert
        #expect(result == true)
        #expect(repository.isBookSaved(withId: book.workId) == true)
    }
    
    @Test func removeBook() async throws {
        // Arrange
        let book = Book(workId: "/works/OL123W", title: "Test Book", authorName: ["Test Author"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        let savedBook = SavedBook(from: book)
        
        // First save the book
        _ = repository.saveBook(savedBook)
        #expect(repository.isBookSaved(withId: book.workId) == true)
        
        // Act
        let result = repository.removeBook(withId: book.workId)
        
        // Assert
        #expect(result == true)
        #expect(repository.isBookSaved(withId: book.workId) == false)
    }
    
    @Test func getAllSavedBooks() async throws {
        // Arrange
        let book1 = Book(workId: "/works/OL123W", title: "Test Book 1", authorName: ["Test Author 1"], coverId: 123456, firstPublishYear: 2020, isbn: ["123456789"])
        let book2 = Book(workId: "/works/OL124W", title: "Test Book 2", authorName: ["Test Author 2"], coverId: 123457, firstPublishYear: 2021, isbn: ["987654321"])
        
        let savedBook1 = SavedBook(from: book1)
        let savedBook2 = SavedBook(from: book2)
        
        _ = repository.saveBook(savedBook1)
        _ = repository.saveBook(savedBook2)
        
        // Act
        let allBooks = repository.getAllSavedBooks()
        
        // Assert
        #expect(allBooks.count == 2)
        #expect(allBooks.contains { $0.id == book1.workId })
        #expect(allBooks.contains { $0.id == book2.workId })
    }
    
    @Test func fetchBookDetailsSuccess() async throws {
        // Arrange
        let workId = "/works/OL123W"
        let expectedDetail = BookDetail(
            workId: workId,
            title: "Test Book Details",
            description: "Test description",
            firstPublishYear: 2020,
            subjects: ["Fiction"],
            subjectPlaces: nil,
            subjectPeople: nil,
            subjectTimes: nil
        )
        mockNetworkService.bookDetail = expectedDetail
        
        // Act
        let publisher = repository.fetchBookDetails(workId: workId)
        
        // Assert
        let result = try await publisher.collect()
        #expect(result.count == 1)
        #expect(result.first?.title == "Test Book Details")
        #expect(result.first?.firstPublishYear == 2020)
    }
}