//
//  CodeSorterTests.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import XCTest
@testable import SwiftAssignment

final class CodeSorterTests: XCTestCase {
    
    func test_sort_returnsSortedValues_whenExampleOneIsProvided() {
        let result = CodeSorter.sort(["TH19", "SG20", "TH2"])
        XCTAssertEqual(result, ["SG20", "TH2", "TH19"])
    }
    
    func test_sort_returnsSortedValues_whenExampleTwoIsProvided() {
        let result = CodeSorter.sort(["TH10", "TH3Netflix", "TH1", "TH7"])
        XCTAssertEqual(result, ["TH1", "TH3Netflix", "TH7", "TH10"])
    }
    
    func test_sort_returnsEmptyArray_whenInputIsEmpty() {
        XCTAssertEqual(CodeSorter.sort([]), [])
    }
    
    func test_sort_sortsByPrefixBeforeNumber() {
        let result = CodeSorter.sort(["TH2", "SG1", "AA9"])
        XCTAssertEqual(result, ["AA9", "SG1", "TH2"])
    }
    
    func test_sort_sortsByNumber_whenPrefixIsSame() {
        let result = CodeSorter.sort(["TH20", "TH3", "TH10", "TH1"])
        XCTAssertEqual(result, ["TH1", "TH3", "TH10", "TH20"])
    }
    
    func test_sort_sortsBySuffix_whenPrefixAndNumberAreSame() {
        let result = CodeSorter.sort(["TH3Z", "TH3A", "TH3"])
        XCTAssertEqual(result, ["TH3", "TH3A", "TH3Z"])
    }
    
    func test_sort_usesOriginalValueAsFinalTieBreaker() {
        let result = CodeSorter.sort(["TH01", "TH1"])
        XCTAssertEqual(result, ["TH01", "TH1"])
    }
    
    func test_sort_treatsMissingNumberAsZero() {
        let result = CodeSorter.sort(["TH", "TH2", "TH1"])
        XCTAssertEqual(result, ["TH", "TH1", "TH2"])
    }
    
    func test_sort_handlesMixedSuffixValues() {
        let result = CodeSorter.sort(["TH3Netflix", "TH3Apple", "TH3"])
        XCTAssertEqual(result, ["TH3", "TH3Apple", "TH3Netflix"])
    }
}
