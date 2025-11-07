//
//  Milk.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

struct Milk: Additional {
    
    let beverage: Drink
    
    var cost: Double {
        return beverage.cost + 0.5
    }
    
    var ingredients: [String] {
        return beverage.ingredients + ["Milk"]
    }
}
