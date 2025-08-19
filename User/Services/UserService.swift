//
//  UserService.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import Foundation

protocol UserServiceType {
    func fetchUser() async throws -> [User]
}

struct UserService: UserServiceType {
    
    private let client: ApiClientType
    private let baseURL: String
    
    init(client: ApiClientType = ApiClient(),baseURL: String = "https://80284d59-17a6-457c-b0de-a64f3bbea956.mock.pstmn.io/users") {
               self.client = client
               self.baseURL = baseURL
    }
    
    func fetchUser() async throws -> [User] {
        guard let url = URL(string: baseURL) else {
          throw  ApiError.invalidURL
        }
    
        return try await client.get(url)
    }
}
