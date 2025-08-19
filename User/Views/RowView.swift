//
//  RowView.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import SwiftUI

struct RowView: View {
    var user: User
    
    var body: some View {
        HStack(spacing:12){
            Circle()
                .fill(.blue)
                .frame(width: 44, height: 44)
                .overlay(Text(initials).font(.headline).foregroundColor(.white))
            
            VStack(alignment: .leading, spacing: 4){
                Text(user.name)
                    .font(.headline)
                Text(user.title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 6)
    }
    
    private var initials: String {
        return String(user.name.split(separator: " ").first ?? "")  
            .prefix(1)
            .uppercased()
    }

}

#Preview {
    RowView(user: User.init(id:"" ,name: "John Doe", title:"Good Boy"))
}
    
