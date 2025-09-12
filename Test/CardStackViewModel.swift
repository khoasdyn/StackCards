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
        let names = ["Paris", "Tokyo", "New York", "Rome", "Berlin"]
        
        // Use the colors from CardModel (single source of truth)
        let shuffledColors = CardModel.availableColors.shuffled()
        
        // Create cards with unique colors
        self.cards = zip(names, shuffledColors).map { name, color in
            CardModel(name: name, color: color)
        }
    }
}