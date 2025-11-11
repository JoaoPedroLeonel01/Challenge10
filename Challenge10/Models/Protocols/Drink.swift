//
//  Drink.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

protocol Drink {
    var name: String { get }
    var cost: Double { get }
    var image: UIImage { get }
    var description: String { get }
    var ingredients: [String] { get }
}
