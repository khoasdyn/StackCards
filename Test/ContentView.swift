//
//  ContentView.swift
//  Test
//
//  Created by khoasdyn on 12/9/25.
//

import SwiftUI

struct CardData {
    let id: Int
    var index: String {
        return "Card \(String(id))"
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            ForEach((0..<5).reversed(), id: \.self) { idx in
                CardView(index: idx+1)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .scaleEffect(1.0 - (Double(idx) * 0.05))  // Card 1 is full size, Card 5 is smallest
                    .offset(y: Double(idx) * 15)  // Card 1 has no offset, Card 5 has most
                    .opacity(1.0 - (Double(idx) * 0.15))  // Card 1 = 1.0, Card 2 = 0.85, etc.
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
    }
}

struct CardView: View {
    let index: Int
    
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
            
            Text("Card \(index)")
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
