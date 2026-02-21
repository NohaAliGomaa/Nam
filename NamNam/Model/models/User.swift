//
//  User.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 20/02/2026.
//

import Foundation
import FirebaseFirestore

struct User: Codable, Identifiable {
    let id: String
    let email: String
    let displayName: String?
    let createdAt: Date
    
    init(id: String, email: String, displayName: String? = nil) {
        self.id = id
        self.email = email
        self.displayName = displayName
        self.createdAt = Date()
    }
}
