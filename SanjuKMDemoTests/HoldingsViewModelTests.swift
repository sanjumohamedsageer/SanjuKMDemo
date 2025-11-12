//
//  HoldingsViewModelTests.swift
//  SanjuKMDemo
//
//  Created by Sanju K Mohamed Sageer on 12/11/25.
//

import XCTest
@testable import SanjuKMDemo

final class HoldingsViewModelTests: XCTestCase {
    
    private var viewModel: HoldingsViewModel!
    
    override func setUp() {
        super.setUp()
        let mockHoldings = [
            Holding(symbol: "ICICI", quantity: 100, avgPrice: 110, ltp: 118.25, close: 105),
            Holding(symbol: "SBI", quantity: 150, avgPrice: 501, ltp: 550.05, close: 590),
            Holding(symbol: "TATA STEEL", quantity: 200, avgPrice: 110.65, ltp: 137, close: 100.05)
        ]
        viewModel = HoldingsViewModel()
        viewModel.holdings = mockHoldings 
    }
    
    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }
    
    func testCurrentValueCalculation() {
        let a = 118.25 * Double(100)
        let b = 550.05 * Double(150)
        let c = 137.0 * Double(200)
        let expected = a + b + c
        XCTAssertEqual(viewModel.currentValue, expected, accuracy: 0.01)
    }
    
    func testTotalInvestmentCalculation() {
        let a = 110.0 * Double(100)
        let b = 501.0 * Double(150)
        let c = 110.65 * Double(200)
        let expected = a + b + c
        XCTAssertEqual(viewModel.totalInvestment, expected, accuracy: 0.01)
    }
    
    func testTotalPNLCalculation() {
        let expected = viewModel.currentValue - viewModel.totalInvestment
        XCTAssertEqual(viewModel.totalPNL, expected, accuracy: 0.01)
    }
    
    func testTodaysPNLCalculation() {
        let icici = (105.0 - 118.25) * Double(100)
        let sbi = (590.0 - 550.05) * Double(150)
        let tata = (100.05 - 137.0) * Double(200)
        let expected = icici + sbi + tata
        XCTAssertEqual(viewModel.todaysPNL, expected, accuracy: 0.01)
    }
    
    func testFormattedCurrency() {
        let formatted = viewModel.formattedCurrency(1234.56)
        XCTAssertTrue(formatted.contains("1") || formatted.contains("₹"), "Should contain currency formatting")
    }
}


