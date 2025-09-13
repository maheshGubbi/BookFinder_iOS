//
//  BookModelTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 10/09/25.
//

import Testing
@testable import BookFinder

@Suite struct BookModelTests {
    
    @Test func bookInitialization() {
        let book = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        
        #expect(book.workId == "/works/OL123W")
        #expect(book.title == "Test Book")
        #expect(book.authorName == ["Test Author"])
        #expect(book.coverId == 123456)
        #expect(book.firstPublishYear == 2020)
        #expect(book.isbn == ["123456789"])
    }
    
    @Test func bookAuthorComputedProperty() {
        // Test with single author
        let book1 = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        #expect(book1.author == "Test Author")
        
        // Test with multiple authors
        let book2 = Book(
            workId: "/works/OL124W",
            title: "Test Book 2",
            authorName: ["Author One", "Author Two"],
            coverId: 123457,
            firstPublishYear: 2021,
            isbn: ["987654321"]
        )
        #expect(book2.author == "Author One, Author Two")
        
        // Test with no authors
        let book3 = Book(
            workId: "/works/OL125W",
            title: "Test Book 3",
            authorName: nil,
            coverId: 123458,
            firstPublishYear: 2022,
            isbn: ["456789123"]
        )
        #expect(book3.author == "Unknown Author")
    }
    
    @Test func bookCoverURLComputedProperty() {
        // Test with cover ID
        let book1 = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        #expect(book1.coverURL == "https://covers.openlibrary.org/b/id/123456-M.jpg")
        
        // Test without cover ID
        let book2 = Book(
            workId: "/works/OL124W",
            title: "Test Book 2",
            authorName: ["Test Author"],
            coverId: nil,
            firstPublishYear: 2021,
            isbn: ["987654321"]
        )
        #expect(book2.coverURL == nil)
    }
    
    @Test func bookDisplayYearComputedProperty() {
        // Test with publish year
        let book1 = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        #expect(book1.displayYear == "2020")
        
        // Test without publish year
        let book2 = Book(
            workId: "/works/OL124W",
            title: "Test Book 2",
            authorName: ["Test Author"],
            coverId: 123457,
            firstPublishYear: nil,
            isbn: ["987654321"]
        )
        #expect(book2.displayYear == "Unknown Year")
    }
    
    @Test func savedBookInitialization() {
        let book = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        
        let savedBook = SavedBook(from: book)
        
        #expect(savedBook.id == book.workId)
        #expect(savedBook.title == book.title)
        #expect(savedBook.author == book.author)
        #expect(savedBook.coverURL == book.coverURL)
        #expect(savedBook.publishYear == book.firstPublishYear)
        #expect(savedBook.isSaved == true)
        #expect(savedBook.description == nil)
    }
    
    @Test func bookCodableEncodingDecoding() throws {
        // Arrange
        let originalBook = Book(
            workId: "/works/OL123W",
            title: "Test Book",
            authorName: ["Test Author"],
            coverId: 123456,
            firstPublishYear: 2020,
            isbn: ["123456789"]
        )
        
        // Act - Encode
        let encoder = JSONEncoder()
        let data = try encoder.encode(originalBook)
        
        // Act - Decode
        let decoder = JSONDecoder()
        let decodedBook = try decoder.decode(Book.self, from: data)
        
        // Assert
        #expect(decodedBook.workId == originalBook.workId)
        #expect(decodedBook.title == originalBook.title)
        #expect(decodedBook.authorName == originalBook.authorName)
        #expect(decodedBook.coverId == originalBook.coverId)
        #expect(decodedBook.firstPublishYear == originalBook.firstPublishYear)
        #expect(decodedBook.isbn == originalBook.isbn)
    }
    
    @Test func savedBookCodableEncodingDecoding() throws {
        // Arrange
        let originalSavedBook = SavedBook(
            id: "/works/OL123W",
            title: "Test Book",
            author: "Test Author",
            coverURL: "https://example.com/cover.jpg",
            publishYear: 2020,
            description: "Test description",
            isSaved: true,
            createdAt: Date()
        )
        
        // Act - Encode
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(originalSavedBook)
        
        // Act - Decode
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let decodedSavedBook = try decoder.decode(SavedBook.self, from: data)
        
        // Assert
        #expect(decodedSavedBook.id == originalSavedBook.id)
        #expect(decodedSavedBook.title == originalSavedBook.title)
        #expect(decodedSavedBook.author == originalSavedBook.author)
        #expect(decodedSavedBook.coverURL == originalSavedBook.coverURL)
        #expect(decodedSavedBook.publishYear == originalSavedBook.publishYear)
        #expect(decodedSavedBook.description == originalSavedBook.description)
        #expect(decodedSavedBook.isSaved == originalSavedBook.isSaved)
    }
    
    @Test func bookSearchResponseCodable() throws {
        // Arrange
        let books = [
            Book(
                workId: "/works/OL123W",
                title: "Test Book 1",
                authorName: ["Test Author 1"],
                coverId: 123456,
                firstPublishYear: 2020,
                isbn: ["123456789"]
            ),
            Book(
                workId: "/works/OL124W",
                title: "Test Book 2",
                authorName: ["Test Author 2"],
                coverId: 123457,
                firstPublishYear: 2021,
                isbn: ["987654321"]
            )
        ]
        
        let originalResponse = BookSearchResponse(
            docs: books,
            numFound: 10,
            start: 0
        )
        
        // Act - Encode
        let encoder = JSONEncoder()
        let data = try encoder.encode(originalResponse)
        
        // Act - Decode
        let decoder = JSONDecoder()
        let decodedResponse = try decoder.decode(BookSearchResponse.self, from: data)
        
        // Assert
        #expect(decodedResponse.docs.count == originalResponse.docs.count)
        #expect(decodedResponse.numFound == originalResponse.numFound)
        #expect(decodedResponse.start == originalResponse.start)
        #expect(decodedResponse.docs.first?.title == originalResponse.docs.first?.title)
    }
}