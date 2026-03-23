//
//  BracketValidatorTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class BracketValidatorTests: XCTestCase {
    
    func test_isValid_returnsTrue_whenSinglePairRoundBracket() {
        XCTAssertTrue(BracketValidator.isValid("()"))
    }
    
    func test_isValid_returnsTrue_whenSinglePairSquareBracket() {
        XCTAssertTrue(BracketValidator.isValid("[]"))
    }
    
    func test_isValid_returnsTrue_whenSinglePairCurlyBracket() {
        XCTAssertTrue(BracketValidator.isValid("{}"))
    }
    
    func test_isValid_returnsTrue_whenMultipleBalancedBrackets() {
        XCTAssertTrue(BracketValidator.isValid("()[]{}"))
    }
    
    func test_isValid_returnsTrue_whenNestedBalancedBrackets() {
        XCTAssertTrue(BracketValidator.isValid("([{}])"))
    }
    
    func test_isValid_returnsTrue_whenDeeplyNestedBalancedBrackets() {
        XCTAssertTrue(BracketValidator.isValid("(([[{{}}]]))"))
    }
    
    func test_isValid_returnsFalse_whenInputIsEmpty() {
        XCTAssertFalse(BracketValidator.isValid(""))
    }
    
    func test_isValid_returnsFalse_whenOnlyOneOpeningBracketExists() {
        XCTAssertFalse(BracketValidator.isValid("("))
        XCTAssertFalse(BracketValidator.isValid("["))
        XCTAssertFalse(BracketValidator.isValid("{"))
    }
    
    func test_isValid_returnsFalse_whenOnlyOneClosingBracketExists() {
        XCTAssertFalse(BracketValidator.isValid(")"))
        XCTAssertFalse(BracketValidator.isValid("]"))
        XCTAssertFalse(BracketValidator.isValid("}"))
    }
    
    func test_isValid_returnsFalse_whenBracketsAreNotClosed() {
        XCTAssertFalse(BracketValidator.isValid("(()"))
        XCTAssertFalse(BracketValidator.isValid("(["))
        XCTAssertFalse(BracketValidator.isValid("{{{"))
    }
    
    func test_isValid_returnsFalse_whenBracketsAreClosedWithoutOpening() {
        XCTAssertFalse(BracketValidator.isValid("())"))
        XCTAssertFalse(BracketValidator.isValid("])"))
        XCTAssertFalse(BracketValidator.isValid("}}"))
    }
    
    func test_isValid_returnsFalse_whenBracketTypesDoNotMatch() {
        XCTAssertFalse(BracketValidator.isValid("(]"))
        XCTAssertFalse(BracketValidator.isValid("[}"))
        XCTAssertFalse(BracketValidator.isValid("{)"))
    }
    
    func test_isValid_returnsFalse_whenBracketsAreCrossNested() {
        XCTAssertFalse(BracketValidator.isValid("([)]"))
        XCTAssertFalse(BracketValidator.isValid("{[}]"))
        XCTAssertFalse(BracketValidator.isValid("[(])"))
    }
    
    func test_isValid_returnsFalse_whenInputStartsWithClosingBracket() {
        XCTAssertFalse(BracketValidator.isValid(")("))
        XCTAssertFalse(BracketValidator.isValid("]["))
        XCTAssertFalse(BracketValidator.isValid("}{"))
    }
    
    func test_isValid_returnsFalse_whenInputContainsInvalidCharacter() {
        XCTAssertFalse(BracketValidator.isValid("(a)"))
        XCTAssertFalse(BracketValidator.isValid("[]1"))
        XCTAssertFalse(BracketValidator.isValid("{ }"))
        XCTAssertFalse(BracketValidator.isValid("abc"))
    }
    
    func test_isValid_returnsFalse_whenComplexInputIsInvalid() {
        XCTAssertFalse(BracketValidator.isValid("([{)"))
        XCTAssertFalse(BracketValidator.isValid("([]]"))
        XCTAssertFalse(BracketValidator.isValid("([[{}]]]"))
        XCTAssertFalse(BracketValidator.isValid("(]}])"))
    }
    
    func test_isValid_returnsTrue_whenComplexInputIsValid() {
        XCTAssertTrue(BracketValidator.isValid("{[()()]}"))
        XCTAssertTrue(BracketValidator.isValid("[({}){}([])]"))
    }
}
