//
//  BookRepository.swift
//  BookFinder
//
//  Created by MaheshGubbi on 12/09/25.
//

import Foundation
import Combine

protocol BookRepositoryProtocol {
    func searchBooks(query: String, page: Int) -> AnyPublisher<BookSearchResponse, Error>
    func fetchBookDetails(workId: String) -> AnyPublisher<BookDetail, Error>
    func saveBook(_ book: SavedBook) -> Bool
    func removeBook(withId id: String) -> Bool
    func isBookSaved(withId id: String) -> Bool
    func getAllSavedBooks() -> [SavedBook]
}

class BookRepository: BookRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    private let localStorageService: LocalStorageServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService(),
         localStorageService: LocalStorageServiceProtocol = LocalStorageService()) {
        self.networkService = networkService
        self.localStorageService = localStorageService
    }
    
    func searchBooks(query: String, page: Int) -> AnyPublisher<BookSearchResponse, Error> {
        return networkService.searchBooks(query: query, page: page)
    }
    
    func fetchBookDetails(workId: String) -> AnyPublisher<BookDetail, Error> {
        return networkService.fetchBookDetails(workId: workId)
    }
    
    func saveBook(_ book: SavedBook) -> Bool {
        let result = localStorageService.saveBook(book)
        return result
    }
    
    func removeBook(withId id: String) -> Bool {
        let result = localStorageService.removeBook(withId: id)
        return result
    }
    
    func isBookSaved(withId id: String) -> Bool {
        let result = localStorageService.isBookSaved(withId: id)
        return result
    }
    
    func getAllSavedBooks() -> [SavedBook] {
        let books = localStorageService.getAllSavedBooks()
        return books
    }
}