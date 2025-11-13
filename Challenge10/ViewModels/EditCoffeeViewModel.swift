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
    
    private var cart: [CartItem] = []
    
    var onAddToCart: ((Drink) -> Void)?
    var onGoToCart: ((Drink) -> Void)?
    var onShowCart: (() -> Void)?
    
    private let extraIngredients = ["Milk", "Chocolate", "Cream"]
    private let baseBeverage: Drink
    private var addedIngredients: [String] = []
    
    init(beverage: Drink) {
        self.beverage = beverage
        self.baseBeverage = beverage
        let saved = PersistenceService.shared.loadCart()
        self.cart = saved
    }
    
    var availableIngredients: [String] {
        let current = baseBeverage.ingredients + addedIngredients
        let missing = extraIngredients.filter { !current.contains($0) }
        return current + missing
    }
    
    func toggleIngredient(_ ingredient: String) {
        if baseBeverage.ingredients.contains(ingredient) { return }
        
        if addedIngredients.contains(ingredient) {
            addedIngredients.removeAll { $0 == ingredient }
        } else {
            addedIngredients.append(ingredient)
        }
        
        updateBeverage()
    }
    
    func didTapAddToCart() {
        let item = CartItem(beverage: beverage, addedIngredients: addedIngredients)
        cart.append(item)
        PersistenceService.shared.saveCart(cart)
        onAddToCart?(beverage)
        print("Cart now has \(cart.count) items.")
    }
    
    func didTapBuyNow() {
        let item = CartItem(beverage: beverage, addedIngredients: addedIngredients)
        cart.append(item)
        PersistenceService.shared.saveCart(cart)
        onGoToCart?(beverage)

    }
    
    func didTapCartIcon() {
        onShowCart?()
    }
    
    private func updateBeverage() {
        let totalIngredients = baseBeverage.ingredients + addedIngredients
        let newCost = recalculateCost()
        
        beverage = RebuiltDrink(
            base: baseBeverage,
            cost: newCost,
            ingredients: totalIngredients
        )
    }
    
    private func recalculateCost() -> Double {
        var cost = baseBeverage.cost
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
    
    private struct RebuiltDrink: Drink {
        let base: Drink
        var name: String { base.name }
        var description: String { base.description }
        var image: UIImage? { base.image }
        var cost: Double
        var ingredients: [String]
    }
}
