//
//  OnlineViewModel.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//
import SwiftUI
import FirebaseDatabase
import Observation

@Observable
class OnlineViewModel {
    private let userManager = UserManager()
    
    var users: [User] = []
    var onlineUsers: [User] {
        users.filter { $0.isOnline } // filter for only the users who are online
    }
    
    func start() {
        userManager.observeUsers { [weak self] users in
            self?.users = users
        }
    }
    
    func stop() {
        userManager.stopObserving()
    }
}
