//
//  tip_calculatorTests.swift
//  tip-calculatorTests
//
//  Created by Tiago de Souza Marques on 09/07/24.
//

import XCTest
@testable import tip_calculator

final class tip_calculatorTests: XCTestCase {
    func testToDouble_acceptsCommaAndDot() {
        XCTAssertEqual("12,50".toDouble(), 12.5)
        XCTAssertEqual("12.50".toDouble(), 12.5)
        XCTAssertEqual("240".toDouble(), 240)
    }

    func testToDouble_withInvalidText_returnsNil() {
        XCTAssertNil("".toDouble())
        XCTAssertNil("abc".toDouble())
    }
}
