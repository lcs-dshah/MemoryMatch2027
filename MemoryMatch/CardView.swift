//
//  CardView.swift
//  MemoryMatch
//
//  Draws one card: its back when it is face down, and its picture when it is face up.
//  When a card turns over, the whole card spins around its middle, like a real card.
//  You do not need to change this file, except to try the two TRY comments below.
//

import SwiftUI

struct CardView: View {

    // MARK: - Stored properties

    // The card to draw.
    let card: Card

    // How long a card takes to turn over, in seconds.
    // TRY: Change 0.4 to 1.5 to see each card turn slowly.
    let turnSeconds: Double = 0.4

    // MARK: - Computed properties

    // How far the card is turned, in degrees.
    // 0 means we are looking at the front, and 180 means it is turned over to show its back.
    var turnAngle: Double {
        if card.isFaceUp {
            return 0
        } else {
            return 180
        }
    }

    // The colour of the front of the card: pale green when the card is matched, white when it is not.
    var frontColor: Color {
        if card.isMatched {
            return Color(red: 0.78, green: 0.95, blue: 0.80)
        } else {
            return Color.white
        }
    }

    var body: some View {
        ZStack {
            if card.isFaceUp {

                // The front of the card.
                RoundedRectangle(cornerRadius: 14)
                    .fill(frontColor)

                Text(card.picture)
                    .font(.system(size: 44))
                    // On a small card, let the picture shrink to as little as a third of its size.
                    .minimumScaleFactor(0.3)
                    .padding(4)

                // A matched card also gets a green border.
                if card.isMatched {
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.green, lineWidth: 5)
                }

            } else {

                // The back of the card.
                // TRY: Change the two colours or the symbol on the back of every card.
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple, Color.pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Image(systemName: "sparkles")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(Color.white)
                    // The back is seen from behind, so turn it once more to stop it looking mirrored.
                    .rotation3DEffect(.degrees(180), axis: (x: 0.0, y: 1.0, z: 0.0))
            }
        }
        .aspectRatio(2.0 / 3.0, contentMode: .fit)
        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 3)
        // Turn the whole card around its up-and-down middle line.
        .rotation3DEffect(.degrees(turnAngle), axis: (x: 0.0, y: 1.0, z: 0.0))
        // When the card is turned over, the change takes turnSeconds seconds, so the card spins.
        .animation(.easeInOut(duration: turnSeconds), value: card.isFaceUp)
    }
}

#Preview {
    HStack {
        CardView(card: Card(picture: "🐼"))
        CardView(card: Card(picture: "🐼", isFaceUp: true))
        CardView(card: Card(picture: "🐼", isFaceUp: true, isMatched: true))
    }
    .padding()
}
