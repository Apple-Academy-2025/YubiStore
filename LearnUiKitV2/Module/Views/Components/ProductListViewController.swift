//
//  ProductListViewController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 23/07/25.
//

import UIKit

class ProductListViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {
    
    private let productController = ProductController()
    private var products: [ProductModel] = []
    private var collectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupCollectionView()
        fetchAllProducts()
    }
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(ProductCollectionViewCell.self, forCellWithReuseIdentifier: ProductCollectionViewCell.identifier)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .systemBackground
        
        // Padding kanan kiri (horizontal) dan atas bawah
        collectionView.contentInset = UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12)
        
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func fetchAllProducts() {
        productController.getAllProducts { [weak self] products, error in
            if let products = products {
                self?.products = products
                self?.collectionView.reloadData()
            } else {
                print("Error fetching products: \(error ?? "Unknown error")")
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ProductCollectionViewCell.identifier,
            for: indexPath
        ) as? ProductCollectionViewCell else { return UICollectionViewCell() }
        cell.configure(with: products[indexPath.row])
        return cell
    }
}

extension ProductListViewController: UICollectionViewDelegateFlowLayout {
    
    func updateProducts(_ newProducts: [ProductModel]) {
        self.products = newProducts
        // reload tampilan
        collectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 12
        let spacing: CGFloat = 10
        let availableWidth = collectionView.frame.width - (padding * 2) - spacing
        let width = availableWidth / 2
        return CGSize(width: width, height: 180)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedProduct = products[indexPath.row]
        let detailVC = DetailProductViewController(productId: selectedProduct.id)
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    
}
