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
            ForEach(0..<5) { idx in
                CardView(index: idx+1)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.blue, in: RoundedRectangle(cornerRadius: 24))
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
    }
}

struct CardView: View {
    let index: Int
    
    var body: some View {
        VStack {
            Text("\(index)")
                .font(.title.monospacedDigit())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    ContentView()
}
