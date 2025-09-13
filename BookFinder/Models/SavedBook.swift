//
//  SavedBook.swift
//  BookFinder
//
//  Created by MaheshGubbi on 12/09/25.
//

import Foundation

struct SavedBook: Identifiable, Codable {
    let id: String
    let title: String
    let author: String
    let coverURL: String?
    let publishYear: Int?
    let description: String?
    let isSaved: Bool
    let createdAt: Date
    
    init(from book: Book, isSaved: Bool = true) {
        self.id = book.workId
        self.title = book.title
        self.author = book.author
        self.coverURL = book.coverURL
        self.publishYear = book.firstPublishYear
        self.description = nil // Will be populated when detailed info is fetched
        self.isSaved = isSaved
        self.createdAt = Date()
    }
    
    init(id: String, title: String, author: String, coverURL: String?, publishYear: Int?, description: String?, isSaved: Bool, createdAt: Date) {
        self.id = id
        self.title = title
        self.author = author
        self.coverURL = coverURL
        self.publishYear = publishYear
        self.description = description
        self.isSaved = isSaved
        self.createdAt = createdAt
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case author
        case coverURL
        case publishYear
        case description
        case isSaved
        case createdAt
    }
    
    // Custom Codable implementation for Date
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        author = try container.decode(String.self, forKey: .author)
        coverURL = try container.decodeIfPresent(String.self, forKey: .coverURL)
        publishYear = try container.decodeIfPresent(Int.self, forKey: .publishYear)
        description = try container.decodeIfPresent(String.self, forKey: .description)
        isSaved = try container.decode(Bool.self, forKey: .isSaved)
        createdAt = try container.decode(Date.self, forKey: .createdAt)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
        try container.encode(author, forKey: .author)
        try container.encodeIfPresent(coverURL, forKey: .coverURL)
        try container.encodeIfPresent(publishYear, forKey: .publishYear)
        try container.encodeIfPresent(description, forKey: .description)
        try container.encode(isSaved, forKey: .isSaved)
        try container.encode(createdAt, forKey: .createdAt)
    }
}