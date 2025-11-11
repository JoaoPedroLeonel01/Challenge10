//
//  EditCoffeeViewModel.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

final class EditCoffeeViewModel {
    
    private(set) var beverage: Drink {
        didSet {
            onUpdate?(beverage)
        }
    }
    
    var onUpdate: ((Drink) -> Void)?
    
    private let extraIngredients = ["Milk", "Chocolate", "Cream"]
    private let baseCost: Double
    private let baseIngredients: [String]
    
    private var addedIngredients: [String] = []
    
    init(beverage: Drink) {
        self.beverage = beverage
        self.baseCost = beverage.cost
        self.baseIngredients = beverage.ingredients
    }
    
    // Exibe os ingredientes originais + extras possíveis
    var availableIngredients: [String] {
        let current = baseIngredients + addedIngredients
        let missing = extraIngredients.filter { !current.contains($0) }
        return current + missing
    }
    
    func toggleIngredient(_ ingredient: String) {
        // Se for um ingrediente base (ex: “Milk” do Cappuccino original), ignoramos
        if baseIngredients.contains(ingredient) { return }
        
        // Se já foi adicionado → remover
        if addedIngredients.contains(ingredient) {
            addedIngredients.removeAll { $0 == ingredient }
        }
        // Se ainda não foi → adicionar
        else {
            addedIngredients.append(ingredient)
        }
        
        // Atualiza o objeto beverage com o novo estado
        updateBeverage()
    }
    
    private func updateBeverage() {
        let totalIngredients = baseIngredients + addedIngredients
        let newCost = recalculateCost()
        
        beverage = SimpleDrink(
            name: beverage.name,
            cost: newCost,
            image: beverage.image,
            description: beverage.description,
            ingredients: totalIngredients
        )
    }
    
    private func recalculateCost() -> Double {
        var cost = baseCost
        for ingredient in addedIngredients {
            switch ingredient {
            case "Milk": cost += 0.5
            case "Chocolate": cost += 1.5
            case "Cream": cost += 1.25
            default: break
            }
        }
        return cost
    }
}



