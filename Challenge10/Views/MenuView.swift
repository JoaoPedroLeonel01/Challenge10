//
//  MenuView.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

@MainActor
class MenuView: UIViewController {

    // MARK: - Propriedades
    
    // Model
    private let menuItems: [Drink] = [
        Cappuccino(),
        Espresso(),
        Mocaccino(),
        IrishCoffee(),
        Tea(),
    ]
    
    private var collectionView: UICollectionView!
    weak var coordinator: Coordinator?
    
    // MARK: - UI Elements Header
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Coffee"
        label.textAlignment = .left
        label.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 34) ?? UIFont.systemFont(ofSize: 34, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Escolha seu pedido"
        label.textAlignment = .left
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let cartButton: UIButton = {
        let button = UIButton(type: .system)
        let image = UIImage(systemName: "cart")
        button.setImage(image, for: .normal)
        button.tintColor = .label
        button.translatesAutoresizingMaskIntoConstraints = false
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        return button
    }()

    // MARK: - Ciclo de Vida
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupHeader()
        setupCollectionView()
        
        cartButton.addTarget(self, action: #selector(didTapCartIcon), for: .touchUpInside)
        navigationController?.setNavigationBarHidden(true, animated: false)
        PersistenceService.shared.addObserver(self)
    }

    // Garante que o histórico atualize sempre que a tela aparecer (ex: ao voltar do carrinho)
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        collectionView.reloadData()
    }
    
    
    // MARK: - Setup Header
    
    private func setupHeader() {
        let leftStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        leftStack.axis = .vertical
        leftStack.spacing = 4
        leftStack.alignment = .leading
        leftStack.translatesAutoresizingMaskIntoConstraints = false

        let spacer = UIView()
        spacer.translatesAutoresizingMaskIntoConstraints = false

        let headerContainer = UIStackView(arrangedSubviews: [leftStack, spacer, cartButton])
        headerContainer.axis = .horizontal
        headerContainer.alignment = .center
        headerContainer.spacing = 12
        headerContainer.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(headerContainer)

        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)
        spacer.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        leftStack.setContentHuggingPriority(.defaultLow, for: .horizontal)
        leftStack.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        cartButton.setContentHuggingPriority(.required, for: .horizontal)
        cartButton.setContentCompressionResistancePriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            headerContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            headerContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            headerContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20)
        ])
    }
    
    // MARK: - Setup CollectionView
    
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        
        // Registra Célula de Café
        collectionView.register(CoffeeCardCell.self, forCellWithReuseIdentifier: CoffeeCardCell.reuseIdentifier)
        // Registra Célula de Histórico (NOVO)
        collectionView.register(HistoryContainerCell.self, forCellWithReuseIdentifier: HistoryContainerCell.reuseIdentifier)
        
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 16),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            // Agora a collection vai até o final da tela, englobando tudo
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // MARK: - Layout Compositional
    
    private func createLayout() -> UICollectionViewLayout {
        return UICollectionViewCompositionalLayout { (sectionIndex, layoutEnvironment) -> NSCollectionLayoutSection? in
            
            if sectionIndex == 0 {
                // --- SEÇÃO 0: Lista de Bebidas ---
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(200))
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                
                // Espaçamento vertical entre os cartões
                item.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 0, bottom: 12, trailing: 0)
                
                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(200))
                let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                // Margem inferior extra para separar do histórico
                section.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 0, bottom: 24, trailing: 0)
                return section
                
            } else {
                // --- SEÇÃO 1: Histórico (Container) ---
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(200))
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                
                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(200))
                let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 40, trailing: 16)
                return section
            }
        }
    }

    @objc private func didTapCartIcon() {
        coordinator?.goToFinalCoffeeView()
    }
}

// MARK: - UICollectionView Delegate & DataSource

extension MenuView: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2 // 0: Cafés, 1: Histórico
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0 {
            return menuItems.count
        } else {
            // Seção de histórico: só mostra se tiver itens no histórico
            let orders = PersistenceService.shared.loadHistory()
            return orders.isEmpty ? 0 : 1
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if indexPath.section == 0 {
            // --- Célula de Café ---
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CoffeeCardCell.reuseIdentifier, for: indexPath) as? CoffeeCardCell else {
                fatalError("Erro ao criar CoffeeCardCell")
            }
            let drink = menuItems[indexPath.row]
            let viewModel = MenuViewModel(item: drink)
            cell.configure(with: viewModel)
            return cell
            
        } else {
            // --- Célula de Histórico ---
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HistoryContainerCell.reuseIdentifier, for: indexPath) as? HistoryContainerCell else {
                fatalError("Erro ao criar HistoryContainerCell")
            }
            let orders = PersistenceService.shared.loadHistory()
            cell.configure(with: orders)
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // Só navega se clicar na lista de cafés
        if indexPath.section == 0 {
            let selectedDrink = menuItems[indexPath.row]
            coordinator?.goToEditCoffeeView(drink: selectedDrink)
        }
    }
}

// MARK: - Célula Wrapper do Histórico (NOVA)
// Esta célula "engole" a sua OrderHistoryView para que ela funcione dentro da lista
class HistoryContainerCell: UICollectionViewCell {
    static let reuseIdentifier = "HistoryContainerCell"
    
    private let historyView = OrderHistoryView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(historyView)
        historyView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            historyView.topAnchor.constraint(equalTo: contentView.topAnchor),
            historyView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            historyView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            historyView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            // Define uma altura mínima para garantir que apareça, mas deixa crescer se precisar
            historyView.heightAnchor.constraint(greaterThanOrEqualToConstant: 180)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Ajuste o tipo [Order] conforme seu model real
    func configure(with orders: [Order]) {
        historyView.configure(with: orders)
    }
}


// MARK: - Célula de Cartão de Café (ORIGINAL)
class CoffeeCardCell: UICollectionViewCell {
    
    static let reuseIdentifier = "CoffeeCardCell"

    // MARK: - UI Elements
    private let cardView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        view.backgroundColor = .systemBackground
        view.translatesAutoresizingMaskIntoConstraints = false
        
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 8
        view.layer.masksToBounds = false
        return view
    }()
    
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let textOverlay: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var textStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [nameLabel, priceLabel])
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    // MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup & Configuration
    private func setupViews() {
        contentView.addSubview(cardView)
        cardView.addSubview(imageView)
        cardView.addSubview(textOverlay)
        cardView.addSubview(textStackView)
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            imageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),
            
            textOverlay.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            textOverlay.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            textOverlay.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),
            textOverlay.heightAnchor.constraint(equalToConstant: 60),

            textStackView.topAnchor.constraint(equalTo: textOverlay.topAnchor, constant: 8),
            textStackView.leadingAnchor.constraint(equalTo: textOverlay.leadingAnchor, constant: 16),
            textStackView.trailingAnchor.constraint(equalTo: textOverlay.trailingAnchor, constant: -16),
            textStackView.bottomAnchor.constraint(equalTo: textOverlay.bottomAnchor, constant: -8)
        ])
    }
    
    func configure(with viewModel: MenuViewModel) {
        nameLabel.text = viewModel.name
        priceLabel.text = viewModel.cost
        imageView.image = viewModel.image
    }
    
    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.2) {
                self.cardView.transform = self.isHighlighted ? CGAffineTransform(scaleX: 0.98, y: 0.98) : .identity
                self.cardView.layer.opacity = self.isHighlighted ? 0.8 : 1.0
            }
        }
    }
    
    
}

extension MenuView: OrderHistoryObserver {
    func orderHistoryDidUpdate() {

        collectionView.performBatchUpdates({
            collectionView.reloadSections(IndexSet(integer: 1))
        })
    }
}
