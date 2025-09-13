//
//  LocalStorageService.swift
//  BookFinder
//
//  Created by MaheshGubbi on 12/09/25.
//

import Foundation

protocol LocalStorageServiceProtocol {
    func saveBook(_ book: SavedBook) -> Bool
    func removeBook(withId id: String) -> Bool
    func isBookSaved(withId id: String) -> Bool
    func getAllSavedBooks() -> [SavedBook]
    func getSavedBook(withId id: String) -> SavedBook?
}

class LocalStorageService: LocalStorageServiceProtocol {
    private let userDefaults = UserDefaults.standard
    private let savedBooksKey = "SavedBooks"
    
    func saveBook(_ book: SavedBook) -> Bool {
        var savedBooks = getAllSavedBooks()
        
        // Remove if already exists
        let existingCount = savedBooks.count
        savedBooks.removeAll { $0.id == book.id }
        if savedBooks.count < existingCount {
            print("Removed existing book with same id")
        }
        
        // Add the new book
        savedBooks.append(book)
        
        let result = saveBooksToStorage(savedBooks)
        return result
    }
    
    func removeBook(withId id: String) -> Bool {
        var savedBooks = getAllSavedBooks()
        let existingCount = savedBooks.count
        savedBooks.removeAll { $0.id == id }
        let removedCount = existingCount - savedBooks.count
        
        let result = saveBooksToStorage(savedBooks)

        return result
    }
    
    func isBookSaved(withId id: String) -> Bool {
        let result = getSavedBook(withId: id) != nil
        return result
    }
    
    func getAllSavedBooks() -> [SavedBook] {
        guard let data = userDefaults.data(forKey: savedBooksKey) else {
            return []
        }
        
        do {
            let savedBooks = try JSONDecoder().decode([SavedBook].self, from: data)
            return savedBooks
        } catch {
            return []
        }
    }
    
    func getSavedBook(withId id: String) -> SavedBook? {
        let savedBooks = getAllSavedBooks()
        let book = savedBooks.first { $0.id == id }
        if book != nil {
            print("Found saved book with id '\(id)'")
        } else {
            print("No books found with id '\(id)'")
        }
        return book
    }
    
    private func saveBooksToStorage(_ books: [SavedBook]) -> Bool {
        do {
            let data = try JSONEncoder().encode(books)
            userDefaults.set(data, forKey: savedBooksKey)
            return true
        } catch {
            return false
        }
    }
}