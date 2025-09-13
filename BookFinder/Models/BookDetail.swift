//
//  BookDetail.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation

struct BookDetail: Codable {
    let workId: String
    let title: String
    let description: String?
    let firstPublishYear: Int?
    let subjects: [String]?
    let subjectPlaces: [String]?
    let subjectPeople: [String]?
    let subjectTimes: [String]?
    
    enum CodingKeys: String, CodingKey {
        case workId = "key"
        case title
        case description
        case firstPublishYear = "first_publish_year"
        case subjects
        case subjectPlaces = "subject_places"
        case subjectPeople = "subject_people"
        case subjectTimes = "subject_times"
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        workId = try container.decode(String.self, forKey: .workId)
        title = try container.decode(String.self, forKey: .title)
        
        // Handle description which might be a string or an object
        if let stringValue = try? container.decode(String.self, forKey: .description) {
            description = stringValue
        } else if let dictValue = try? container.decode([String: String].self, forKey: .description) {
            // If it's a dictionary, take the first value or create a string representation
            description = dictValue.values.first ?? String(describing: dictValue)
        } else {
            // If we can't decode it as either, set to nil
            description = nil
        }
        
        firstPublishYear = try container.decodeIfPresent(Int.self, forKey: .firstPublishYear)
        subjects = try container.decodeIfPresent([String].self, forKey: .subjects)
        subjectPlaces = try container.decodeIfPresent([String].self, forKey: .subjectPlaces)
        subjectPeople = try container.decodeIfPresent([String].self, forKey: .subjectPeople)
        subjectTimes = try container.decodeIfPresent([String].self, forKey: .subjectTimes)
    }
}
