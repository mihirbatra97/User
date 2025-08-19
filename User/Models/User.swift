//
//  User.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import Foundation

struct User: Identifiable, Equatable ,Codable, Hashable {
    var id: String
    var name: String
    var title: String
    
    enum CodingKeys: String, CodingKey {
        case id = "user_id"
        case name
        case title
    }
    
}
