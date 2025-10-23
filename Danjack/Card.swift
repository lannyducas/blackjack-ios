import Foundation

enum Suit: String, CaseIterable {
    case hearts = "❤️"
    case diamonds = "♦️"
    case spades = "♠️"
    case clubs = "♣️"
}

enum Rank: String, CaseIterable {
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    case ten = "10"
    case jack = "J"
    case queen = "Q"
    case king = "K"
    case ace = "A"
    
    var values: [Int] {
        switch self {
        case .two: return [2]
        case .three: return [3]
        case .four: return [4]
        case .five: return [5]
        case .six: return [6]
        case .seven: return [7]
        case .eight: return [8]
        case .nine: return [9]
        case .ten, .jack, .queen, .king: return [10]
        case .ace: return [1, 11]
        }
    }
}

struct Card: Identifiable {
    let id = UUID()
    let suit: Suit
    let rank: Rank
    // error on RawValue static member, fix is replace rank with Rank...look into later
    var description: String{
        return "\(rank.rawValue)\(suit.rawValue)"
    }
    
    var values: [Int] {
        return rank.values
    }
}


//  Card.swift
//  Danjack
//
//  Created by Danny Lucas on 10/22/25.
//

