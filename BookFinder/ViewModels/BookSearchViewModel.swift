//
//  BookSearchViewModel.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import Foundation
import Combine

class BookSearchViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasMoreBooks = true
    @Published var searchText = ""
    
    private let repository: BookRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()
    private var currentPage = 1
    private var currentQuery = ""
    private var isAutoLoading = false
    
    init(repository: BookRepositoryProtocol = BookRepository()) {
        self.repository = repository
    }
    
    func searchBooks(query: String, page: Int = 1) {
        guard !query.isEmpty else {
            resetSearch()
            return
        }
        
        print("BookSearchViewModel: Searching for books with query '\(query)' and page \(page)")
        
        // If it's a new query, reset the state
        if query != currentQuery {
            resetSearch()
            currentQuery = query
            currentPage = 1
        } else if page > 1 {
            currentPage = page
        }
        
        isLoading = true
        errorMessage = nil
        
        repository.searchBooks(query: query, page: currentPage)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] (completion: Subscribers.Completion<Error>) in
                    self?.isLoading = false
                    self?.isAutoLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                        self?.hasMoreBooks = false
                    } else {
                        print("BookSearchViewModel: Successfully searched books")
                    }
                },
                receiveValue: { [weak self] (response: BookSearchResponse) in
                    guard let self = self else { return }
                    
                    if self.currentPage == 1 {
                        self.books = response.docs
                    } else {
                        self.books.append(contentsOf: response.docs)
                    }
                    
                    // Check if there are more books to load
                    self.hasMoreBooks = self.books.count < response.numFound
                    self.isAutoLoading = false
                }
            )
            .store(in: &cancellables)
    }
    
    func loadMoreBooks() {
        guard !isLoading, !isAutoLoading, hasMoreBooks, !currentQuery.isEmpty else { 
            return 
        }
        isAutoLoading = true
        
        // Add 1 second delay before calling the API
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.searchBooks(query: self.currentQuery, page: self.currentPage + 1)
        }
    }
    
    func refresh() {
        searchBooks(query: currentQuery, page: 1)
    }
    
    private func resetSearch() {
        books.removeAll()
        hasMoreBooks = true
        currentPage = 1
        currentQuery = ""
        isAutoLoading = false
    }
}
