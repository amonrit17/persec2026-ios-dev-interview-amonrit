//
//  CodeSorter.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum CodeSorter {
    
    private struct ParsedCode {
        let original: String
        let prefix: String
        let number: Int
        let suffix: String
    }
    
    static func sort(_ items: [String]) -> [String] {
        items.sorted { left, right in
            let leftCode = parse(left)
            let rightCode = parse(right)
            
            if leftCode.prefix != rightCode.prefix {
                return leftCode.prefix < rightCode.prefix
            }
            
            if leftCode.number != rightCode.number {
                return leftCode.number < rightCode.number
            }
            
            if leftCode.suffix != rightCode.suffix {
                return leftCode.suffix < rightCode.suffix
            }
            
            return leftCode.original < rightCode.original
        }
    }
    
    private static func parse(_ value: String) -> ParsedCode {
        let characters = Array(value)
        var prefixEndIndex = 0
        
        while prefixEndIndex < characters.count, characters[prefixEndIndex].isLetter {
            prefixEndIndex += 1
        }
        
        var numberEndIndex = prefixEndIndex
        
        while numberEndIndex < characters.count, characters[numberEndIndex].isNumber {
            numberEndIndex += 1
        }
        
        let prefix = String(characters[..<prefixEndIndex])
        let numberString = String(characters[prefixEndIndex..<numberEndIndex])
        let suffix = String(characters[numberEndIndex...])
        
        return ParsedCode(
            original: value,
            prefix: prefix,
            number: Int(numberString) ?? 0,
            suffix: suffix
        )
    }
    
    func sortCodes(_ items: [String]) -> [String] {
        CodeSorter.sort(items)
    }
}
