//
//  CardStackManipulator.swift
//  Test
//
//  Protocol for managing card stack operations
//

import SwiftUI

protocol CardStackManipulator {
    associatedtype Card: Identifiable
    var cards: [Card] { get set }
    
    mutating func moveCardToBottom(_ card: Card)
    mutating func moveCardToTop(_ card: Card)
    mutating func shuffleCards()
}

// MARK: - Default Implementations
extension CardStackManipulator {
    mutating func moveCardToBottom(_ card: Card) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            if let currentIndex = cards.firstIndex(where: { $0.id == card.id }) {
                let removedCard = cards.remove(at: currentIndex)
                cards.append(removedCard)
            }
        }
    }
    
    mutating func moveCardToTop(_ card: Card) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            if let currentIndex = cards.firstIndex(where: { $0.id == card.id }) {
                let removedCard = cards.remove(at: currentIndex)
                cards.insert(removedCard, at: 0)
            }
        }
    }
    
    mutating func shuffleCards() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            cards.shuffle()
        }
    }
}
