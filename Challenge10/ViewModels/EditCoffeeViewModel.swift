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
    
    
    var onAddToCart: ((Drink) -> Void)? // Para o "Adicionar"
    var onGoToCart: ((Drink) -> Void)? // Para o "Compre Agora"
    var onShowCart: (() -> Void)? // Para o Ícone do Carrinho
    // --- FIM DA MUDANÇA ---
    
    private let extraIngredients = ["Milk", "Chocolate", "Cream"]
    private let baseBeverage: Drink
    
    private var addedIngredients: [String] = []
    
    init(beverage: Drink) {
        self.beverage = beverage
        self.baseBeverage = beverage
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
        }
        else {
            addedIngredients.append(ingredient)
        }
        
        updateBeverage()
    }
    
    // --- Funções de Navegação (Corrigidas) ---
    
    func didTapAddToCart() {
        // Avisa o Coordenador para ADICIONAR
        onAddToCart?(self.beverage)
    }
    
    func didTapBuyNow() {
        // Avisa o Coordenador para ADICIONAR E NAVEGAR
        onGoToCart?(self.beverage)
    }
    
    func didTapCartIcon() {
        // Avisa o Coordenador para SÓ NAVEGAR
        onShowCart?()
    }
    
    // --- FIM DA MUDANÇA ---
    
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
    
    // Struct auxiliar
    private struct RebuiltDrink: Drink {
        let base: Drink
        var name: String { base.name }
        var description: String { base.description }
        var image: UIImage? { base.image }
        var cost: Double
        var ingredients: [String]
    }
}
