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
        print("AppCoordinator started")
    }
    
    func showMenuView() {
        let menuVC = MenuView()
        
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
    }
}
