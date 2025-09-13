//
//  BookDetailView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import SwiftUI

struct BookDetailView: View {
    let book: Book
    @StateObject private var viewModel = BookDetailViewModel()
    @State private var isAnimating = false
    @StateObject private var favoritesViewModel = FavoritesViewModel()
    @State private var showFullScreenImage = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 16) {
                // Book cover with rotation animation (only if there's an image)
                Button(action: {
                    showFullScreenImage = true
                }) {
                    AsyncImage(url: URL(string: book.coverURL ?? "")) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    } placeholder: {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                    }
                    .frame(height: 300)
                    .cornerRadius(12)
                    .rotation3DEffect(
                        .degrees(isAnimating ? 360 : 0),
                        axis: (x: 0, y: 1, z: 0)
                    )
                }
                .buttonStyle(PlainButtonStyle())
                .onAppear {
                    // Only animate if there's an actual cover image
                    if book.coverURL != nil && !book.coverURL!.isEmpty {
                        withAnimation(Animation.linear(duration: 3).repeatForever(autoreverses: false)) {
                            isAnimating.toggle()
                        }
                    }
                }
                .fullScreenCover(isPresented: $showFullScreenImage) {
                    FullScreenImageView(imageURL: book.coverURL ?? "", onClose: {
                        showFullScreenImage = false
                    })
                }
                
                // Book information
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(book.title)
                            .font(.title)
                            .bold()
                        
                        Spacer()
                        
                        Button(action: {
                            toggleFavorite()
                        }) {
                            Image(systemName: favoritesViewModel.isFavorite(bookId: book.workId) ? "heart.fill" : "heart")
                                .foregroundColor(favoritesViewModel.isFavorite(bookId: book.workId) ? .red : .primary)
                                .font(.title2)
                        }
                    }
                    
                    Text(book.author)
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    if let year = book.firstPublishYear {
                        Text("First published: \(year)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                // Description or loading indicator
                if viewModel.isLoading {
                    HStack {
                        Spacer()
                        ProgressView("Loading details...")
                        Spacer()
                    }
                    .padding()
                } else if let errorMessage = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                            .foregroundColor(.orange)
                        
                        Text("Error")
                            .font(.title2)
                            .bold()
                        
                        Text(errorMessage)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                        
                        Button("Retry") {
                            viewModel.loadBookDetails(workId: book.workId)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else if let detail = viewModel.bookDetail {
                    if let description = detail.description {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .font(.headline)
                            
                            Text(description)
                                .font(.body)
                        }
                        .padding()
                    }
                    
                    if let subjects = detail.subjects, !subjects.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Subjects")
                                .font(.headline)
                            
                            ForEach(subjects.prefix(10), id: \.self) { subject in
                                Text(subject)
                                    .padding(4)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(4)
                            }
                        }
                        .padding()
                    }
                } else {
                    // If we don't have details yet, try to load them
                    Text("No additional details available")
                        .foregroundColor(.secondary)
                        .padding()
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.loadBookDetails(workId: book.workId)
            favoritesViewModel.loadFavorites()
        }
    }
    
    private func toggleFavorite() {
        if favoritesViewModel.isFavorite(bookId: book.workId) {
            favoritesViewModel.removeFavorite(bookId: book.workId)
        } else {
            // Convert Book to SavedBook and save
            let savedBook = SavedBook(
                id: book.workId,
                title: book.title,
                author: book.author,
                coverURL: book.coverURL,
                publishYear: book.firstPublishYear,
                description: viewModel.bookDetail?.description,
                isSaved: true,
                createdAt: Date()
            )
            favoritesViewModel.addFavorite(book: savedBook)
        }
    }
}

// Full screen image view
struct FullScreenImageView: View {
    let imageURL: String
    let onClose: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
            }
            
            VStack {
                HStack {
                    Spacer()
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .font(.title2)
                            .padding()
                    }
                }
                Spacer()
            }
        }
    }
}

struct BookDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            BookDetailView(
                book: Book(
                    workId: "/works/OL468516W",
                    title: "The Great Gatsby",
                    authorName: ["F. Scott Fitzgerald"],
                    coverId: 8739161,
                    firstPublishYear: 1925,
                    isbn: ["9780743273565"]
                )
            )
        }
    }
}
