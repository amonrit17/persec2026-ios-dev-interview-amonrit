//
//  TribonacciTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class TribonacciTests: XCTestCase {
    
    func test_generate_returnsExpectedValues_whenExamplesAreProvided() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [1, 3, 5], count: 5), [1, 3, 5, 9, 17])
        XCTAssertEqual(TribonacciGenerator.generate(seed: [2, 2, 2], count: 3), [2, 2, 2])
        XCTAssertEqual(TribonacciGenerator.generate(seed: [10, 10, 10], count: 4), [10, 10, 10, 30])
    }
    
    func test_generate_returnsEmptyArray_whenCountIsZero() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [1, 2, 3], count: 0), [])
    }
    
    func test_generate_returnsZeros_whenSeedIsEmpty() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [], count: 5), [0, 0, 0, 0, 0])
    }
    
    func test_generate_returnsPrefix_whenCountIsLessThanSeedCount() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [5, 2, 0], count: 2), [5, 2])
    }
    
    func test_generate_returnsSeed_whenCountEqualsSeedCount() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [5, 2, 0], count: 3), [5, 2, 0])
    }
    
    func test_generate_handlesSingleSeedValueCorrectly() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [1], count: 5), [1, 1, 2, 4, 7])
    }
    
    func test_generate_handlesTwoSeedValuesCorrectly() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [1, 2], count: 6), [1, 2, 3, 6, 11, 20])
    }
    
    func test_generate_handlesThreeSeedValuesCorrectly() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [5, 2, 0], count: 6), [5, 2, 0, 7, 9, 16])
    }
    
    func test_generate_handlesAllZeroSeedCorrectly() {
        XCTAssertEqual(TribonacciGenerator.generate(seed: [0, 0, 0], count: 6), [0, 0, 0, 0, 0, 0])
    }
}
