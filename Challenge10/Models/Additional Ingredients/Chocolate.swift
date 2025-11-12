//
//  Chocolate.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct Chocolate: Additional {
    
    let beverage: Drink
    
    var name: String {
        return beverage.name
    }
    
    var cost: Double {
        return beverage.cost + 1.5
    }
    
    var image: UIImage? {
        return beverage.image
    }
    
    var description: String {
        return beverage.description
    }
    
    var ingredients: [String] {
        return beverage.ingredients + ["Chocolate"]
    }
}
