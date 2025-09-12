//
//  ContentView.swift
//  Test
//
//  Created by khoasdyn on 12/9/25.
//

import SwiftUI

struct CardModel {
    let id: Int
    var index: String {
        return "Card \(String(id))"
    }
    var name: String
}

struct ContentView: View {
    @State private var sampleCards: [CardModel] = [CardModel(id: 1, name: "Paris"), CardModel(id: 2, name: "Tokyo"), CardModel(id: 3, name: "New York"), CardModel(id: 4, name: "Rome"), CardModel(id: 5, name: "Berlin")]
    
    var body: some View {
        ZStack {
            ForEach(0..<sampleCards.count, id: \.self) { idx in
                let reversedIndex = sampleCards.count - 1 - idx
                let card = sampleCards[idx]
                
                CardView(cardContent: card.name)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .scaleEffect(1.0 - (Double(reversedIndex) * 0.05))  // Card 1 is full size, Card 5 is smallest
                    .offset(y: Double(reversedIndex) * 15)  // Card 1 has no offset, Card 5 has most
                    .opacity(1.0 - (Double(reversedIndex) * 0.15))  // Card 1 = 1.0, Card 2 = 0.85, etc.
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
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
        .onTapGesture {
            // Move this card to the bottom
        }
    }
}

#Preview {
    ContentView()
}
