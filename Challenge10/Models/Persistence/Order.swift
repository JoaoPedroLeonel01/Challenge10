//
//  Order.swift
//  Challenge10
//
//  Created by Joao pedro Leonel on 11/11/25.
//

import Foundation


class Order: Identifiable, Codable {
    
    let id: UUID
    let date: Date
    let items: [CartItem] // O carrinho que foi comprado
    let totalCost: Double
    
    init(items: [CartItem]) {
        self.id = UUID()
        self.date = Date()
        self.items = items
        self.totalCost = items.reduce(into: 0) { $0 += $1.finalCost }
    }
}
