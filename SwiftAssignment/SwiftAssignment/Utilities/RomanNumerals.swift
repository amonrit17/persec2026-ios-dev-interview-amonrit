//
//  RomanNumerals.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum RomanNumerals {
    
    private static let numeralTable: [(value: Int, symbol: String)] = [
        (1000, "M"),
        (900, "CM"),
        (500, "D"),
        (400, "CD"),
        (100, "C"),
        (90, "XC"),
        (50, "L"),
        (40, "XL"),
        (10, "X"),
        (9, "IX"),
        (5, "V"),
        (4, "IV"),
        (1, "I")
    ]
    
    private static let valueBySymbol: [Character: Int] = [
        "I": 1,
        "V": 5,
        "X": 10,
        "L": 50,
        "C": 100,
        "D": 500,
        "M": 1000
    ]
    
    static func fromInt(_ number: Int) -> String? {
        guard isSupported(number) else {
            return nil
        }
        
        var remainingNumber = number
        var result = ""
        
        for numeral in numeralTable {
            while remainingNumber >= numeral.value {
                result += numeral.symbol
                remainingNumber -= numeral.value
            }
        }
        
        return result
    }
    
    static func toInt(_ roman: String) -> Int? {
        guard !roman.isEmpty else {
            return nil
        }
        
        let normalizedRoman = roman.uppercased()
        let characters = Array(normalizedRoman)
        
        var total = 0
        var index = 0
        
        while index < characters.count {
            guard let currentValue = value(for: characters[index]) else {
                return nil
            }
            
            if index + 1 < characters.count,
               let nextValue = value(for: characters[index + 1]),
               currentValue < nextValue {
                total += nextValue - currentValue
                index += 2
            } else {
                total += currentValue
                index += 1
            }
        }
        
        guard fromInt(total) == normalizedRoman else {
            return nil
        }
        
        return total
    }
    
    private static func value(for character: Character) -> Int? {
        valueBySymbol[character]
    }
    
    private static func isSupported(_ number: Int) -> Bool {
        number > 0 && number < 4000
    }
    
    func intToRoman(_ number: Int) -> String? {
        RomanNumerals.fromInt(number)
    }
    
    func romanToInt(_ roman: String) -> Int? {
        RomanNumerals.toInt(roman)
    }
}
