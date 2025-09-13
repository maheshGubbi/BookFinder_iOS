//
//  NetworkService.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation
import Combine

protocol NetworkServiceProtocol {
    func searchBooks(query: String, page: Int) -> AnyPublisher<BookSearchResponse, Error>
    func fetchBookDetails(workId: String) -> AnyPublisher<BookDetail, Error>
}

final class NetworkService: NetworkServiceProtocol {
    private let networkManager: NetworkManaging
    
    init(networkManager: NetworkManaging = NetworkManager()) {
        self.networkManager = networkManager
    }
    
    func searchBooks(query: String, page: Int) -> AnyPublisher<BookSearchResponse, Error> {
        return networkManager.request(.searchBooks(query: query, page: page))
    }
    
    func fetchBookDetails(workId: String) -> AnyPublisher<BookDetail, Error> {
        return networkManager.request(.bookDetails(workId: workId))
    }
}
