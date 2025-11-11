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
//        showMenuView()
        showEditCoffeeView()
        print("AppCoordinator started")
    }
    
    // MARK: - Navegação entre telas
    func goToMenuView() {
        let menuVC = MenuView()
        
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
        
    }
    
    // Volta para a tela anterior
    func goBack() {
        navigationController.popViewController(animated: true)
        
    }
    
    func goToEditCoffeeView() {
        let editCoffeeVC = EditCoffeeView()
        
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
    
    // No arquivo AppCoordinator.swift
    func showEditCoffeeView() {
        let editCoffeeVC = EditCoffeeView(viewModel: EditCoffeeViewModel(beverage: Cappuccino()))
            
        print("==========================================")
        print(">>>> ESTOU 100% DENTRO DO showEditCoffeeView")
        print(">>>> VOU CHAMAR O PUSH AGORA!")
        print("==========================================")
            
        navigationController.pushViewController(editCoffeeVC, animated: true)
        print("showEditCoffeeView called")
    }}
