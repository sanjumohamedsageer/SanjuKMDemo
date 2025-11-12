//
//  NetworkClientTests.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import XCTest
@testable import SanjuKMDemo

final class NetworkClientTests: XCTestCase {

    func testSuccessfulDecoding() throws {
        let json = """
        {
          "data": {
            "userHolding": [
              { "symbol": "AAPL", "quantity": 10, "ltp": 155.0, "avgPrice": 150.0, "close": 154.0 }
            ]
          }
        }
        """.data(using: .utf8)!

        let client = NetworkClient()
        let decoded = try JSONDecoder().decode(HoldingsResponse.self, from: json)
        XCTAssertEqual(decoded.data.userHolding.count, 1)
        XCTAssertEqual(decoded.data.userHolding.first?.symbol, "AAPL")
    }

    func testInvalidDecodingFails() {
        let badJson = """
        { "wrongKey": [] }
        """.data(using: .utf8)!

        XCTAssertThrowsError(try JSONDecoder().decode(HoldingsResponse.self, from: badJson))
    }
}


