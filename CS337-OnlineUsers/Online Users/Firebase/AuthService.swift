//
//  AuthService.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import Foundation
import FirebaseAuth

@Observable
class AuthService {
    static let shared = AuthService()
    
    var isSignedIn = false
    var currentUser: User?
    
    private var userManager = UserManager()
    
    private init() {}
    
    // when a logged-in user's session is disrupted, this function makes it so that Firebase remembers the login but doesn't reset it as an entirely new login time
    // so basically it sets the user as online without actually updating lastLoggedIn
    @MainActor
    func restoreSession() async {
        guard let firebaseUser = Auth.auth().currentUser else { return }
        do {
            if var user = try await userManager.find(id: firebaseUser.uid) {
                try await userManager.setOnline(true, for: user.id)
                user.isOnline = true
                currentUser = user
                isSignedIn = true
            }
        } catch {
            print("Error: \(error)")
        }
    }
    
    @MainActor
    func register(name: String, email: String, password: String, town: String, state: String) async throws {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        
        let newUser = User(id: result.user.uid, email: email, name: name, password: password, isOnline: true, town: town, state: state)
        try await userManager.save(newUser)
        try await userManager.markSignedIn(id: newUser.id)
        
        var user = try await userManager.find(id : newUser.id) ?? newUser
        user.password = "" // effectively void out the password once registration is already complete - the password doesn't need to be sent to the actual realtime database
        currentUser = user
        isSignedIn = true
    }
    
    @MainActor
    func signIn(email: String, password: String) async throws {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        
        try await userManager.markSignedIn(id: result.user.uid)
        
        guard let user = try await userManager.find(id: result.user.uid) else { return }
        currentUser = user
        isSignedIn = true
    }
    
    @MainActor
    func signOut() async throws {
        if var user = currentUser {
            try await userManager.setOnline(false, for: user.id)
        }
        
        try Auth.auth().signOut()
        currentUser = nil
        isSignedIn = false
    }
    
    func forgotPassword(email: String) {
        Auth.auth().sendPasswordReset(withEmail: email)
    }
}
