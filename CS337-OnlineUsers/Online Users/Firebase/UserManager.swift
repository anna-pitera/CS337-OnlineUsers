//
//  UserManager.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import Foundation
import FirebaseDatabase

class UserManager {
    private let usersRef = Database.database().reference().child("users")
    private var handle: DatabaseHandle?
    
    func save(_ user: User) async throws {
        try await usersRef.child(user.id).setValue(user.toDictionary())
    }
    
    func find(id: String) async throws -> User? {
        let snapshot = try await usersRef.child(id).getData()
        return snapshot.exists() ? User(snapshot: snapshot) : nil
    }
    
    func setOnline(_ isOnline: Bool, for id: String) async throws {
        let ref = usersRef.child(id).child("isOnline")
        if isOnline {
            try await ref.onDisconnectSetValue(false)
        }
        try await ref.setValue(isOnline)
    }
    
    func markSignedIn(id: String) async throws {
        let ref = usersRef.child(id)
        try await ref.child("isOnline").onDisconnectSetValue(false)
        
        let updates: [String: Any] = [
            "isOnline": true,
            "lastLoggedIn": ServerValue.timestamp()
        ]
        
        try await ref.updateChildValues(updates)
    }
    
    func observeUsers(onChange: @escaping ([User]) -> Void) {
        stopObserving()
        handle = usersRef.observe(.value) { snapshot in
            let users = snapshot.children.compactMap { child -> User? in
                guard let childSnapshot = child as?
                        DataSnapshot else { return nil }
                return User(snapshot: childSnapshot)
            }
            onChange(users)
        }
    }
    
    func stopObserving() {
        if let handle {
            usersRef.removeObserver(withHandle: handle)
            self.handle = nil
        }
    }
}
