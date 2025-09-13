//
//  Book.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation

struct Book: Identifiable, Codable {
    let id: UUID
    let workId: String
    let title: String
    let authorName: [String]?
    let coverId: Int?
    let firstPublishYear: Int?
    let isbn: [String]?
    
    enum CodingKeys: String, CodingKey {
        case workId = "key"
        case title
        case authorName = "author_name"
        case coverId = "cover_i"
        case firstPublishYear = "first_publish_year"
        case isbn
    }
    
    // Custom initializer for creating Book instances in code
    init(workId: String, title: String, authorName: [String]?, coverId: Int?, firstPublishYear: Int?, isbn: [String]?) {
        self.id = UUID()
        self.workId = workId
        self.title = title
        self.authorName = authorName
        self.coverId = coverId
        self.firstPublishYear = firstPublishYear
        self.isbn = isbn
    }
    
    // Custom Codable implementation
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID() // Generate a new UUID for each decoded instance
        self.workId = try container.decode(String.self, forKey: .workId)
        self.title = try container.decode(String.self, forKey: .title)
        self.authorName = try container.decodeIfPresent([String].self, forKey: .authorName)
        self.coverId = try container.decodeIfPresent(Int.self, forKey: .coverId)
        self.firstPublishYear = try container.decodeIfPresent(Int.self, forKey: .firstPublishYear)
        self.isbn = try container.decodeIfPresent([String].self, forKey: .isbn)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(workId, forKey: .workId)
        try container.encode(title, forKey: .title)
        try container.encodeIfPresent(authorName, forKey: .authorName)
        try container.encodeIfPresent(coverId, forKey: .coverId)
        try container.encodeIfPresent(firstPublishYear, forKey: .firstPublishYear)
        try container.encodeIfPresent(isbn, forKey: .isbn)
    }
    
    var author: String {
        guard let authors = authorName, !authors.isEmpty else {
            return "Unknown Author"
        }
        return authors.joined(separator: ", ")
    }
    
    var coverURL: String? {
        guard let coverId = coverId else { return nil }
        return "https://covers.openlibrary.org/b/id/\(coverId)-M.jpg"
    }
    
    var displayYear: String {
        guard let year = firstPublishYear else {
            return "Unknown Year"
        }
        return String(year)
    }
}

struct BookSearchResponse: Codable {
    let docs: [Book]
    let numFound: Int
    let start: Int
    
    enum CodingKeys: String, CodingKey {
        case docs
        case numFound
        case start
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        // Try to decode docs, but handle potential errors gracefully
        do {
            docs = try container.decode([Book].self, forKey: .docs)
        } catch {
            docs = []
        }
        numFound = try container.decode(Int.self, forKey: .numFound)
        start = try container.decode(Int.self, forKey: .start)
    }
}
