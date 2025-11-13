//
//  AppCoordinator.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//


import UIKit

class AppCoordinator: Coordinator, OrderConfirmationDelegate {
    var navigationController: UINavigationController
    

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        goToMenuView()

        print("AppCoordinator started")
    }
    
    // MARK: - Navegação (Funções do Time)
    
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
    
    
    /**
     Mostra o pop-up de confirmação.
     */
    private func showOrderConfirmationPopup() {
        
        let popupVC = OrderConfirmationViewController()
        popupVC.delegate = self
        
        popupVC.modalPresentationStyle = .pageSheet
        if let sheet = popupVC.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        
        navigationController.present(popupVC, animated: true)
    }
    
    
    /**
     Navega para a tela de Carrinho (FinalCoffeeView).
     */
    func goToFinalCoffeeView() {
        
        let viewModel = FinalCoffeeViewModel()
        
        // "Escuta" o botão "Finalize"
        viewModel.onFinalizePurchase = { [weak self] (finalCart) in
            self?.showOrderConfirmationPopup()
            
        }
        
        // <<< ADICIONADO: A "ESCUTA" DO BUG >>>
        // O Coordenador agora escuta por mudanças
        // (remoções) vindas do ViewModel do Carrinho.
        viewModel.onUpdateCart = { updatedCart in
            PersistenceService.shared.saveCart(updatedCart)
            print(">>> Coordenador atualizou o carrinho. Total: \(updatedCart.count) itens.")
        }
        // --- FIM DA ADIÇÃO ---
        
        let cartVC = FinalCoffeeView(viewModel: viewModel)
        navigationController.pushViewController(cartVC, animated: true)
    }
    
    /**
     Delegate do pop-up: Fecha tudo e volta para a Home.
     */
    func didConfirmOrder() {
        navigationController.dismiss(animated: true) { [weak self] in
            // Limpa o carrinho após a compra
            PersistenceService.shared.clearCart()
            self?.goToRoot()
        }
    }

    // Volta para a tela raiz (MenuView)
    func goToRoot() {
        navigationController.popToRootViewController(animated: true)
    }
}
