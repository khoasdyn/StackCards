//
//  CardStackViewModel.swift
//  Test
//
//  Created by khoasdyn on 13/9/25.
//

import SwiftUI

struct CardStackViewModel: CardStackManipulator {
    typealias Card = CardModel
    var cards: [Card]
    
    init() {
        // Custom data if needed
        let names: [String] = ["Paris", "Rome", "Madrid", "London", "Sydney"]
        let colors: [Color] = [.blue, .pink, .yellow, .green, .orange]
        
        // Create cards with unique colors
        self.cards = zip(CardModel.availableCities, CardModel.availableColors.shuffled()).map { name, color in
            CardModel(name: name, color: color)
        }
    }
}
