//
//  CardStackViewModel.swift
//  Test
//
//  Created by khoasdyn on 13/9/25.
//

import SwiftUI

struct CardStackViewModel: CardStackManipulator {
    typealias Card = CardModel
    var cards: [Card] = [CardModel(name: "Paris"), CardModel(name: "Tokyo"), CardModel(name: "New York"), CardModel(name: "Rome"), CardModel(name: "Berlin")]
}
