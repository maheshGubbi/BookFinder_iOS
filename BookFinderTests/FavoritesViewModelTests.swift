//
//  FavoritesViewModelTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 12/09/25.
//

import Testing
@testable import BookFinder
import Combine

@Suite struct FavoritesViewModelTests {
    var viewModel: FavoritesViewModel!
    var mockRepository: MockBookRepository!
    
    init() {
        mockRepository = MockBookRepository()
        viewModel = FavoritesViewModel(repository: mockRepository)
    }
    
    @Test func loadFavoritesSuccess() async throws {
        // Arrange
        let savedBooks = [
            SavedBook(
                id: "/works/OL123W",
                title: "Test Book 1",
                author: "Test Author 1",
                coverURL: "https://example.com/cover1.jpg",
                publishYear: 2020,
                description: "Test description 1",
                isSaved: true,
                createdAt: Date()
            ),
            SavedBook(
                id: "/works/OL124W",
                title: "Test Book 2",
                author: "Test Author 2",
                coverURL: "https://example.com/cover2.jpg",
                publishYear: 2021,
                description: "Test description 2",
                isSaved: true,
                createdAt: Date()
            )
        ]
        mockRepository.savedBooks = savedBooks
        
        // Act
        viewModel.loadFavorites()
        
        // Assert
        #expect(viewModel.favorites.count == 2)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test func addFavoriteSuccess() async throws {
        // Arrange
        let savedBook = SavedBook(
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
        viewModel.addFavorite(book: savedBook)
        
        // Assert
        #expect(viewModel.favorites.count == 1)
        #expect(viewModel.favorites.first?.id == "/works/OL123W")
        #expect(viewModel.favorites.first?.title == "Test Book")
    }
    
    @Test func removeFavoriteSuccess() async throws {
        // Arrange
        let savedBook = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Add the book first
        viewModel.addFavorite(book: savedBook)
        #expect(viewModel.favorites.count == 1)
        
        // Act
        viewModel.removeFavorite(bookId: "/works/OL123W")
        
        // Assert
        #expect(viewModel.favorites.count == 0)
    }
    
    @Test func isFavoriteReturnsCorrectValue() async throws {
        // Arrange
        let savedBook = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Add the book
        viewModel.addFavorite(book: savedBook)
        
        // Act & Assert
        #expect(viewModel.isFavorite(bookId: "/works/OL123W") == true)
        #expect(viewModel.isFavorite(bookId: "/works/OL999W") == false)
    }
    
    @Test func deleteFavoritesAtOffsets() async throws {
        // Arrange
        let savedBook1 = SavedBook(
            id: "/works/OL123W",
            title: "Test Book 1",
            author: "Test Author 1",
            coverURL: "https://example.com/cover1.jpg",
            publishYear: 2020,
            description: "Test description 1",
            isSaved: true,
            createdAt: Date()
        )
        
        let savedBook2 = SavedBook(
            id: "/works/OL124W",
            title: "Test Book 2",
            author: "Test Author 2",
            coverURL: "https://example.com/cover2.jpg",
            publishYear: 2021,
            description: "Test description 2",
            isSaved: true,
            createdAt: Date()
        )
        
        let savedBook3 = SavedBook(
            id: "/works/OL125W",
            title: "Test Book 3",
            author: "Test Author 3",
            coverURL: "https://example.com/cover3.jpg",
            publishYear: 2022,
            description: "Test description 3",
            isSaved: true,
            createdAt: Date()
        )
        
        viewModel.addFavorite(book: savedBook1)
        viewModel.addFavorite(book: savedBook2)
        viewModel.addFavorite(book: savedBook3)
        #expect(viewModel.favorites.count == 3)
        
        // Act - delete the middle item (index 1)
        viewModel.deleteFavorites(at: IndexSet([1]))
        
        // Assert
        #expect(viewModel.favorites.count == 2)
        #expect(viewModel.favorites[0].id == "/works/OL123W")
        #expect(viewModel.favorites[1].id == "/works/OL125W")
    }
}