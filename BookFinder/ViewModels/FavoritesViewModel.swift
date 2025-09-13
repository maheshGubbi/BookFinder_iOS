//
//  FavoritesViewModel.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import Foundation
import Combine

class FavoritesViewModel: ObservableObject {
    @Published var favorites: [SavedBook] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: BookRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(repository: BookRepositoryProtocol = BookRepository()) {
        self.repository = repository
    }
    
    func loadFavorites() {
        isLoading = true
        errorMessage = nil
        
        // Get all saved books from repository
        favorites = repository.getAllSavedBooks()
        
        isLoading = false
    }
    
    func addFavorite(book: SavedBook) {
        let result = repository.saveBook(book)
        if result {
            // Add to local favorites list if not already present
            if !favorites.contains(where: { $0.id == book.id }) {
                favorites.append(book)
            }
        } else {
            errorMessage = "Failed to add favorite"
        }
    }
    
    func removeFavorite(bookId: String) {
        let result = repository.removeBook(withId: bookId)
        if result {
            // Remove from local favorites list
            favorites.removeAll { $0.id == bookId }
        } else {
            errorMessage = "Failed to remove favorite"
        }
    }
    
    func isFavorite(bookId: String) -> Bool {
        return favorites.contains { $0.id == bookId }
    }
    
    func deleteFavorites(at offsets: IndexSet) {
        // Convert IndexSet to array of SavedBook objects
        let booksToDelete = offsets.map { favorites[$0] }
        
        // Remove from favorites
        for book in booksToDelete {
            removeFavorite(bookId: book.id)
        }
    }
}
