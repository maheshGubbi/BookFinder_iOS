//
//  LocalStorageServiceTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 12/09/25.
//

import Testing
@testable import BookFinder

@Suite struct LocalStorageServiceTests {
    var localStorageService: LocalStorageService!
    
    init() {
        localStorageService = LocalStorageService()
        // Clear any existing saved books for clean testing
        clearAllSavedBooks()
    }
    
    func clearAllSavedBooks() {
        // Clear all saved books by saving an empty array
        let userDefaults = UserDefaults.standard
        userDefaults.removeObject(forKey: "SavedBooks")
    }
    
    @Test func saveBookSuccess() async throws {
        // Arrange
        let book = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Act
        let result = localStorageService.saveBook(book)
        
        // Assert
        #expect(result == true)
        #expect(localStorageService.isBookSaved(withId: "/works/OL123W") == true)
    }
    
    @Test func removeBookSuccess() async throws {
        // Arrange
        let book = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Save the book first
        _ = localStorageService.saveBook(book)
        #expect(localStorageService.isBookSaved(withId: "/works/OL123W") == true)
        
        // Act
        let result = localStorageService.removeBook(withId: "/works/OL123W")
        
        // Assert
        #expect(result == true)
        #expect(localStorageService.isBookSaved(withId: "/works/OL123W") == false)
    }
    
    @Test func isBookSavedReturnsCorrectValue() async throws {
        // Arrange
        let book = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Initially not saved
        #expect(localStorageService.isBookSaved(withId: "/works/OL123W") == false)
        
        // Save the book
        _ = localStorageService.saveBook(book)
        
        // Assert
        #expect(localStorageService.isBookSaved(withId: "/works/OL123W") == true)
        #expect(localStorageService.isBookSaved(withId: "/works/OL999W") == false)
    }
    
    @Test func getAllSavedBooks() async throws {
        // Arrange
        let book1 = SavedBook(
            id: "/works/OL123W",
            title: "Test Book 1",
            author: "Test Author 1",
            coverURL: "https://example.com/cover1.jpg",
            publishYear: 2020,
            description: "Test description 1",
            isSaved: true,
            createdAt: Date()
        )
        
        let book2 = SavedBook(
            id: "/works/OL124W",
            title: "Test Book 2",
            author: "Test Author 2",
            coverURL: "https://example.com/cover2.jpg",
            publishYear: 2021,
            description: "Test description 2",
            isSaved: true,
            createdAt: Date()
        )
        
        // Save both books
        _ = localStorageService.saveBook(book1)
        _ = localStorageService.saveBook(book2)
        
        // Act
        let allBooks = localStorageService.getAllSavedBooks()
        
        // Assert
        #expect(allBooks.count == 2)
        #expect(allBooks.contains { $0.id == "/works/OL123W" })
        #expect(allBooks.contains { $0.id == "/works/OL124W" })
    }
    
    @Test func getSavedBookReturnsCorrectBook() async throws {
        // Arrange
        let book = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Save the book
        _ = localStorageService.saveBook(book)
        
        // Act
        let retrievedBook = localStorageService.getSavedBook(withId: "/works/OL123W")
        
        // Assert
        #expect(retrievedBook != nil)
        #expect(retrievedBook?.id == "/works/OL123W")
        #expect(retrievedBook?.title == "Test Book")
        #expect(retrievedBook?.author == "Test Author")
    }
    
    @Test func getSavedBookReturnsNilForNonExistentBook() async throws {
        // Act
        let retrievedBook = localStorageService.getSavedBook(withId: "/works/OL999W")
        
        // Assert
        #expect(retrievedBook == nil)
    }
    
    @Test func saveBookUpdatesExistingBook() async throws {
        // Arrange
        let originalBook = SavedBook(
            id: "/works/OL123W",
            title: "Original Title",
            author: "Original Author",
            coverURL: "https://example.com/cover1.jpg",
            publishYear: 2020,
            description: "Original description",
            isSaved: true,
            createdAt: Date()
        )
        
        let updatedBook = SavedBook(
            id: "/works/OL123W",
            title: "Updated Title",
            author: "Updated Author",
            coverURL: "https://example.com/cover2.jpg",
            publishYear: 2021,
            description: "Updated description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Save original book
        _ = localStorageService.saveBook(originalBook)
        let booksAfterFirstSave = localStorageService.getAllSavedBooks()
        #expect(booksAfterFirstSave.count == 1)
        #expect(booksAfterFirstSave.first?.title == "Original Title")
        
        // Act - Save updated book with same ID
        let result = localStorageService.saveBook(updatedBook)
        
        // Assert
        #expect(result == true)
        let booksAfterSecondSave = localStorageService.getAllSavedBooks()
        #expect(booksAfterSecondSave.count == 1)
        #expect(booksAfterSecondSave.first?.title == "Updated Title")
        #expect(booksAfterSecondSave.first?.author == "Updated Author")
    }
}