//
//  ApiClient.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import Foundation

protocol ApiClientType{
    func get<T: Decodable>(_ url: URL) async throws -> T
}

struct ApiClient: ApiClientType{
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func get<T: Decodable>(_ url: URL) async throws -> T {
        let request = URLRequest(url: url)
        do {
            let(data, response) = try await session.data(for: request)
            guard let http = response as? HTTPURLResponse else {
                throw ApiError.requestFailed(nil)
            }
            guard(200..<300).contains(http.statusCode) else {
                throw ApiError.requestFailed(http.statusCode)
            }
            guard !data.isEmpty else { throw ApiError.EmptyData }
            do{
                return try JSONDecoder().decode(T.self , from: data)
            }catch{
                throw ApiError.decodingFailed(error)
            }
        }catch {
            throw ApiError.transport(error)
        }
    }
}
