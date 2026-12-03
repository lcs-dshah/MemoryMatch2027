//
//  Card.swift
//  MemoryMatch
//
//  A Card is one card on the table.
//  Each card remembers three things about itself.
//

import Foundation

struct Card {

    // MARK: - Stored properties

    // The picture on the front of the card.
    let picture: String

    // Is the front of the card showing right now?
    var isFaceUp: Bool = false

    // Has this card been matched with its partner?
    var isMatched: Bool = false
}
