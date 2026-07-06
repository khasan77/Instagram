//
//  UserSession.swift
//  Instagram
//
//  Created by Хасан Магомедов on 23.05.2026.
//
// такой тупой state holder 
import Foundation

final class UserSession {
    
    static let shared = UserSession()
    private init() {}

    private(set) var currentUid: String?
    private(set) var currentUser: User?

    func setSession(uid: String, user: User) {
        currentUid = uid
        currentUser = user
    }

    func clear() {
        currentUid = nil
        currentUser = nil
    }
}
