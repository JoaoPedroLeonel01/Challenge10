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
    
    func showMenuView() {
        let menuVC = MenuView()
        
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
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
