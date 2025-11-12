//
//  Espresso.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct Espresso: Drink {
    var name: String = "Espresso"
    var cost: Double = 3.00
    var image: UIImage? = UIImage(named: "Espresso")!
    var description: String = "É a base de muitas bebidas de café e conhecido por seu sabor intenso e concentrado. O espresso é preparado forçando uma pequena quantidade de água quase fervente sob alta pressão através de grãos de café finamente moídos. O resultado é uma dose pequena de café forte, coberta por uma espuma marrom-clara chamada 'crema'."
    var ingredients: [String] = ["Coffee", "Water"]
}
