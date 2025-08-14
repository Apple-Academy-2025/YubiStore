//
//  homepage.swift
//  LearnUiKit
//
//  Created by Muhamad Alif Anwar on 19/07/25.
//

import UIKit

class HomepageViewController: UIViewController {
    
    private let viewModel = HomepageController()
    private var productListVC: ProductListViewController!
    private let categoryStackView = UIStackView()
    private var categoryButtons: [UIButton] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewModel()
        view.backgroundColor = .systemBackground
        setupNavigationBar()
        setupCategoryBar()
        setupProductList()
        viewModel.loadProducts()
    }
    
    private func setupViewModel() {
        viewModel.onProductsUpdated = { [weak self] products in
            self?.productListVC.updateProducts(products)
        }
        viewModel.onCategoriesUpdated = { [weak self] selected in
            self?.updateCategoryUI(selected)
        }
    }
    
    private func setupNavigationBar() {
        let navTitleView = NavigationTitleView(logoName: "logo", title: "YubiStore")
        navTitleView.cartButton.addTarget(self, action: #selector(openCartPage), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: navTitleView)
        
        // Tambah icon profil di kanan atas
        let profileImage = UIImage(systemName: "person.crop.circle")?.withRenderingMode(.alwaysOriginal)
        let profileButton = UIBarButtonItem(image: profileImage, style: .plain, target: nil, action: nil)
        
        // Dropdown menu
        let logoutAction = UIAction(title: "Logout", image: UIImage(systemName: "rectangle.portrait.and.arrow.right"), attributes: .destructive) { [weak self] _ in
            self?.handleLogout()
        }

        profileButton.menu = UIMenu(title: "", children: [logoutAction])
        profileButton.primaryAction = nil
        navigationItem.rightBarButtonItem = profileButton
        
        let navBar = navigationController?.navigationBar
        navBar?.tintColor = .black
        navigationItem.hidesBackButton = true
    }
    
    private func handleLogout() {
        UserDefaults.standard.set(false, forKey: "isLoggedIn")

        // Reset ke Login Page
        let loginVC = LoginPageViewController()
        let nav = UINavigationController(rootViewController: loginVC)
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: true)
    }


    
    @objc private func openCartPage() {
        let cartVC = CartViewController()
        navigationController?.pushViewController(cartVC, animated: true)
    }
    
    private func setupCategoryBar() {
        categoryStackView.axis = .horizontal
        categoryStackView.spacing = 10
        categoryStackView.alignment = .center
        categoryStackView.translatesAutoresizingMaskIntoConstraints = false
        
        for category in viewModel.categories {
            let button = UIButton(type: .system)
            button.setTitle(category, for: .normal)
            button.setTitleColor(.black, for: .normal)
            button.backgroundColor = category == "All" ? .accent : .clear
            button.layer.cornerRadius = 12
            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.black.cgColor
            button.contentEdgeInsets = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
            button.addTarget(self, action: #selector(categoryTapped(_:)), for: .touchUpInside)
            categoryStackView.addArrangedSubview(button)
            categoryButtons.append(button)
        }
        
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(categoryStackView)
        view.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            scrollView.heightAnchor.constraint(equalToConstant: 40),
            
            categoryStackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            categoryStackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            categoryStackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            categoryStackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            categoryStackView.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
    }
    
    private func setupProductList() {
        productListVC = ProductListViewController()
        addChild(productListVC)
        view.addSubview(productListVC.view)
        productListVC.didMove(toParent: self)
        
        productListVC.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            productListVC.view.topAnchor.constraint(equalTo: categoryStackView.bottomAnchor, constant: 10),
            productListVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            productListVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            productListVC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    @objc private func categoryTapped(_ sender: UIButton) {
        guard let category = sender.titleLabel?.text else { return }
        viewModel.toggleCategory(category)
    }
    
    private func updateCategoryUI(_ selected: Set<String>) {
        for button in categoryButtons {
            let title = button.titleLabel?.text ?? ""
            button.backgroundColor = selected.contains(title) ? .accent : .clear
        }
    }
}


