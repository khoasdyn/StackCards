//
//  ContentView.swift
//  Test
//
//  Created by khoasdyn on 12/9/25.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = CardStackViewModel()
    
    var body: some View {
        ZStack {
            ForEach(Array(viewModel.cards.enumerated().reversed()), id: \.element.id) { index, card in
                CardView(cardContent: card.name)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .scaleEffect(1.0 - (Double(index) * 0.05))
                    .offset(y: Double(index) * 15)
                    .opacity(1.0 - (Double(index) * 0.15))
                    .onTapGesture {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            viewModel.moveCardToBottom(card)
                        }
                    }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
    }
}

// MARK: - Card View
struct CardView: View {
    let cardContent: String
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(.blue)
            
            Text(cardContent)
                .font(.title.monospacedDigit())
                .foregroundStyle(.white)
                .padding()
        }
    }
}

#Preview {
    ContentView()
}
