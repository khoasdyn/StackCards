//
//  ContentView.swift
//  Test
//
//  Created by khoasdyn on 12/9/25.
//

import SwiftUI

struct CardModel: Identifiable {
    let id = UUID()
    var name: String
}

struct ContentView: View {
    @State private var sampleCards: [CardModel] = [CardModel(name: "Paris"), CardModel(name: "Tokyo"), CardModel(name: "New York"), CardModel(name: "Rome"), CardModel(name: "Berlin")]
    
    var body: some View {
        ZStack {
            ForEach(Array(sampleCards.enumerated().reversed()), id: \.element.id) { index, card in
                CardView(cardContent: card.name)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .scaleEffect(1.0 - (Double(index) * 0.05))
                    .offset(y: Double(index) * 15)
                    .opacity(1.0 - (Double(index) * 0.15))
                    .onTapGesture {
                        moveCardToBottom(card)
                    }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
    }
    
    func moveCardToBottom(_ card: CardModel) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            // Find the card's current position
            if let currentIndex = sampleCards.firstIndex(where: { $0.id == card.id }) {
                // Remove from current position
                let removedCard = sampleCards.remove(at: currentIndex)
                // Add to the end (which becomes bottom after reverse)
                sampleCards.append(removedCard)
            }
        }
    }
}

struct CardView: View {
    let cardContent: String
    
    var body: some View {
        //        Text("Card \(index)")
        //            .font(.title.monospacedDigit())
        //            .foregroundStyle(.white)
        //            .frame(maxWidth: .infinity, maxHeight: .infinity)
        //            .background(.blue, in: RoundedRectangle(cornerRadius: 24))
        //            .border(.red)
        
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(.blue)
            
            Text(cardContent)
                .font(.title.monospacedDigit())
                .foregroundStyle(.white)
                .padding()
            //                .border(.red)
        }
    }
}

#Preview {
    ContentView()
}
