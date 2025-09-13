//
//  NetworkError.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid server response"
        case .decodingError(let error):
            return "Decoding failed: \(error.localizedDescription)"
        }
    }
}
