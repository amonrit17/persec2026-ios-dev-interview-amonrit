//
//  Autocomplete.swift
//  SwiftAssignment
//
//  Created by อมรฤทธิ์ ตั้งฤดี on 23/3/2569 BE.
//

import Foundation

enum Autocomplete {
    
    private struct RankedItem {
        let value: String
        let priority: Int
        let matchIndex: Int
        let originalIndex: Int
    }
    
    static func suggest(search: String, items: [String], maxResult: Int) -> [String] {
        guard !search.isEmpty, maxResult > 0 else {
            return []
        }
        
        let normalizedSearch = search.lowercased()
        
        let rankedItems = items.enumerated().compactMap { index, item -> RankedItem? in
            rank(item: item, search: normalizedSearch, originalIndex: index)
        }
        
        let sortedItems = rankedItems.sorted { left, right in
            if left.priority != right.priority {
                return left.priority < right.priority
            }
            
            if left.matchIndex != right.matchIndex {
                return left.matchIndex < right.matchIndex
            }
            
            return left.originalIndex < right.originalIndex
        }
        
        return Array(sortedItems.prefix(maxResult).map(\.value))
    }
    
    private static func rank(item: String, search: String, originalIndex: Int) -> RankedItem? {
        let normalizedItem = item.lowercased()
        
        guard let range = normalizedItem.range(of: search) else {
            return nil
        }
        
        let matchIndex = normalizedItem.distance(from: normalizedItem.startIndex, to: range.lowerBound)
        
        return RankedItem(
            value: item,
            priority: priority(for: normalizedItem, search: search),
            matchIndex: matchIndex,
            originalIndex: originalIndex
        )
    }
    
    private static func priority(for item: String, search: String) -> Int {
        if item.hasPrefix(search) {
            return 0
        }
        
        if item.hasSuffix(search) {
            return 2
        }
        
        return 1
    }
    
    func autocomplete(_ search: String, _ items: [String], _ maxResult: Int) -> [String] {
        Autocomplete.suggest(search: search, items: items, maxResult: maxResult)
    }
}
