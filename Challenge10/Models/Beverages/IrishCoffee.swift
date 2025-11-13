//
//  IrishCoffee.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct IrishCoffee: Drink {
    var name: String = "Café Irlandês"
    var cost: Double = 9.50
    var image: UIImage? = UIImage(named: "IrishCoffee")!
    var description: String = "Mais um coquetel do que apenas uma bebida de café, o Irish Coffee é uma bebida quente e alcoólica. É feito com café quente, uísque irlandês e açúcar (geralmente mascavo), e finalizado com uma camada generosa de creme levemente batido flutuando por cima."
    var ingredients: [String] = ["Coffee", "Water", "Wiskey", "Sugar", "Powdered Chocolate", "Chantilly"]
}
