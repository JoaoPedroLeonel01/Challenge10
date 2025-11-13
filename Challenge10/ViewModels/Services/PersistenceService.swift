//
//  PersistenceService.swift
//  Challenge10
//
//  Created by Joao pedro Leonel on 11/11/25.
//

import Foundation

@MainActor
class PersistenceService {
    
    static let shared = PersistenceService()
    
    private let defaults = UserDefaults.standard
    
    private let cartKey = "ShoppingCart"
    private let historyKey = "OrderHistory"
    
    private init() {}
    
    private var observers = NSHashTable<AnyObject>.weakObjects()
    
    // Funções do Carrinho
    
    func saveCart(_ items: [CartItem]) {
        do {
            // Converte [CartItem] para Data (JSON)
            let data = try JSONEncoder().encode(items)
            // Salva no UserDefaults
            defaults.set(data, forKey: cartKey)
        } catch {
            print("Falha ao salvar o carrinho: \(error.localizedDescription)")
        }
    }
    
    func loadCart() -> [CartItem] {
        guard let data = defaults.data(forKey: cartKey) else {
            return [] // Retorna carrinho vazio se não houver nada
        }
        
        do {
            // Converte Data (JSON) de volta para [CartItem]
            let items = try JSONDecoder().decode([CartItem].self, from: data)
            return items
        } catch {
            print("Falha ao carregar o carrinho: \(error.localizedDescription)")
            return []
        }
    }
    
    func clearCart() {
        defaults.removeObject(forKey: cartKey)
    }
    
    // Funções do Histórico de Pedidos
    
    func saveOrderToHistory(_ order: Order) {

        var history = loadHistory()
        
        history.insert(order, at: 0)
        
        do {
            let data = try JSONEncoder().encode(history)
            defaults.set(data, forKey: historyKey)
        } catch {
            print("Falha ao salvar histórico: \(error.localizedDescription)")
        }
    }
    
    func loadHistory() -> [Order] {
        guard let data = defaults.data(forKey: historyKey) else {
            return [] // Retorna histórico vazio
        }
        
        do {
            // Converte Data (JSON) de volta para [Order]
            let history = try JSONDecoder().decode([Order].self, from: data)
            return history
        } catch {
            print("Falha ao carregar histórico: \(error.localizedDescription)")
            return []
        }
    }
    
    func addObserver(_ observer: OrderHistoryObserver) {
        observers.add(observer)
    }

    func removeObserver(_ observer: OrderHistoryObserver) {
        observers.remove(observer)
    }

    private func notifyObservers() {
        for case let observer as OrderHistoryObserver in observers.allObjects {
            observer.orderHistoryDidUpdate()
        }
    }
}
