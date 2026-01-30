//
//  Profile.swift
//  IVOSwiftUIDesignPattern
//
//  Created by Naleen Dissanayake on 2026/01/29.
//

import Foundation

struct Profile: Identifiable {
    var id = UUID().uuidString
    var createdAt: Date
    var name: String
    
    init(createdAt: Date? = nil, name: String? = nil) {
        self.createdAt = createdAt ?? Date()
        self.name = name ?? "Anonymous"
    }
}
