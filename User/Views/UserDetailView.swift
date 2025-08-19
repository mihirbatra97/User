//
//  UserDetailView.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import SwiftUI


struct UserDetailView : View {
    let user: User
    
    var body: some View {
        List{
            Section("Basic Info"){
                LabeledContent("Name", value: user.name)
                LabeledContent("Title", value: user.title)
                LabeledContent("ID", value: user.title)
            }
        }
        .navigationTitle(user.name)
    }
}


#Preview {
    UserDetailView(user: User.init(id:"" ,name: "John Doe", title:"Good Boy"))
}
