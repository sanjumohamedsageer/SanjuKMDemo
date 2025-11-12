//
//  FallbackTests.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import XCTest
@testable import SanjuKMDemo

final class FallbackTests: XCTestCase {

    func testFallbackLoadsSuccessfully() throws {
        let bundle = Bundle(for: HoldingsViewModel.self)
        guard let url = bundle.url(forResource: "holdings_fallback", withExtension: "json") else {
            XCTFail("Missing fallback JSON in bundle")
            return
        }

        let data = try Data(contentsOf: url)
        let decoded = try JSONDecoder().decode(HoldingsResponse.self, from: data)
        XCTAssertFalse(decoded.data.userHolding.isEmpty)
    }
}


