// Em: ViewModels/FinalCoffeeViewModel.swift

import Foundation

// 1. O "Contrato" que a View vai conhecer
protocol FinalCoffeeViewModelProtocol {
    // --- Propriedades de Dados ---
    var screenTitle: String { get }
    var totalPriceText: String { get }
    var numberOfItems: Int { get }
    
    // --- Funções para a View ---
    func getItem(at index: Int) -> CartItem
    
    // --- Ações do Usuário ---
    func removeItem(at index: Int)
    func didTapFinalizePurchase()
    
    // --- Observer ---
    var onCartUpdated: (() -> Void)? { get set }
    
    // <<< ADICIONADO: O novo "aviso" para o Coordenador >>>
    var onUpdateCart: (([CartItem]) -> Void)? { get set }
    
    
}


// 2. A Classe Real
class FinalCoffeeViewModel: FinalCoffeeViewModelProtocol {

    // MARK: - Properties
    
    private var cartItems: [CartItem]
    
    // Callbacks para o Coordenador
    var onFinalizePurchase: (([CartItem]) -> Void)?
    var onUpdateCart: (([CartItem]) -> Void)? // <<< ADICIONADO
    
    // Callback para a View (Observer)
    var onCartUpdated: (() -> Void)?
    
    // MARK: - Initializer
    
    init() {
        self.cartItems = PersistenceService.shared.loadCart()
    }
    

    var screenTitle: String {
        return "Orders"
    }

    var totalPriceText: String {
        let total = cartItems.reduce(0.0) { $0 + $1.finalCost }
        return String(format: "Total: R$ %.2f", total)
    }
    
    var numberOfItems: Int {
        return cartItems.count
    }
    
    func getItem(at index: Int) -> CartItem {
        return cartItems[index]
    }
    
    func removeItem(at index: Int) {
        // 1. Remove da cópia local
        cartItems.remove(at: index)
        
        // 2. Avisa a View para recarregar a tabela
        onCartUpdated?()
        
        // 3. <<< ADICIONADO: Avisa o Coordenador >>>
        //    Envia a lista atualizada de volta para
        //    o Coordenador (a Fonte da Verdade)
        onUpdateCart?(cartItems)
    }
    
    func didTapFinalizePurchase() {
        let order = Order(items: cartItems)
        
        PersistenceService.shared.saveOrderToHistory(order)
        
        PersistenceService.shared.clearCart()
        cartItems.removeAll()
        
        onCartUpdated?()
        onFinalizePurchase?(cartItems)
    }
}
