//
//  BookDetailModelTests.swift
//  BookFinderTests
//
//  Created by MaheshGubbi on 12/09/25.
//

import Testing
@testable import BookFinder

@Suite struct BookDetailModelTests {
    
    @Test func bookDetailInitialization() {
        let bookDetail = BookDetail(
            workId: "/works/OL123W",
            title: "Test Book",
            description: "Test description",
            firstPublishYear: 2020,
            subjects: ["Fiction", "Adventure"],
            subjectPlaces: ["New York", "London"],
            subjectPeople: ["John Doe", "Jane Smith"],
            subjectTimes: ["21st Century"]
        )
        
        #expect(bookDetail.workId == "/works/OL123W")
        #expect(bookDetail.title == "Test Book")
        #expect(bookDetail.description == "Test description")
        #expect(bookDetail.firstPublishYear == 2020)
        #expect(bookDetail.subjects == ["Fiction", "Adventure"])
        #expect(bookDetail.subjectPlaces == ["New York", "London"])
        #expect(bookDetail.subjectPeople == ["John Doe", "Jane Smith"])
        #expect(bookDetail.subjectTimes == ["21st Century"])
    }
    
    @Test func bookDetailWithNilValues() {
        let bookDetail = BookDetail(
            workId: "/works/OL123W",
            title: "Test Book",
            description: nil,
            firstPublishYear: nil,
            subjects: nil,
            subjectPlaces: nil,
            subjectPeople: nil,
            subjectTimes: nil
        )
        
        #expect(bookDetail.workId == "/works/OL123W")
        #expect(bookDetail.title == "Test Book")
        #expect(bookDetail.description == nil)
        #expect(bookDetail.firstPublishYear == nil)
        #expect(bookDetail.subjects == nil)
        #expect(bookDetail.subjectPlaces == nil)
        #expect(bookDetail.subjectPeople == nil)
        #expect(bookDetail.subjectTimes == nil)
    }
    
    @Test func bookDetailCodableEncodingDecoding() throws {
        // Arrange
        let originalBookDetail = BookDetail(
            workId: "/works/OL123W",
            title: "Test Book",
            description: "Test description",
            firstPublishYear: 2020,
            subjects: ["Fiction", "Adventure"],
            subjectPlaces: ["New York", "London"],
            subjectPeople: ["John Doe", "Jane Smith"],
            subjectTimes: ["21st Century"]
        )
        
        // Act - Encode
        let encoder = JSONEncoder()
        let data = try encoder.encode(originalBookDetail)
        
        // Act - Decode
        let decoder = JSONDecoder()
        let decodedBookDetail = try decoder.decode(BookDetail.self, from: data)
        
        // Assert
        #expect(decodedBookDetail.workId == originalBookDetail.workId)
        #expect(decodedBookDetail.title == originalBookDetail.title)
        #expect(decodedBookDetail.description == originalBookDetail.description)
        #expect(decodedBookDetail.firstPublishYear == originalBookDetail.firstPublishYear)
        #expect(decodedBookDetail.subjects == originalBookDetail.subjects)
        #expect(decodedBookDetail.subjectPlaces == originalBookDetail.subjectPlaces)
        #expect(decodedBookDetail.subjectPeople == originalBookDetail.subjectPeople)
        #expect(decodedBookDetail.subjectTimes == originalBookDetail.subjectTimes)
    }
}