// Em: Views/CartItemCell.swift

import UIKit

protocol CartItemCellDelegate: AnyObject {
    func didTapRemoveItem(at index: Int)
}

class CartItemCell: UITableViewCell {

    // MARK: - Properties
    weak var delegate: CartItemCellDelegate?
    private var itemIndex: Int = 0

    // MARK: - UI Components
    
    // <<< ADICIONADO: ImageView >>>
    private let itemImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 8
        iv.backgroundColor = .systemGray5 // Placeholder
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let nameLabel = UILabel()
    private let ingredientsLabel = UILabel()
    private let priceLabel = UILabel()
    
    private let removeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.backgroundColor = .systemRed
        button.tintColor = .white
        button.layer.cornerRadius = 5
        return button
    }()
    
    private let mainStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 12 // Aumentei o espaço
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let textStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    // MARK: - Initializer
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup
    private func setupCell() {
        // Configura fontes
        nameLabel.font = .systemFont(ofSize: 18, weight: .bold)
        ingredientsLabel.font = .systemFont(ofSize: 14, weight: .light)
        ingredientsLabel.numberOfLines = 0
        priceLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        
        removeButton.addTarget(self, action: #selector(didTapRemove), for: .touchUpInside)

        // Monta a hierarquia
        contentView.addSubview(mainStackView)
        
        textStackView.addArrangedSubview(nameLabel)
        textStackView.addArrangedSubview(ingredientsLabel)
        
        mainStackView.addArrangedSubview(itemImageView) // <<< ADICIONADO >>>
        mainStackView.addArrangedSubview(textStackView)
        mainStackView.addArrangedSubview(priceLabel)
        mainStackView.addArrangedSubview(removeButton)
        
        // Configura constraints
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            mainStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            mainStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            // <<< ADICIONADO: Constraints da Imagem >>>
            itemImageView.widthAnchor.constraint(equalToConstant: 60),
            itemImageView.heightAnchor.constraint(equalToConstant: 60),
            
            removeButton.widthAnchor.constraint(equalToConstant: 30),
            removeButton.heightAnchor.constraint(equalToConstant: 30),
            
            priceLabel.widthAnchor.constraint(equalToConstant: 80)
        ])
    }

    // MARK: - Public Configure Method
    
    // <<< ATUALIZADO: para receber 'Drink' >>>
    func configure(drink: Drink, index: Int, delegate: CartItemCellDelegate) {
        // Agora lemos direto do protocolo 'Drink'
        self.nameLabel.text = drink.name
        self.ingredientsLabel.text = drink.ingredients.joined(separator: ", ")
        self.priceLabel.text = String(format: "R$ %.2f", drink.cost)
        self.itemImageView.image = drink.image
        
        self.itemIndex = index
        self.delegate = delegate
    }
    
    // MARK: - Actions
    
    @objc private func didTapRemove() {
        delegate?.didTapRemoveItem(at: self.itemIndex)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        nameLabel.text = nil
        ingredientsLabel.text = nil
        priceLabel.text = nil
        itemImageView.image = nil // <<< ADICIONADO >>>
        itemIndex = 0
        delegate = nil
    }
}
