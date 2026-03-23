//
//  DigitSorter.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum DigitSorter {
    
    static func sortDescending(_ number: Int) -> Int {
        precondition(number >= 0, "Input must be non-negative")
        
        let sortedDigits = digits(from: number).sorted(by: >)
        return integer(from: sortedDigits)
    }
    
    private static func digits(from number: Int) -> [Character] {
        Array(String(number))
    }
    
    private static func integer(from digits: [Character]) -> Int {
        Int(String(digits)) ?? 0
    }
    
    func sortDigitsDescending(_ number: Int) -> Int {
        DigitSorter.sortDescending(number)
    }
}
