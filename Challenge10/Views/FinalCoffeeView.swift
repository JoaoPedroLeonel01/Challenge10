//
//  FinalCoffeeView.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

class FinalCoffeeView: UIViewController {
    
    weak var coordinator: AppCoordinator?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        
        self.title = "Final Coffee"
    }
    
}
