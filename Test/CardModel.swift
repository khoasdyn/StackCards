//
//  CardModel.swift
//  Test
//
//  Created by khoasdyn on 13/9/25.
//

import SwiftUI

struct CardModel: Identifiable {
    let id = UUID()
    var name: String
    let color: Color
    
    // Single source of truth for available colors
    static let availableColors: [Color] = [
        .blue,
        .red,
        .green,
        .orange,
        .purple
    ]
    
    // Custom initializer that randomly picks a color
    init(name: String) {
        self.name = name
        self.color = Self.availableColors.randomElement() ?? .blue
    }
    
    // Allow specifying a color if needed
    init(name: String, color: Color) {
        self.name = name
        self.color = color
    }
}