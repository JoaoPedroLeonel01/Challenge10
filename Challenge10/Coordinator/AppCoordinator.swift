//
//  AppCoordinator.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//


import UIKit

class AppCoordinator: Coordinator {
    
    var navigationController: UINavigationController
        
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        goToMenuView()

        print("AppCoordinator started")
    }
    
    // MARK: - Navegação entre telas
    func goToMenuView() {
        let menuVC = MenuView()
        menuVC.coordinator = self 
        
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
        
    }
    
    // Volta para a tela anterior
    func goBack() {
        navigationController.popViewController(animated: true)
        
    }
    
    func goToEditCoffeeView(drink: Drink) {
        let editCoffeeViewModel = EditCoffeeViewModel(beverage: drink)
        let editCoffeeVC = EditCoffeeView(viewModel: editCoffeeViewModel)
        editCoffeeVC.coordinator = self
        
        navigationController.pushViewController(editCoffeeVC, animated: true)
    }
    
    func goToFinalCoffeeView() {
        let finalCoffeeVC = FinalCoffeeView()
        finalCoffeeVC.coordinator = self
        
        navigationController.pushViewController(finalCoffeeVC, animated: true)
        
    }

    // Volta para a tela raiz (MenuView)
    func goToRoot() {
        navigationController.popToRootViewController(animated: true)
    }
}
