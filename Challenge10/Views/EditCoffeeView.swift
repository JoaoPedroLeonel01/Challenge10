//
//  EditCoffeeView.swift
//  Challenge10
//
//  Created by Daniel Leal PImenta on 07/11/25.
//

import UIKit

final class EditCoffeeView: UIViewController {
    
    // MARK: - Dependências
    private let viewModel: EditCoffeeViewModel
    weak var coordinator: Coordinator?
    
    // MARK: - UI Elements
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let coffeeImageView = UIImageView()
    private let titleLabel = UILabel()
    private let priceLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let ingredientsStackView = UIStackView()
    
    // (O layout dos botões que você pediu)
    private let addToCartButton = UIButton(type: .system)
    private let buyNowButton = UIButton(type: .system)
    
    private let buttonStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical // <<< Um em cima do outro
        stack.spacing = 16
        stack.distribution = .fillEqually
        return stack
    }()
    
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.setTitle(" Voltar", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        button.tintColor = .label
        button.setTitleColor(.label, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Inicialização
    init(viewModel: EditCoffeeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    // MARK: - Ciclo de Vida
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Edite sua bebida"
        
        // <<< ADICIONADO: O ÍCONE DO CARRINHO >>>
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "cart"), // Ícone de sistema
            style: .plain,
            target: self,
            action: #selector(didTapCartIcon) // Chama a nova função
        )
        navigationController?.setNavigationBarHidden(true, animated: false)
        // --- FIM DA ADIÇÃO ---
        
        setupLayout()
        bindViewModel()
        configureView(with: viewModel.beverage)
        
        // Liga os botões
        addToCartButton.addTarget(self, action: #selector(didTapAddToCart), for: .touchUpInside)
        buyNowButton.addTarget(self, action: #selector(didTapBuyNow), for: .touchUpInside)
        
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        addToCartButton.addTarget(self, action: #selector(addToCartTapped), for: .touchUpInside)
        
    }

    @objc private func backTapped() {
        coordinator?.goBack()
    }
    
    @objc private func addToCartTapped() {
        
    }
    
    // MARK: - Bind
    private func bindViewModel() {
        viewModel.onUpdate = { [weak self] beverage in
            DispatchQueue.main.async {
                self?.configureView(with: beverage)
            }
        }
    }
    
    // MARK: - Configuração da View
    private func configureView(with beverage: Drink) {
        // (Isso agora funciona graças à correção do bug)
        coffeeImageView.image = beverage.image
        titleLabel.text = beverage.name
        priceLabel.text = String(format: "R$ %.2f", beverage.cost)
        descriptionLabel.text = beverage.description
        configureIngredients(viewModel.availableIngredients, selected: beverage.ingredients)
    }
    
    private func configureIngredients(_ ingredients: [String], selected: [String]) {
        ingredientsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for ingredient in ingredients {
            let button = UIButton(type: .system)
            var config = UIButton.Configuration.plain()
            config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 0)
            config.title = ingredient
            config.baseForegroundColor = .label
            config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
                var attrs = incoming
                attrs.font = UIFont.systemFont(ofSize: 16)
                return attrs
            }
            button.configuration = config
            button.contentHorizontalAlignment = .leading
            button.heightAnchor.constraint(equalToConstant: 40).isActive = true
            button.layer.cornerRadius = 8
            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.systemGray4.cgColor
            button.layer.masksToBounds = true
            button.backgroundColor = selected.contains(ingredient) ? UIColor.systemGreen.withAlphaComponent(0.2) : .clear
            button.addTarget(self, action: #selector(ingredientTapped(_:)), for: .touchUpInside)
            button.accessibilityIdentifier = ingredient
            ingredientsStackView.addArrangedSubview(button)
        }
    }
    
    @objc private func ingredientTapped(_ sender: UIButton) {
        guard let ingredient = sender.accessibilityIdentifier else { return }
        viewModel.toggleIngredient(ingredient)
    }
    
    // --- AÇÕES DOS BOTÕES ---
    
    @objc private func didTapAddToCart() {
        print("Botão 'Adicionar' tocado.")
        viewModel.didTapAddToCart()
        
        // --- POPUP DE CONFIRMAÇÃO ---
        let alert = UIAlertController(
            title: "Adicionado ao Carrinho 🛒",
            message: "Sua bebida foi adicionada com sucesso!",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        
        present(alert, animated: true)
        // --- FIM DO POPUP ---
    }
    
    
    @objc private func didTapBuyNow() {
        print("Botão 'Compre Agora' tocado.")
        viewModel.didTapBuyNow()
        coordinator?.goToFinalCoffeeView()
    }
    
    /**
     <<< ADICIONADO: Ação do Ícone do Carrinho >>>
     Apenas avisa o ViewModel.
     */
    @objc private func didTapCartIcon() {
        print("Ícone do Carrinho tocado.")
        viewModel.didTapCartIcon()
    }
    
    // --- FIM DA ADIÇÃO ---
    
    // MARK: - Layout
    private func setupLayout() {
        view.addSubview(backButton)
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),

            scrollView.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 8),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])

        coffeeImageView.contentMode = .scaleAspectFill
        coffeeImageView.layer.cornerRadius = 12
        coffeeImageView.clipsToBounds = true
        coffeeImageView.backgroundColor = .systemGray5

        titleLabel.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 34)
        titleLabel.textAlignment = .center

        priceLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        priceLabel.textAlignment = .right
        priceLabel.textColor = .darkGray

        descriptionLabel.numberOfLines = 0
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)

        ingredientsStackView.axis = .vertical
        ingredientsStackView.spacing = 10

        
        // --- MUDANÇA DE LAYOUT (Botões) ---
        
        // Botão "Adicionar ao Carrinho" (Borda)
        addToCartButton.setTitle("Adicionar ao Carrinho", for: .normal)
        addToCartButton.backgroundColor = .systemBackground
        addToCartButton.tintColor = .systemBlue
        addToCartButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        addToCartButton.layer.cornerRadius = 12
        addToCartButton.layer.borderWidth = 2
        addToCartButton.layer.borderColor = UIColor.systemBlue.cgColor
        addToCartButton.heightAnchor.constraint(equalToConstant: 55).isActive = true
        
        // Botão "Compre Agora" (Preenchido)
        buyNowButton.setTitle("Compre Agora", for: .normal)
        buyNowButton.backgroundColor = .systemBlue
        buyNowButton.tintColor = .white
        buyNowButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        buyNowButton.layer.cornerRadius = 12
        buyNowButton.heightAnchor.constraint(equalToConstant: 55).isActive = true

        buttonStackView.addArrangedSubview(addToCartButton)
        buttonStackView.addArrangedSubview(buyNowButton)
        
        // --- FIM DA MUDANÇA ---
        
        let headerStack = UIStackView(arrangedSubviews: [titleLabel, priceLabel])
        headerStack.axis = .horizontal
        headerStack.distribution = .equalSpacing

        let mainStack = UIStackView(arrangedSubviews: [
            coffeeImageView,
            headerStack,
            UILabel(text: "Descrição", bold: true, size: 20),
            descriptionLabel,
            UILabel(text: "Ingredientes", bold: true, size: 20),
            ingredientsStackView,
            buttonStackView
        ])

        mainStack.axis = .vertical
        mainStack.spacing = 16
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        
        contentView.addSubview(mainStack)
        

        NSLayoutConstraint.activate([
            coffeeImageView.heightAnchor.constraint(equalToConstant: 220),
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            mainStack.heightAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.heightAnchor)
        ])
    }
    
}

// MARK: - UILabel Helper
private extension UILabel {
    convenience init(text: String, bold: Bool = false, size: CGFloat = 16) {
        self.init()
        self.text = text
        self.font = bold ? UIFont.boldSystemFont(ofSize: size) : UIFont.systemFont(ofSize: size)
    }
}
