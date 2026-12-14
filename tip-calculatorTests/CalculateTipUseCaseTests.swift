//
//  CalculateTipUseCaseTests.swift
//  tip-calculatorTests
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import XCTest
@testable import tip_calculator

final class CalculateTipUseCaseTests: XCTestCase {
    
    var sut: CalculateTipUseCase!
    
    override func setUp() {
        super.setUp()
        sut = CalculateTipUseCase()
    }
    
    override func tearDown() {
        sut = nil
        super.tearDown()
    }
    
    func testCalculateTip_withNone_returnsZero() {
        let result = sut.execute(bill: 100, tip: .none)
        XCTAssertEqual(result, 0)
    }
    
    func testCalculateTip_withTenPercent_returnsCorrectValue() {
        let result = sut.execute(bill: 100, tip: .tenPercent)
        XCTAssertEqual(result, 10, accuracy: 0.01)
    }
    
    func testCalculateTip_withFifteenPercent_returnsCorrectValue() {
        let result = sut.execute(bill: 100, tip: .fifteenPercent)
        XCTAssertEqual(result, 15, accuracy: 0.01)
    }
    
    func testCalculateTip_withTwentyPercent_returnsCorrectValue() {
        let result = sut.execute(bill: 100, tip: .twentyPercent)
        XCTAssertEqual(result, 20, accuracy: 0.01)
    }
    
    func testCalculateTip_withCustomValue_returnsCorrectValue() {
        let result = sut.execute(bill: 100, tip: .custom(value: 25))
        XCTAssertEqual(result, 25, accuracy: 0.01)
    }
    
    func testCalculateTip_withZeroBill_returnsZero() {
        let result = sut.execute(bill: 0, tip: .tenPercent)
        XCTAssertEqual(result, 0)
    }
    
    func testCalculateTip_withDecimalBill_returnsCorrectValue() {
        let result = sut.execute(bill: 123.45, tip: .fifteenPercent)
        XCTAssertEqual(result, 18.5175, accuracy: 0.01)
    }
}
