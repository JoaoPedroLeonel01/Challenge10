
//
//  CartItem.swift
//  Challenge10
//
//  Created by Joao pedro Leonel on 11/11/25.
//

import Foundation
import UIKit

class CartItem: Identifiable, Codable {
    let id: UUID
    let drinkName: String
    let finalCost: Double
    let extraIngredients: [String]
    
    init(beverage: Drink, addedIngredients: [String] = []) {
        self.id = UUID()
        self.drinkName = beverage.name
        self.finalCost = beverage.cost
        self.extraIngredients = addedIngredients
    }
}

