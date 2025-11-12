// Em: Views/OrderConfirmationViewController.swift (Arquivo NOVO)

import UIKit

/**
 Este protocolo é o "contrato" para o pop-up.
 Ele avisa seu "dono" (o Coordenador) que o botão 'Confirmar' foi tocado.
 */
protocol OrderConfirmationDelegate: AnyObject {
    func didConfirmOrder()
}

class OrderConfirmationViewController: UIViewController {
    
    // O 'delegate' (que será o AppCoordinator)
    weak var delegate: OrderConfirmationDelegate?
    
    // MARK: - UI Components
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let iconLabel: UILabel = {
        let label = UILabel()
        label.text = "✅" // Ícone de sucesso
        label.font = .systemFont(ofSize: 60)
        return label
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Order confirmed\nsuccessfully!"
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let confirmButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Confirmar", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupConstraints()
    }
    
    // MARK: - Setup Methods

    private func setupView() {
        view.backgroundColor = .systemBackground
        
        stackView.addArrangedSubview(iconLabel)
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(confirmButton)
        
        view.addSubview(stackView)
        
        // Adiciona a ação ao botão
        confirmButton.addTarget(self, action: #selector(didTapConfirm), for: .touchUpInside)
    }
    
    // MARK: - Actions
    
    @objc private func didTapConfirm() {
        // Avisa ao delegate (Coordenador) que o botão foi tocado
        delegate?.didConfirmOrder()
    }

    // MARK: - Constraints
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Centraliza o StackView
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            // Botão "Confirmar"
            confirmButton.heightAnchor.constraint(equalToConstant: 50),
            confirmButton.widthAnchor.constraint(equalTo: stackView.widthAnchor) // Ocupa a largura
        ])
    }
}
