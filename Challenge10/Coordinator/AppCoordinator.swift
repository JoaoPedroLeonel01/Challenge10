//
//  AppCoordinator.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//


import UIKit

class AppCoordinator: Coordinator, OrderConfirmationDelegate {
    
    var navigationController: UINavigationController
    
    // A "Fonte da Verdade" do carrinho
    var shoppingCart: [Drink] = []
        
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        showEditCoffeeView()
        print("AppCoordinator started")
    }
    
    // MARK: - Navegação (Funções do Time)
    
    func showMenuView() {
        let menuVC = MenuView()
        navigationController.pushViewController(menuVC, animated: true)
        print("showMenuView called")
    }
    
    func showEditCoffeeView() {
        
        let viewModel = EditCoffeeViewModel(beverage: Cappuccino())
            
        // "Adicionar ao Carrinho"
        viewModel.onAddToCart = { [weak self] (drink) in
            print(">>> Coordenador ouviu 'Adicionar'. Item salvo.")
            self?.shoppingCart.append(drink)
        }
        
        // "Compre Agora"
        viewModel.onGoToCart = { [weak self] (drink) in
            print(">>> Coordenador ouviu 'Compre Agora'. Salvando e navegando.")
            self?.shoppingCart.append(drink)
            self?.showCart()
        }
        
        // "Ícone do Carrinho"
        viewModel.onShowCart = { [weak self] in
            print(">>> Coordenador ouviu 'Ícone'. Mostrando carrinho.")
            self?.showCart()
        }
        
        let editCoffeeVC = EditCoffeeView(viewModel: viewModel)
            
        print("==========================================")
        print(">>>> ESTOU 100% DENTRO DO showEditCoffeeView")
        print(">>>> VOU CHAMAR O PUSH AGORA!")
        print("==========================================")
            
        navigationController.pushViewController(editCoffeeVC, animated: true)
        print("showEditCoffeeView called")
    }

    func goBack() {
        navigationController.popViewController(animated: true)
    }

    func goToRoot() {
        navigationController.popToRootViewController(animated: true)
    }
    
    // MARK: - Fluxo do Carrinho (O seu fluxo)
    
    func showCart() {
        goToFinalCoffeeView(cart: self.shoppingCart)
    }
    
    /**
     Navega para a tela de Carrinho (FinalCoffeeView).
     */
    func goToFinalCoffeeView(cart: [Drink]) {
        
        let viewModel = FinalCoffeeViewModel(cart: cart)
        
        // "Escuta" o botão "Finalize"
        viewModel.onFinalizePurchase = { [weak self] (finalCart) in
            self?.showOrderConfirmationPopup()
        }
        
        // <<< ADICIONADO: A "ESCUTA" DO BUG >>>
        // O Coordenador agora escuta por mudanças
        // (remoções) vindas do ViewModel do Carrinho.
        viewModel.onUpdateCart = { [weak self] (updatedCart) in
            // Atualiza a Fonte da Verdade
            self?.shoppingCart = updatedCart
            print(">>> Coordenador atualizou o carrinho. Total: \(updatedCart.count) itens.")
        }
        // --- FIM DA ADIÇÃO ---
        
        let cartVC = FinalCoffeeView(viewModel: viewModel)
        navigationController.pushViewController(cartVC, animated: true)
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
     Delegate do pop-up: Fecha tudo e volta para a Home.
     */
    func didConfirmOrder() {
        navigationController.dismiss(animated: true) { [weak self] in
            // Limpa o carrinho após a compra
            self?.shoppingCart.removeAll()
            self?.goToRoot()
        }
    }
}
