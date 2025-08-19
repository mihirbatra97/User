//
//  UserViewModel.swift
//  User
//
//  Created by Mihir Batra on 18/08/25.
//

import Foundation

@MainActor
final class UserViewModel: ObservableObject{
    
    enum State {
        case idle
        case loading
        case loaded([User])
        case failed(String)
    }
    
    
    @Published private(set) var state: State = .idle
    
    private let service: UserServiceType
    
    init(service: UserServiceType = UserService()){
        self.service = service
    }
    
    func load() async {
        // Don't set to loading if already loading
        if case .loading = state {
            return
        }
        
        state = .loading
        do {
            let people = try await service.fetchUser()
            state = .loaded(people)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
    
    func refresh() async{
        // Only refresh if we're not already loading
        if case .loading = state {
            return
        }
        await load()
    }
    
}
