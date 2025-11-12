//
//  MenuView.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

// REMOVIDO: enum Section: Hashable, Sendable { case main }

// Define o protocolo para a comunicação com o Coordinator
protocol MenuViewControllerDelegate: AnyObject {
    func menuViewController(didSelectDrink drink: Drink)
}

// CORREÇÃO: Adicionado @MainActor para isolamento de UI
@MainActor
class MenuView: UIViewController {

    // MARK: - Propriedades
    
    // Lista de bebidas (o seu Model)
    private let menuItems: [Drink] = [
        Cappuccino(),
        Espresso(),
        Mocaccino(),
        IrishCoffee(),
        Tea(),
    ]
    
    private var collectionView: UICollectionView!
    // REMOVIDO: private var dataSource: UICollectionViewDiffableDataSource<Section, AnyHashable>!
    
    weak var delegate: MenuViewControllerDelegate?
    
    // MARK: - UI Elements Header
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Coffee"
        label.textAlignment = .center
        // Usando uma fonte alternativa se TimesNewRomanPS-BoldMT não estiver disponível
        label.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 34) ?? UIFont.systemFont(ofSize: 34, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Escolha seu pedido"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()


    // MARK: - Ciclo de Vida
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        

        setupHeader()
        setupCollectionView()
        
        // Remove a title bar da NavigationController
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    // MARK: - Setup
    
    private func setupHeader() {
        let headerStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        headerStack.axis = .vertical
        headerStack.spacing = 4
        headerStack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(headerStack)
        
        NSLayoutConstraint.activate([
            headerStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            headerStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20)
        ])
    }
    
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self // ADICIONADO: Define o próprio ViewController como dataSource
        
        // Registrar a célula (presumindo que CoffeeCardCell foi criada)
        collectionView.register(CoffeeCardCell.self, forCellWithReuseIdentifier: CoffeeCardCell.reuseIdentifier)
        
        // Adicionar o CollectionView à View
        view.addSubview(collectionView)
        
        // Configurar as constraints
        NSLayoutConstraint.activate([
            // O CollectionView deve começar abaixo do subtítulo
            collectionView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 16),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func createLayout() -> UICollectionViewLayout {
        // Cria um item de largura total e altura fixa (ou estimada)
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(200))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        // Cria o grupo com o item
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(120))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
        
        // Cria a seção
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 0
        
        return UICollectionViewCompositionalLayout(section: section)
    }

    // REMOVIDO: MARK: - Data Source e suas funções
}

// MARK: - UICollectionViewDelegate & UICollectionViewDataSource
// ADICIONADO: Conformidade com UICollectionViewDataSource
extension MenuView: UICollectionViewDelegate, UICollectionViewDataSource {
    
    // UICollectionViewDataSource - Retorna o número de seções (1)
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    // UICollectionViewDataSource - Retorna o número de itens (5)
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return menuItems.count
    }
    
    // UICollectionViewDataSource - Configura a célula para um IndexPath
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CoffeeCardCell.reuseIdentifier,
            for: indexPath) as? CoffeeCardCell else {
            fatalError("Não foi possível criar CoffeeCardCell")
        }
        
        // Configuração da célula usando o item do array
        let drink = menuItems[indexPath.row]
        let viewModel = MenuViewModel(item: drink)
        cell.configure(with: viewModel)
        
        return cell
    }
    
    // UICollectionViewDelegate - Lógica de seleção (Redirecionamento)
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedDrink = menuItems[indexPath.row]
        // Notifica o Coordinator sobre a seleção da bebida
        delegate?.menuViewController(didSelectDrink: selectedDrink)
    }
}


// O código da CoffeeCardCell permanece o mesmo
class CoffeeCardCell: UICollectionViewCell {
    
    static let reuseIdentifier = "CoffeeCardCell"

    // MARK: - UI Elements
    
    // View principal para dar a aparência de cartão (sombra, cantos arredondados)
    private let cardView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true // Recorte o conteúdo da imagem
        view.backgroundColor = .systemBackground // Fundo branco
        view.translatesAutoresizingMaskIntoConstraints = false
        
        // Configuração da sombra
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
    
    // View de overlay para melhorar a legibilidade do texto na imagem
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
        // Adiciona a sombra e cantos arredondados (CardView) ao contentView
        contentView.addSubview(cardView)

        // Adiciona subviews dentro da CardView (onde masksToBounds = true)
        cardView.addSubview(imageView)
        cardView.addSubview(textOverlay)
        cardView.addSubview(textStackView)
        
        NSLayoutConstraint.activate([
            // 1. CardView preenche o contentView com margens para a sombra
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            // 2. ImageView preenche a CardView
            imageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),
            
            // 3. Overlay preenche a parte inferior da CardView (apenas para escurecer o fundo do texto)
            textOverlay.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            textOverlay.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            textOverlay.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),
            textOverlay.heightAnchor.constraint(equalToConstant: 60),

            // 4. Stack de texto (Nome e Preço) fica dentro do Overlay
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
    
    // Para animações de seleção
    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.2) {
                self.cardView.transform = self.isHighlighted ? CGAffineTransform(scaleX: 0.98, y: 0.98) : .identity
                self.cardView.layer.opacity = self.isHighlighted ? 0.8 : 1.0
            }
        }
    }
}
