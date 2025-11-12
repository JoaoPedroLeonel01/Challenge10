//
//  MenuViewModel.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

class MenuViewModel {
    let name: String
        let cost: String
        let image: UIImage
        
        // O ViewModel faz a lógica de formatação
        init(item: Drink) {
            self.name = item.name
            self.image = item.image
            
            // --- A FORMATAÇÃO DO DOUBLE ACONTECE AQUI ---
                    let formatter = NumberFormatter()
                    
                    // Define o local (para R$, BRL, etc.)
                    formatter.locale = Locale(identifier: "pt_BR")
                    
                    // Define o estilo como moeda
                    formatter.numberStyle = .currency
                    
                    // Converte o Double (do Model) para uma String formatada
                    self.cost = formatter.string(from: NSNumber(value: item.cost)) ?? "Preço indisponível"
                }
}
