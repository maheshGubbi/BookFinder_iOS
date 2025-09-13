//
//  FavoritesView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = FavoritesViewModel()
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                // Show shimmer loading when first loading
                ScrollView {
                    ForEach(0..<5, id: \.self) { _ in
                        ShimmerRowView()
                    }
                }
            } else if viewModel.errorMessage != nil {
                ErrorMessageView(message: viewModel.errorMessage ?? "An error occurred") {
                    viewModel.loadFavorites()
                }
            } else if viewModel.favorites.isEmpty {
                EmptyStateView(
                    title: "No Favorites",
                    message: "Save books to your favorites to see them here"
                )
            } else {
                List {
                    ForEach(viewModel.favorites, id: \.id) { book in
                        NavigationLink(destination: BookDetailViewFromSaved(book: book)) {
                            HStack {
                                AsyncImage(url: URL(string: book.coverURL ?? "")) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                } placeholder: {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.3))
                                }
                                .frame(width: 60, height: 80)
                                .clipped()
                                .cornerRadius(8)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(book.title)
                                        .font(.headline)
                                        .lineLimit(2)
                                    
                                    Text(book.author)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                    
                                    if let year = book.publishYear {
                                        Text("Published: \(year)")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                
                                Spacer()
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .onDelete(perform: deleteFavorites)
                }
                .refreshable {
                    viewModel.loadFavorites()
                }
            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            viewModel.loadFavorites()
        }
    }
    
    private func deleteFavorites(at offsets: IndexSet) {
        viewModel.deleteFavorites(at: offsets)
    }
}

// Helper view to convert SavedBook to Book for BookDetailView
struct BookDetailViewFromSaved: View {
    let book: SavedBook
    
    var body: some View {
        // Convert SavedBook to Book
        let convertedBook = Book(
            workId: book.id,
            title: book.title,
            authorName: [book.author],
            coverId: nil, // We don't have coverId in SavedBook
            firstPublishYear: book.publishYear,
            isbn: nil
        )
        
        return BookDetailView(book: convertedBook)
    }
}

struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            FavoritesView()
        }
    }
}
