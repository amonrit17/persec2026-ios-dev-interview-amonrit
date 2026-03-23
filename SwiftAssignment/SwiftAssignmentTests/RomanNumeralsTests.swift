//
//  RomanNumeralsTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class RomanNumeralsTests: XCTestCase {
    
    func test_fromInt_returnsRomanNumeral_whenValidNumberIsProvided() {
        XCTAssertEqual(RomanNumerals.fromInt(1989), "MCMLXXXIX")
        XCTAssertEqual(RomanNumerals.fromInt(2000), "MM")
        XCTAssertEqual(RomanNumerals.fromInt(68), "LXVIII")
        XCTAssertEqual(RomanNumerals.fromInt(109), "CIX")
    }
    
    func test_fromInt_returnsNil_whenNumberIsOutOfSupportedRange() {
        XCTAssertNil(RomanNumerals.fromInt(0))
        XCTAssertNil(RomanNumerals.fromInt(-1))
        XCTAssertNil(RomanNumerals.fromInt(4000))
    }
    
    func test_toInt_returnsInteger_whenValidRomanNumeralIsProvided() {
        XCTAssertEqual(RomanNumerals.toInt("MCMLXXXIX"), 1989)
        XCTAssertEqual(RomanNumerals.toInt("MM"), 2000)
        XCTAssertEqual(RomanNumerals.toInt("LXVIII"), 68)
        XCTAssertEqual(RomanNumerals.toInt("CIX"), 109)
    }
    
    func test_toInt_ignoresCase_whenRomanNumeralIsLowercased() {
        XCTAssertEqual(RomanNumerals.toInt("mcmlxxxix"), 1989)
        XCTAssertEqual(RomanNumerals.toInt("mm"), 2000)
    }
    
    func test_toInt_returnsNil_whenRomanNumeralIsEmpty() {
        XCTAssertNil(RomanNumerals.toInt(""))
    }
    
    func test_toInt_returnsNil_whenRomanNumeralContainsInvalidCharacter() {
        XCTAssertNil(RomanNumerals.toInt("ABC"))
        XCTAssertNil(RomanNumerals.toInt("MXA"))
    }
    
    func test_toInt_returnsNil_whenRomanNumeralFormatIsInvalid() {
        XCTAssertNil(RomanNumerals.toInt("IC"))
        XCTAssertNil(RomanNumerals.toInt("IIII"))
        XCTAssertNil(RomanNumerals.toInt("VV"))
        XCTAssertNil(RomanNumerals.toInt("XM"))
    }
    
    func test_conversion_roundTrip_returnsOriginalValue_whenInputIsValid() {
        let values = [1, 4, 9, 58, 944, 1989, 3999]
        
        for value in values {
            let roman = RomanNumerals.fromInt(value)
            XCTAssertEqual(RomanNumerals.toInt(roman ?? ""), value)
        }
    }
}
