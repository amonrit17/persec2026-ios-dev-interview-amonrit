//
//  Tribonacci.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum TribonacciGenerator {
    
    static func generate(seed: [Int], count: Int) -> [Int] {
        guard count > 0 else {
            return []
        }
        
        guard !seed.isEmpty else {
            return Array(repeating: 0, count: count)
        }
        
        if count <= seed.count {
            return Array(seed.prefix(count))
        }
        
        var sequence = seed
        
        while sequence.count < count {
            sequence.append(nextValue(from: sequence))
        }
        
        return sequence
    }
    
    private static func nextValue(from sequence: [Int]) -> Int {
        sequence.suffix(3).reduce(0, +)
    }
    
    func tribonacci(_ seed: [Int], _ count: Int) -> [Int] {
        TribonacciGenerator.generate(seed: seed, count: count)
    }
}
