//
//  CartSheetViewController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 25/07/25.
//

import UIKit
import SDWebImage

class CartSheetViewController: UIViewController {
    
    var quantityChanged: ((Int) -> Void)?
    var onAddToCartSuccess: (() -> Void)?

    private let product: ProductModel
    
    private var quantity = 1 {
        didSet {
            quantityLabel.text = "\(quantity)"
            updateTotalPrice()
            quantityChanged?(quantity)
        }
    }
    
    // MARK: - UI Components
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .white
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.title3
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.customFont(size: 16, weight: .medium)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let quantityLabel: UILabel = {
        let label = UILabel()
        label.text = "1"
        label.font = AppFont.bodyBold
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.text = "Total Price"
        label.font = AppFont.bodyBold
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let totalLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.title2
        label.textColor = .systemGreen
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = AppFont.title2
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = AppFont.title2
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let addToCartButton: ButtonMediumComp = {
        let button = ButtonMediumComp(title: "Add to Cart", color: .black, textColor:.white )
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Init
    init(product: ProductModel) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .secondarySystemBackground
        setupUI()
        configureData()
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        // Quantity Stack
        let qtyStack = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        qtyStack.axis = .horizontal
        qtyStack.spacing = 10
        qtyStack.translatesAutoresizingMaskIntoConstraints = false
        
        // Text Stack
        let textStack = UIStackView(arrangedSubviews: [titleLabel, priceLabel, qtyStack])
        textStack.axis = .vertical
        textStack.spacing = 8
        textStack.alignment = .leading
        textStack.translatesAutoresizingMaskIntoConstraints = false
        
        // Main Stack
        let mainStack = UIStackView(arrangedSubviews: [productImageView, textStack])
        mainStack.axis = .horizontal
        mainStack.spacing = 12
        mainStack.isLayoutMarginsRelativeArrangement = true
        mainStack.layoutMargins = UIEdgeInsets(top: 8, left: 10, bottom: 15, right: 10)
        mainStack.alignment = .top
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStack)
        
        // Border bawah mainStack
        let bottomBorder = UIView()
        bottomBorder.backgroundColor = .systemGray2
        bottomBorder.translatesAutoresizingMaskIntoConstraints = false
        mainStack.addSubview(bottomBorder)
        
        // Total Container (Horizontal)
        let totalPriceContainer = UIStackView(arrangedSubviews: [totalPriceLabel, totalLabel])
        totalPriceContainer.axis = .vertical
        totalPriceContainer.spacing = 4
        totalPriceContainer.alignment = .leading
        totalPriceContainer.translatesAutoresizingMaskIntoConstraints = false
        
        let totalContainer = UIStackView(arrangedSubviews: [totalPriceContainer, addToCartButton])
        totalContainer.axis = .horizontal
        totalContainer.spacing = 16
        totalContainer.alignment = .center
        totalContainer.distribution = .fill
        totalContainer.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(totalContainer)
        
        // Button actions
        minusButton.addTarget(self, action: #selector(didTapMinus), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(didTapPlus), for: .touchUpInside)
        addToCartButton.addTarget(self, action: #selector(didTapAddToCart), for: .touchUpInside)
         
        // Constraints
        NSLayoutConstraint.activate([
            productImageView.widthAnchor.constraint(equalToConstant: 100),
            productImageView.heightAnchor.constraint(equalToConstant: 100),
            
            mainStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            mainStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            qtyStack.widthAnchor.constraint(equalToConstant: 90),
            minusButton.widthAnchor.constraint(equalToConstant: 25),
            minusButton.heightAnchor.constraint(equalToConstant: 25),
            plusButton.widthAnchor.constraint(equalToConstant: 25),
            plusButton.heightAnchor.constraint(equalToConstant: 25),
            
            // Border bawah mainStack
            bottomBorder.heightAnchor.constraint(equalToConstant: 0.5),
            bottomBorder.leadingAnchor.constraint(equalTo: mainStack.leadingAnchor),
            bottomBorder.trailingAnchor.constraint(equalTo: mainStack.trailingAnchor),
            bottomBorder.bottomAnchor.constraint(equalTo: mainStack.bottomAnchor),
            
            // Total Container
            totalContainer.topAnchor.constraint(equalTo: mainStack.bottomAnchor, constant: 16),
            totalContainer.leadingAnchor.constraint(equalTo: mainStack.leadingAnchor),
            totalContainer.trailingAnchor.constraint(equalTo: mainStack.trailingAnchor),
            addToCartButton.widthAnchor.constraint(equalToConstant: 140),
            addToCartButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    // MARK: - Configure Data
    private func configureData() {
        titleLabel.text = product.title
        priceLabel.text = "$\(product.price)"
        if let url = URL(string: product.imageURL) {
            productImageView.sd_setImage(with: url, placeholderImage: UIImage(systemName: "photo"))
        }
        updateTotalPrice()
    }
    
    private func updateTotalPrice() {
        let total = Double(quantity) * product.price
        totalLabel.text = "$\(total)"
    }
    
    // MARK: - Actions
    @objc private func didTapMinus() {
        if quantity > 1 {
            quantity -= 1
        }
    }
    
    @objc private func didTapPlus() {
        quantity += 1
    }
    
    @objc private func didTapAddToCart() {
        CartManager.shared.addItem(product)
        print("Add to Cart tapped")
        dismiss(animated: true) {
            self.onAddToCartSuccess?() // 🔔 Trigger callback ke parent
        }
    }


}
