//
//  Endpoint.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation

enum Endpoint {
    case searchBooks(query: String, page: Int)
    case bookDetails(workId: String)
    
    private var baseURL: String { "https://openlibrary.org" }
    
    var urlRequest: URLRequest? {
        switch self {
        case .searchBooks(let query, let page):
            let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
            let urlString = "\(baseURL)/search.json?title=\(encodedQuery)&limit=20&page=\(page)"
            guard let url = URL(string: urlString) else { return nil }
            return URLRequest(url: url)
            
        case .bookDetails(let workId):
            let cleanId = workId.hasPrefix("/") ? String(workId.dropFirst()) : workId
            let urlString = "\(baseURL)/\(cleanId).json"
            guard let url = URL(string: urlString) else { return nil }
            return URLRequest(url: url)
        }
    }
}
