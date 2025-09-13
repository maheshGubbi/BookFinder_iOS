//
//  BookSearchView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import SwiftUI

struct BookSearchView: View {
    @StateObject private var viewModel = BookSearchViewModel()
    @StateObject private var favoritesViewModel = FavoritesViewModel()
    @State private var showingFavorites = false
    @State private var debounceTimer: Timer?
    
    var body: some View {
        NavigationView {
            VStack {
                SearchBar(text: $viewModel.searchText) {
                    viewModel.searchBooks(query: viewModel.searchText)
                }
                .onChange(of: viewModel.searchText) { newValue in
                    // Debounce search to avoid too many API calls
                    debounceTimer?.invalidate()
                    if !newValue.isEmpty {
                        debounceTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { _ in
                            DispatchQueue.main.async {
                                viewModel.searchBooks(query: newValue)
                            }
                        }
                    } else {
                        // Clear search when text is empty
                        viewModel.searchBooks(query: newValue)
                    }
                }
                
                if viewModel.isLoading && viewModel.books.isEmpty {
                    // Show shimmer loading when first loading
                    ScrollView {
                        ForEach(0..<10, id: \.self) { _ in
                            ShimmerRowView()
                        }
                    }
                } else if viewModel.errorMessage != nil {
                    ErrorMessageView(message: viewModel.errorMessage ?? "An error occurred") {
                        if !viewModel.searchText.isEmpty {
                            viewModel.searchBooks(query: viewModel.searchText)
                        }
                    }
                } else if viewModel.books.isEmpty {
                    if viewModel.searchText.isEmpty {
                        EmptyStateView(
                            title: "Search Books",
                            message: "Enter a book title to start searching"
                        )
                    } else {
                        EmptyStateView(
                            title: "No Books Found",
                            message: "Try searching with a different term"
                        )
                    }
                } else {
                    BookListView(
                        books: viewModel.books,
                        isLoading: viewModel.isLoading,
                        hasMoreBooks: viewModel.hasMoreBooks,
                        favoritesViewModel: favoritesViewModel
                    ) { book in
                        // Book selection handler
                    } onLoadMore: {
                        viewModel.loadMoreBooks()
                    } onRefresh: {
                        viewModel.refresh()
                    }
                }
            }
            .navigationTitle("Book Finder")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingFavorites = true
                    }) {
                        HStack {
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                            if favoritesViewModel.favorites.count > 0 {
                                Text("\(favoritesViewModel.favorites.count)")
                                    .font(.caption)
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                }
            }
            .background(
                NavigationLink(
                    destination: FavoritesView()
                        .navigationBarHidden(false),
                    isActive: $showingFavorites
                ) {
                    EmptyView()
                }
            )
            .onAppear {
                favoritesViewModel.loadFavorites()
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}


struct SearchBar: View {
    @Binding var text: String
    var onSearchButtonClicked: () -> Void
    
    var body: some View {
        HStack {
            HStack {
                
                
                TextField("Search books...", text: $text, onCommit: {
                    onSearchButtonClicked()
                })
                .textFieldStyle(PlainTextFieldStyle())
                .padding(.vertical, 8)
                
                if !text.isEmpty {
                    Button(action: {
                        text = ""
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }else{
                    Button(action:onSearchButtonClicked) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding(.horizontal, 10)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            
        }
        .padding(.horizontal)
    }
}


struct BookListView: View {
    let books: [Book]
    let isLoading: Bool
    let hasMoreBooks: Bool
    let favoritesViewModel: FavoritesViewModel
    let onBookSelected: (Book) -> Void
    let onLoadMore: () -> Void
    let onRefresh: () -> Void
    
    var body: some View {
        List {
            ForEach(books) { book in
                NavigationLink(destination: BookDetailView(book: book)) {
                    BookCellView(
                        book: book,
                        isFavorite: favoritesViewModel.isFavorite(bookId: book.workId)
                    ) { isFavorited in
                        if isFavorited {
                            // Convert Book to SavedBook and save
                            let savedBook = SavedBook(
                                id: book.workId,
                                title: book.title,
                                author: book.author,
                                coverURL: book.coverURL,
                                publishYear: book.firstPublishYear,
                                description: nil,
                                isSaved: true,
                                createdAt: Date()
                            )
                            favoritesViewModel.addFavorite(book: savedBook)
                        } else {
                            favoritesViewModel.removeFavorite(bookId: book.workId)
                        }
                    }
                }
                // Auto-load more when reaching the last few items
                .onAppear {
                    if book.id == books.last?.id && hasMoreBooks && !isLoading {
                        onLoadMore()
                    }
                }
            }
            
            if isLoading && !books.isEmpty {
                // Show shimmer loading for additional content
                ForEach(0..<3, id: \.self) { _ in
                    ShimmerRowView()
                }
            }
            
            // Remove the Load More button since we're implementing auto-loading
        }
        .refreshable {
            onRefresh()
        }
    }
}

struct ErrorMessageView: View {
    let message: String
    let onRetry: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundColor(.orange)
            
            Text("Error")
                .font(.title2)
                .bold()
            
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button("Retry") {
                onRetry()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct EmptyStateView: View {
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.largeTitle)
                .foregroundColor(.gray)
            
            Text(title)
                .font(.title2)
                .bold()
            
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct BookSearchView_Previews: PreviewProvider {
    static var previews: some View {
        BookSearchView()
    }
}
