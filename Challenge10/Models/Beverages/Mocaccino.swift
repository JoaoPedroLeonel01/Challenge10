//
//  Mocaccino.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct Mocaccino: Drink {
    var name: String = "Mocaccino"
    var cost: Double = 5.50
    var image: UIImage? = UIImage(named: "Mocaccino")!
    var description: String = "Também conhecido como Mocha, esta é a escolha perfeita para quem ama café e chocolate. É uma variação do cappuccino ou do latte, que adiciona chocolate à mistura. Geralmente é feito com uma dose de espresso, leite vaporizado e uma porção de calda de chocolate, chocolate em pó ou cacau, muitas vezes finalizado com chantilly."
    var ingredients: [String] = ["Coffee", "Water", "Powdered Milk", "Chocolate"]
}
