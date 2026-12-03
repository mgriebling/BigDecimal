//
//  TestHashable.swift
//  BigDecimalTests
//

import XCTest
@testable import BigDecimal

class TestHashable: XCTestCase {

    /// Values that compare equal must hash equally.
    func testEqualValuesHashEqually() {
        let pairs = [("1.0", "1.00"), ("100", "1E+2"), ("0", "0.000"), ("0E+5", "0"),
                     ("-2.50", "-2.5"), ("123.4500", "123.45"), ("Infinity", "inf")]
        for (a, b) in pairs {
            let x = BigDecimal(a), y = BigDecimal(b)
            XCTAssertEqual(x, y, "\(a) == \(b)")
            XCTAssertEqual(x.hashValue, y.hashValue, "hash of \(a) == hash of \(b)")
        }
    }

    func testSetAndDictionaryLookup() {
        XCTAssertEqual(Set([BigDecimal("1.0"), BigDecimal("1.00"), BigDecimal("1")]).count, 1)
        let dict = [BigDecimal("2.50"): "x"]
        XCTAssertEqual(dict[BigDecimal("2.5")], "x")
    }

    func testDifferentValuesAreDistinct() {
        XCTAssertEqual(Set([BigDecimal("1"), BigDecimal("10"), BigDecimal("0.1"), BigDecimal("-1")]).count, 4)
    }
}
