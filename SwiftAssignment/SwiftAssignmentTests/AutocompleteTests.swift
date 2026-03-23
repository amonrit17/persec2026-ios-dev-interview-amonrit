//
//  AutocompleteTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class AutocompleteTests: XCTestCase {
    
    func test_suggest_returnsExampleResult_whenValidInputIsProvided() {
        let result = Autocomplete.suggest(
            search: "th",
            items: ["Mother", "Think", "Worthy", "Apple", "Android"],
            maxResult: 2
        )
        
        XCTAssertEqual(result, ["Think", "Mother"])
    }
    
    func test_suggest_returnsEmptyArray_whenSearchIsEmpty() {
        let result = Autocomplete.suggest(search: "", items: ["Mother", "Think"], maxResult: 3)
        XCTAssertEqual(result, [])
    }
    
    func test_suggest_returnsEmptyArray_whenMaxResultIsZero() {
        let result = Autocomplete.suggest(search: "th", items: ["Mother", "Think"], maxResult: 0)
        XCTAssertEqual(result, [])
    }
    
    func test_suggest_returnsEmptyArray_whenNoMatchExists() {
        let result = Autocomplete.suggest(search: "zz", items: ["Mother", "Think", "Worthy"], maxResult: 5)
        XCTAssertEqual(result, [])
    }
    
    func test_suggest_ignoresCase_whenMatchingItems() {
        let result = Autocomplete.suggest(search: "TH", items: ["Mother", "Think", "Worthy"], maxResult: 3)
        XCTAssertEqual(result, ["Think", "Mother", "Worthy"])
    }
    
    func test_suggest_prioritizesPrefixMatches_beforeMiddleAndSuffixMatches() {
        let result = Autocomplete.suggest(search: "an", items: ["Banana", "Android", "Woman", "Angle"], maxResult: 10)
        XCTAssertEqual(result, ["Android", "Angle", "Banana", "Woman"])
    }
    
    func test_suggest_returnsOnlyUpToMaxResult() {
        let result = Autocomplete.suggest(search: "th", items: ["Think", "Mother", "Worthy"], maxResult: 1)
        XCTAssertEqual(result, ["Think"])
    }
    
    func test_suggest_preservesOriginalOrder_whenPriorityAndMatchIndexAreEqual() {
        let result = Autocomplete.suggest(search: "ab", items: ["XabY", "ZabW"], maxResult: 10)
        XCTAssertEqual(result, ["XabY", "ZabW"])
    }
    
    func test_suggest_handlesSuffixMatchesCorrectly() {
        let result = Autocomplete.suggest(search: "app", items: ["Apple", "HappyApp", "SnapApp"], maxResult: 10)
        XCTAssertEqual(result, ["Apple", "HappyApp", "SnapApp"])
    }
}
