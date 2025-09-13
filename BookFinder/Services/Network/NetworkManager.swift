//
//  NetworkManager.swift
//  BookFinder
//
//  Created by MaheshGubbi on 11/09/25.
//

import Foundation
import Combine

protocol NetworkManaging {
    func request<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, Error>
}

final class NetworkManager: NetworkManaging {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T: Decodable>(_ endpoint: Endpoint) -> AnyPublisher<T, Error> {
        guard let urlRequest = endpoint.urlRequest else {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        return session
            .dataTaskPublisher(for: urlRequest)
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { error in
                if let decodingError = error as? DecodingError {
                    return NetworkError.decodingError(decodingError)
                }
                return error
            }
            .eraseToAnyPublisher()
    }
}
