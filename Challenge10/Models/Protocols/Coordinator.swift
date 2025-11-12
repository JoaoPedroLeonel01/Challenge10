//
//  Coordinator.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    func start()
    
    // MARK: - Métodos de navegação
    
    func goToMenuView()
    func goToEditCoffeeView(drink: Drink)
    func goToFinalCoffeeView()
    func goBack()
    func goToRoot()
}
