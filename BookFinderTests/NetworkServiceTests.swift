//
//  NetworkServiceTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 11/09/25.
//

import Testing
@testable import BookFinder
import Combine

@Suite struct NetworkServiceTests {
    var networkService: NetworkService!
    var mockNetworkManager: MockNetworkManager!
    
    init() {
        mockNetworkManager = MockNetworkManager()
        networkService = NetworkService(networkManager: mockNetworkManager)
    }
    
    @Test func searchBooksValidQuery() async throws {
        // Arrange
        let expectedResponse = BookSearchResponse(
            docs: [
                Book(
                    workId: "/works/OL123W",
                    title: "Test Book",
                    authorName: ["Test Author"],
                    coverId: 123456,
                    firstPublishYear: 2020,
                    isbn: ["123456789"]
                )
            ],
            numFound: 1,
            start: 0
        )
        mockNetworkManager.searchBooksResult = .success(expectedResponse)
        
        // Act
        let publisher = networkService.searchBooks(query: "test", page: 1)
        
        // Assert
        let result = try await publisher.collect()
        #expect(result.count == 1)
        #expect(result.first?.docs.count == 1)
        #expect(result.first?.docs.first?.title == "Test Book")
    }
    
    @Test func searchBooksInvalidURL() async throws {
        // Arrange
        mockNetworkManager.searchBooksResult = .failure(NetworkError.invalidURL)
        
        // Act
        let publisher = networkService.searchBooks(query: "", page: 1)
        
        // Assert
        await #expect(throws: NetworkError.invalidURL) {
            _ = try await publisher.collect()
        }
    }
    
    @Test func fetchBookDetailsValidId() async throws {
        // Arrange
        let workId = "/works/OL123W"
        let expectedDetail = BookDetail(
            workId: workId,
            title: "Test Book Details",
            description: "Test description",
            firstPublishYear: 2020,
            subjects: ["Fiction"],
            subjectPlaces: ["New York"],
            subjectPeople: ["John Doe"],
            subjectTimes: ["21st Century"]
        )
        mockNetworkManager.bookDetailsResult = .success(expectedDetail)
        
        // Act
        let publisher = networkService.fetchBookDetails(workId: workId)
        
        // Assert
        let result = try await publisher.collect()
        #expect(result.count == 1)
        #expect(result.first?.title == "Test Book Details")
        #expect(result.first?.firstPublishYear == 2020)
        #expect(result.first?.subjects?.first == "Fiction")
    }
    
    @Test func fetchBookDetailsInvalidId() async throws {
        // Arrange
        mockNetworkManager.bookDetailsResult = .failure(NetworkError.invalidURL)
        
        // Act
        let publisher = networkService.fetchBookDetails(workId: "")
        
        // Assert
        await #expect(throws: NetworkError.invalidURL) {
            _ = try await publisher.collect()
        }
    }
}

// Mock NetworkManager for testing
class MockNetworkManager: NetworkManaging {
    var searchBooksResult: Result<BookSearchResponse, Error>?
    var bookDetailsResult: Result<BookDetail, Error>?
    
    func request<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, Error> {
        switch endpoint {
        case .searchBooks:
            if let result = searchBooksResult {
                switch result {
                case .success(let value):
                    if let value = value as? T {
                        return Just(value)
                            .setFailureType(to: Error.self)
                            .eraseToAnyPublisher()
                    } else {
                        return Fail(error: NetworkError.invalidResponse)
                            .eraseToAnyPublisher()
                    }
                case .failure(let error):
                    return Fail(error: error)
                        .eraseToAnyPublisher()
                }
            } else {
                return Fail(error: NetworkError.invalidResponse)
                    .eraseToAnyPublisher()
            }
        case .bookDetails:
            if let result = bookDetailsResult {
                switch result {
                case .success(let value):
                    if let value = value as? T {
                        return Just(value)
                            .setFailureType(to: Error.self)
                            .eraseToAnyPublisher()
                    } else {
                        return Fail(error: NetworkError.invalidResponse)
                            .eraseToAnyPublisher()
                    }
                case .failure(let error):
                    return Fail(error: error)
                        .eraseToAnyPublisher()
                }
            } else {
                return Fail(error: NetworkError.invalidResponse)
                    .eraseToAnyPublisher()
            }
        }
    }
}