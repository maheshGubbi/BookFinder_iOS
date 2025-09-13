//
//  BookDetailViewModel.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation
import Combine

class BookDetailViewModel: ObservableObject {
    @Published var bookDetail: BookDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isSaved = false
    
    private let repository: BookRepositoryProtocol
    private var workId: String = ""
    private var cancellables = Set<AnyCancellable>()
    
    init(repository: BookRepositoryProtocol = BookRepository()) {
        self.repository = repository
    }
    
    func loadBookDetails(workId: String) {
        self.workId = workId
        isLoading = true
        errorMessage = nil
        
        
        // Check if book is already saved
        isSaved = repository.isBookSaved(withId: workId)
        
        repository.fetchBookDetails(workId: workId)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] (completion: Subscribers.Completion<Error>) in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    } else {
                        print(": Successfully loaded book details")
                    }
                },
                receiveValue: { [weak self] (detail: BookDetail) in
                    self?.bookDetail = detail
                }
            )
            .store(in: &cancellables)
    }
    
    func toggleSaveBook(book: Book) {
        let savedBook = SavedBook(from: book)
        
        if isSaved {
            // Remove book
            if repository.removeBook(withId: book.workId) {
                isSaved = false
            }
        } else {
            // Save book
            if repository.saveBook(savedBook) {
                isSaved = true
            }
        }
    }
    
    func saveBookWithDetails(_ book: Book, detail: BookDetail) {
        let savedBook = SavedBook(
            id: book.workId,
            title: book.title,
            author: book.author,
            coverURL: book.coverURL,
            publishYear: book.firstPublishYear,
            description: detail.description,
            isSaved: true,
            createdAt: Date()
        )
        
        if repository.saveBook(savedBook) {
            isSaved = true
        }
    }
}
