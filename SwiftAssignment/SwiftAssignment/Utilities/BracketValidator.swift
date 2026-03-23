//
//  BracketValidator.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum BracketValidator {
    
    private static let matchingOpenBracketByCloseBracket: [Character: Character] = [
        ")": "(",
        "]": "[",
        "}": "{"
    ]
    
    static func isValid(_ text: String) -> Bool {
        guard !text.isEmpty else { return false }
        
        var stack: [Character] = []
        
        for character in text {
            if isOpeningBracket(character) {
                stack.append(character)
                continue
            }
            
            guard isClosingBracket(character) else {
                return false
            }
            
            guard let lastOpenedBracket = stack.popLast() else {
                return false
            }
            
            guard expectedOpeningBracket(for: character) == lastOpenedBracket else {
                return false
            }
        }
        
        return stack.isEmpty
    }
    
    private static func isOpeningBracket(_ character: Character) -> Bool {
        character == "(" || character == "[" || character == "{"
    }
    
    private static func isClosingBracket(_ character: Character) -> Bool {
        matchingOpenBracketByCloseBracket[character] != nil
    }
    
    private static func expectedOpeningBracket(for closingBracket: Character) -> Character? {
        matchingOpenBracketByCloseBracket[closingBracket]
    }
    
    func isValidBrackets(_ text: String) -> Bool {
        BracketValidator.isValid(text)
    }
}
