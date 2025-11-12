//
//  Tea.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

struct Tea: Drink {
    var name:String = "Chá Preto"
    var cost: Double = 2.50
    var image: UIImage? = UIImage(named: "Tea")!
    var description: String = "Diferente das bebidas de café, o chá preto é feito a partir das folhas da planta Camellia sinensis. O que o distingue é o seu processo de produção: as folhas passam por uma oxidação completa (fermentação) antes de serem secas. Isso resulta em uma cor escura, um sabor mais forte e robusto, e um teor de cafeína mais elevado em comparação com os chás verde ou branco."
    var ingredients: [String] = ["Black Tea", "Water"]
}
