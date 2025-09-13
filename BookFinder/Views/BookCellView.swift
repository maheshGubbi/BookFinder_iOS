//
//  BookCellView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import SwiftUI

struct BookCellView: View {
    let book: Book
    let isFavorite: Bool
    let onFavoriteToggled: (Bool) -> Void
    
    var body: some View {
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
                
                Text(book.displayYear)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                onFavoriteToggled(!isFavorite)
            }) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(isFavorite ? .red : .gray)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 4)
    }
}

struct BookCellView_Previews: PreviewProvider {
    static var previews: some View {
        BookCellView(
            book: Book(
                workId: "/works/OL468516W",
                title: "The Great Gatsby",
                authorName: ["F. Scott Fitzgerald"],
                coverId: 8739161,
                firstPublishYear: 1925,
                isbn: ["9780743273565"]
            ),
            isFavorite: false
        ) { _ in }
        .previewLayout(.sizeThatFits)
        .padding()
    }
}
