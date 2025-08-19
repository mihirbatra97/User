//
//  UserMainView.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import SwiftUI

struct UserMainView: View {
    
    @StateObject private var vm = UserViewModel()
    
    var body: some View {
        NavigationStack{
            content
                .navigationTitle("Users")
                .task{
                    if case .idle = vm.state{
                        await vm.load()
                    }
                }
                .refreshable {
                    await vm.refresh()
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch vm.state {
        case .loading ,.idle:
            ProgressView(
                "Loading..."
            ).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            
        case .failed(let message):
            VStack(spacing: 12){
                Text("Something Went Wrong")
                    .font(.headline)
                    .foregroundColor(.red)
                Text(message)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                Button("Retry"){
                    Task { await vm.load() }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            
        case .loaded(let users):
            if users.isEmpty{
                ContentUnavailableView("No people found", systemImage: "person.3")
            }
            else{
                List(users){ user in
                    NavigationLink(value: user) {
                        RowView(user: user)
                    }
                }.navigationDestination(for: User.self){ user in
                    UserDetailView(user: user)
                }
            }
        }
    }
}

#Preview {
    UserMainView()
}

