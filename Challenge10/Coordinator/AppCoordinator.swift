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
        showMenuView()
//        showEditCoffeeView()
        print("AppCoordinator started")
    }
    
    func showMenuView() {
        let menuVC = MenuView()
        menuVC.delegate = self // ADICIONADO: Configura o AppCoordinator como delegate
        
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
    }
    
    // FUNÇÃO ATUALIZADA para aceitar a bebida selecionada
    func showEditCoffeeView(for beverage: Drink) {
        let editCoffeeVC = EditCoffeeView(viewModel: EditCoffeeViewModel(beverage: beverage))
            
        print("==========================================")
        print(">>>> ESTOU 100% DENTRO DO showEditCoffeeView")
        print(">>>> VOU CHAMAR O PUSH AGORA!")
        print("==========================================")
            
        navigationController.pushViewController(editCoffeeVC, animated: true)
        print("showEditCoffeeView called")
    }
}

// ADICIONADO: Conformidade com o protocolo MenuViewControllerDelegate para tratar a navegação
extension AppCoordinator: MenuViewControllerDelegate {
    func menuViewController(didSelectDrink drink: Drink) {
        // Lógica de navegação: chama a função de edição com a bebida selecionada
        showEditCoffeeView(for: drink)
    }
}
