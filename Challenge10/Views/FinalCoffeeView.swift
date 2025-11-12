// Em: Views/FinalCoffeeView.swift

import UIKit

class FinalCoffeeView: UIViewController {

    // MARK: - Properties
    
    private var viewModel: FinalCoffeeViewModelProtocol
    
    // MARK: - UI Components
    
    // A Tabela que vai listar os itens
    private let tableView: UITableView = {
        let tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.register(CartItemCell.self, forCellReuseIdentifier: "CartItemCell")
        return tv
    }()
    
    // O Botão de finalizar
    private let finalizeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Finalize purchase", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // O Label do preço total
    private let totalLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Initializer
    
    init(viewModel: FinalCoffeeViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupView()
        setupConstraints()
        setupBindings()
    }
    
    // MARK: - Setup Methods
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        self.title = viewModel.screenTitle
        
        view.addSubview(tableView)
        view.addSubview(totalLabel)
        view.addSubview(finalizeButton)
        
        tableView.dataSource = self
        tableView.delegate = self
        
        finalizeButton.addTarget(self, action: #selector(didTapFinalize), for: .touchUpInside)
    }
    
    /**
     Conecta a View com o ViewModel (O "Observer")
     */
    private func setupBindings() {
        // 1. Carrega o preço total inicial
        totalLabel.text = viewModel.totalPriceText
        
        // 2. "Escuta" o ViewModel
        viewModel.onCartUpdated = { [weak self] in
            // Quando o ViewModel avisar que o carrinho mudou...
            
            // 3. Atualiza a UI (na thread principal)
            DispatchQueue.main.async {
                self?.tableView.reloadData()
                self?.totalLabel.text = self?.viewModel.totalPriceText
            }
        }
    }
    
    // MARK: - Actions
    
    @objc private func didTapFinalize() {
        viewModel.didTapFinalizePurchase()
    }
    
    // MARK: - Constraints
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Tabela
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            
            // Botão Finalizar
            finalizeButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            finalizeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            finalizeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            finalizeButton.heightAnchor.constraint(equalToConstant: 50),
            
            // Label Total
            totalLabel.bottomAnchor.constraint(equalTo: finalizeButton.topAnchor, constant: -16),
            totalLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            // Tabela (parte de baixo)
            tableView.bottomAnchor.constraint(equalTo: totalLabel.topAnchor, constant: -10)
        ])
    }
}

// MARK: - TableView DataSource & Delegate
extension FinalCoffeeView: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfItems
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "CartItemCell", for: indexPath) as? CartItemCell else {
                return UITableViewCell()
            }
            
            // Pega o item do ViewModel
            let drink = viewModel.getItem(at: indexPath.row)
            
            // <<< ATUALIZADO: Passa o 'drink' inteiro >>>
            cell.configure(
                drink: drink,
                index: indexPath.row,
                delegate: self
            )
            
            return cell
        }
}

// MARK: - Cell Delegate
extension FinalCoffeeView: CartItemCellDelegate {
    /**
     O 'delegate' da Célula chama esta função quando o botão '-' é tocado
     */
    func didTapRemoveItem(at index: Int) {
        viewModel.removeItem(at: index)
    }
}

