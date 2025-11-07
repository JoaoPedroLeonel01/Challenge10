//
//  Cream.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

struct Cream: Additional {
    
    let beverage: Drink
    
    var cost: Double {
        return beverage.cost + 1.25
    }
    
    var ingredients: [String] {
        return beverage.ingredients + ["Cream"]
    }
}
