//
//  SplitBillUseCaseTests.swift
//  tip-calculatorTests
//
//  Created by Tiago de Souza Marques on 14/12/26.
//

import XCTest
@testable import tip_calculator

final class SplitBillUseCaseTests: XCTestCase {
    
    var sut: SplitBillUseCase!
    
    override func setUp() {
        super.setUp()
        sut = SplitBillUseCase()
    }
    
    override func tearDown() {
        sut = nil
        super.tearDown()
    }
    
    func testSplitBill_withOnePerson_returnsFullAmount() {
        let result = sut.execute(totalBill: 100, numberOfPeople: 1)
        XCTAssertEqual(result, 100, accuracy: 0.01)
    }
    
    func testSplitBill_withTwoPeople_returnsSplitAmount() {
        let result = sut.execute(totalBill: 100, numberOfPeople: 2)
        XCTAssertEqual(result, 50, accuracy: 0.01)
    }
    
    func testSplitBill_withFivePeople_returnsSplitAmount() {
        let result = sut.execute(totalBill: 150, numberOfPeople: 5)
        XCTAssertEqual(result, 30, accuracy: 0.01)
    }
    
    func testSplitBill_withZeroPeople_returnsZero() {
        let result = sut.execute(totalBill: 100, numberOfPeople: 0)
        XCTAssertEqual(result, 0)
    }
    
    func testSplitBill_withDecimalResult_returnsCorrectValue() {
        let result = sut.execute(totalBill: 100, numberOfPeople: 3)
        XCTAssertEqual(result, 33.333, accuracy: 0.01)
    }
}
