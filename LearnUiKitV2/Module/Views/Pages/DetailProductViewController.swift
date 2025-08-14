//
//  DetailProductViewController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 23/07/25.
//

import UIKit
import SDWebImage

class DetailProductViewController: UIViewController {
    private let productId: Int
    private var product: ProductModel?
    private let productController = ProductController()

    // MARK: - Scroll & Fixed Action
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let actionButtonContainer = UIView()

    // MARK: - UI Components
    private let imageContainer = createContainerView()
    private let infoContainer = createContainerView(color: .secondarySystemBackground)

    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.layer.cornerRadius = 10
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let titleLabel = createLabel(font: AppFont.title3, textColor: .label, lines: 2)
    private let priceLabel = createLabel(font: AppFont.title3, textColor: .systemGreen)
    private let rateLabel = createLabel(font: AppFont.customFont(size: 16, weight: .semibold))
    private let reviewLabel = createLabel(font: AppFont.customFont(size: 16, weight: .semibold))
    private let descLabel = createLabel(font: AppFont.body, textColor: .label, lines: 0, alignment: .justified)

    // MARK: - Init
    init(productId: Int) {
        self.productId = productId
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupScrollView()
        setupContent()
        setupFixedActionButton()
        fetchProductDetail()
    }

    // MARK: - Fetch API
    private func fetchProductDetail() {
        productController.getProductDetail(id: productId) { [weak self] product, error in
            if let product = product {
                self?.product = product
                self?.configureData(product)
                self?.setupNavigationBar(product.title)
            } else {
                print("Error fetching product detail: \(error ?? "Unknown error")")
            }
        }
    }

    // MARK: - Setup ScrollView
    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }

    // MARK: - Content UI
    private func setupContent() {
        contentView.addSubview(imageContainer)
        contentView.addSubview(infoContainer)
        
        let spacer = UIView()
        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)
        spacer.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        let headerStack = UIStackView(arrangedSubviews: [titleLabel, spacer, priceLabel])
        headerStack.axis = .horizontal
        headerStack.spacing = 8
        headerStack.alignment = .center
        headerStack.translatesAutoresizingMaskIntoConstraints = false


        let starIcon = UIImageView(image: UIImage(systemName: "star.fill"))
        starIcon.tintColor = .systemYellow
        starIcon.translatesAutoresizingMaskIntoConstraints = false
        starIcon.widthAnchor.constraint(equalToConstant: 16).isActive = true
        starIcon.heightAnchor.constraint(equalToConstant: 16).isActive = true

        let ratingStack = UIStackView(arrangedSubviews: [starIcon, rateLabel, reviewLabel])
        ratingStack.axis = .horizontal
        ratingStack.spacing = 4
        ratingStack.translatesAutoresizingMaskIntoConstraints = false

        imageContainer.addSubview(productImageView)
        infoContainer.addSubview(headerStack)
        infoContainer.addSubview(ratingStack)
        infoContainer.addSubview(descLabel)

        NSLayoutConstraint.activate([
            imageContainer.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            imageContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            imageContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            imageContainer.heightAnchor.constraint(equalToConstant: 380),

            productImageView.centerXAnchor.constraint(equalTo: imageContainer.centerXAnchor),
            productImageView.centerYAnchor.constraint(equalTo: imageContainer.centerYAnchor),
            productImageView.heightAnchor.constraint(equalToConstant: 350),
            productImageView.widthAnchor.constraint(equalToConstant: 350),

            infoContainer.topAnchor.constraint(equalTo: imageContainer.bottomAnchor, constant: 20),
            infoContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            infoContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            infoContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),

            headerStack.topAnchor.constraint(equalTo: infoContainer.topAnchor, constant: 16),
            headerStack.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 16),
            headerStack.trailingAnchor.constraint(equalTo: infoContainer.trailingAnchor, constant: -16),

            ratingStack.topAnchor.constraint(equalTo: headerStack.bottomAnchor, constant: 8),
            ratingStack.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 16),

            descLabel.topAnchor.constraint(equalTo: ratingStack.bottomAnchor, constant: 20),
            descLabel.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 16),
            descLabel.trailingAnchor.constraint(equalTo: infoContainer.trailingAnchor, constant: -16),
//            descLabel.bottomAnchor.constraint(equalTo: infoContainer.bottomAnchor, constant: -20),
            descLabel.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -100)

        ])
    }

    // MARK: - Fixed Action Button
    private func setupFixedActionButton() {
        actionButtonContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(actionButtonContainer)

        let addToCartButton = ButtonMediumComp(title: "Add to Cart", color: .black, textColor: .white)
        let buyNowButton = ButtonMediumComp(title: "Buy Now", color: .accent, textColor: .black)
        addToCartButton.addTarget(self, action: #selector(didTapAddToCart), for: .touchUpInside)
        buyNowButton.addTarget(self, action: #selector(didTapBuyNow), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [addToCartButton, buyNowButton])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        actionButtonContainer.addSubview(stack)

        NSLayoutConstraint.activate([
            actionButtonContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            actionButtonContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            actionButtonContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            actionButtonContainer.heightAnchor.constraint(equalToConstant: 70),

            stack.topAnchor.constraint(equalTo: actionButtonContainer.topAnchor, constant: 8),
            stack.leadingAnchor.constraint(equalTo: actionButtonContainer.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: actionButtonContainer.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: actionButtonContainer.bottomAnchor, constant: -8)
        ])
    }

    // MARK: - Actions
    private func configureData(_ product: ProductModel) {
        titleLabel.text = product.title
        descLabel.text = product.description
        priceLabel.text = "$\(product.price)"
        rateLabel.text = "\(product.rating.rate) | "
        reviewLabel.text = "\(product.rating.count) Reviews"
        if let url = URL(string: product.imageURL) {
            productImageView.sd_setImage(with: url, placeholderImage: UIImage(systemName: "photo"))
        }
    }

    private func setupNavigationBar(_ title: String) {
        self.title = title
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "cart"),
            style: .plain,
            target: self,
            action: #selector(openCartPage)
        )
    }

   
    
    @objc private func didTapAddToCart() {
        guard let product = product else { return }
        let cartVC = CartSheetViewController(product: product)
        cartVC.modalPresentationStyle = .pageSheet
        
        if let sheet = cartVC.sheetPresentationController {
            sheet.detents = [.custom { _ in 250 }]
            sheet.prefersGrabberVisible = true
        }

        // ✅ Tambahkan callback sukses
        cartVC.onAddToCartSuccess = { [weak self] in
            self?.showSuccessAlert()
        }

        cartVC.quantityChanged = { qty in
            print("Quantity updated: \(qty)")
        }

        present(cartVC, animated: true)
    }

    private func showSuccessAlert() {
        let alert = UIAlertController(title: "Success", message: "Item added to cart!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }


    @objc private func didTapBuyNow() {
        print("Buy Now tapped")
    }

    @objc private func openCartPage() {
        let cartVC = CartViewController()
        navigationController?.pushViewController(cartVC, animated: true)
    }
}

// MARK: - UI Helpers
private func createContainerView(color: UIColor = .systemBackground) -> UIView {
    let view = UIView()
    view.backgroundColor = color
    view.layer.cornerRadius = 10
    view.translatesAutoresizingMaskIntoConstraints = false
    return view
}

private func createLabel(font: UIFont, textColor: UIColor = .label, lines: Int = 0, alignment: NSTextAlignment = .left) -> UILabel {
    let label = UILabel()
    label.font = font
    label.textColor = textColor
    label.numberOfLines = lines
    label.textAlignment = alignment
    label.translatesAutoresizingMaskIntoConstraints = false
    return label
}
