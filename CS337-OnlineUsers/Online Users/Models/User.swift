//
//  User.swift
//  Online Users
//
//  Created by Anna R. Pitera on 11/29/26.
//

import Foundation
import Firebase

struct User: Identifiable {
    let id: String
    var email: String
    var name: String
    var password: String
    var isOnline: Bool
    var town: String
    var state: String
    var lastLoggedIn: Date?
    
    init(id: String = "", email: String, name: String = "", password: String = "", isOnline: Bool = false, town: String = "", state: String = "", lastLoggedIn: Date? = nil) {
        self.id = id
        self.email = email
        self.name = name
        self.password = password
        self.isOnline = isOnline
        self.town = town
        self.state = state
        self.lastLoggedIn = lastLoggedIn
    }
    
    init?(snapshot: DataSnapshot) {
        guard
            let value = snapshot.value as? [String: Any],
            let email = value["email"] as? String,
            let name = value["name"] as? String,
            let town = value["town"] as? String,
            let state = value["state"] as? String
        else {
            return nil
        }
        
        self.id = snapshot.key
        self.email = email
        self.name = name
        self.password = ""
        self.isOnline = value["isOnline"] as? Bool ?? false
        self.town = town
        self.state = state
        
        if let milliseconds = value["lastLoggedIn"] as? Double {
            self.lastLoggedIn = Date(timeIntervalSince1970: milliseconds / 1000) // Firebase stores server timestamps as milliseconds since 1970 (aka Unix timestamp), so this has to be converted properly
        } else {
            self.lastLoggedIn = nil
        }
    }
    
    func toDictionary() -> [String: Any] {
        return [
            "email": email,
            "name": name,
            "isOnline": isOnline,
            "town": town,
            "state": state
        ]
    }
}
