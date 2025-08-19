//
//  ApiError.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import Foundation

enum ApiError: LocalizedError {
    case invalidURL
    case requestFailed(Int?)
    case decodingFailed(Error)
    case transport(Error)
    case EmptyData
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .requestFailed(let statusCode):
            return "Request failed with status code: \(statusCode ?? 0)"
        case .decodingFailed(let error):
            return "Decoding failed: \(error.localizedDescription)"
        case .transport(let error):
            return "Transport error: \(error.localizedDescription)"
        case .EmptyData:
            return "Empty Data"
        }
    }
    
}
