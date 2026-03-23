//
//  DigitSorterTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class DigitSorterTests: XCTestCase {
    
    func test_sortDescending_returnsExpectedValue_whenExampleInputsAreProvided() {
        XCTAssertEqual(DigitSorter.sortDescending(3008), 8300)
        XCTAssertEqual(DigitSorter.sortDescending(1989), 9981)
        XCTAssertEqual(DigitSorter.sortDescending(2679), 9762)
        XCTAssertEqual(DigitSorter.sortDescending(9163), 9631)
    }
    
    func test_sortDescending_returnsSameValue_whenSingleDigitIsProvided() {
        XCTAssertEqual(DigitSorter.sortDescending(7), 7)
    }
    
    func test_sortDescending_returnsZero_whenInputIsZero() {
        XCTAssertEqual(DigitSorter.sortDescending(0), 0)
    }
    
    func test_sortDescending_keepsAllZeroDigitsInCorrectPositions() {
        XCTAssertEqual(DigitSorter.sortDescending(1000), 1000)
        XCTAssertEqual(DigitSorter.sortDescending(9090), 9900)
    }
    
    func test_sortDescending_handlesRepeatedDigitsCorrectly() {
        XCTAssertEqual(DigitSorter.sortDescending(2211), 2211)
        XCTAssertEqual(DigitSorter.sortDescending(1221), 2211)
    }
}
