//
//  Holding.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import Foundation

struct Holding: Codable, Equatable {
    let symbol: String
    let quantity: Double
    let avgPrice: Double
    let ltp: Double
    let close: Double
    
    enum CodingKeys: String, CodingKey {
        case symbol, quantity, avgPrice, ltp, close
    }
}

struct HoldingsResponse: Codable {
    let data: HoldingsData
}

struct HoldingsData: Codable {
    let userHolding: [Holding]
}
