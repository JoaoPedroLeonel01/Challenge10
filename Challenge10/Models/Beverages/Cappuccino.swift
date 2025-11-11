//
//  Cappuccino.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct Cappuccino: Drink {
    var name: String = "Cappuccino"
    var cost: Double = 8.00
    var image: UIImage = UIImage(named: "Cappuccino")!
    var description: String = "Uma bebida clássica italiana que equilibra perfeitamente café e leite. O cappuccino tradicional é composto por três partes iguais: um terço de café espresso, um terço de leite vaporizado (que traz o calor) e um terço de espuma de leite (que dá a textura aveludada no topo)."
    var ingredients: [String] = ["Coffee", "Water", "Sugar", "Milk", "Cocoa Powder", "Cinnamon"]
}
