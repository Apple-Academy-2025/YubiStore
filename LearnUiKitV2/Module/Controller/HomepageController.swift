//
//  HomepageController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 31/07/25.
//

import Foundation

class HomepageController {
    
    // Semua kategori
    let categories = ["All", "Men", "Women", "Jewelery", "Electronics"]
    
    private(set) var allProducts: [ProductModel] = []
    private(set) var filteredProducts: [ProductModel] = []
    private(set) var selectedCategories: Set<String> = ["All"]
    
    // Callback ke ViewController
    var onProductsUpdated: (([ProductModel]) -> Void)?
    var onCategoriesUpdated: ((Set<String>) -> Void)?
    
    func loadProducts() {
        ProductManager.shared.fetchProducts { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let products):
                    self?.allProducts = products
                    self?.applyFilter()
                case .failure(let error):
                    print("Gagal memuat produk:", error.localizedDescription)
                }
            }
        }
    }
    
    func toggleCategory(_ category: String) {
        if category == "All" {
            selectedCategories = ["All"]
        } else {
            if selectedCategories.contains(category) {
                selectedCategories.remove(category)
            } else {
                selectedCategories.insert(category)
            }
            selectedCategories.remove("All")
            
            let otherCategories = categories.filter { $0 != "All" }
            if Set(otherCategories).isSubset(of: selectedCategories) {
                selectedCategories = ["All"]
            }
        }
        
        // Reset jika kosong
        if selectedCategories.isEmpty {
            selectedCategories = ["All"]
        }
        
        onCategoriesUpdated?(selectedCategories)
        applyFilter()
    }
    
    private func mapCategory(_ name: String) -> String {
        switch name.lowercased() {
        case "men": return "men's clothing"
        case "women": return "women's clothing"
        default: return name.lowercased()
        }
    }

    
    private func applyFilter() {
        if selectedCategories.contains("All") {
            filteredProducts = allProducts
        } else {
            let mappedCategories = selectedCategories.map { mapCategory($0) }
            filteredProducts = allProducts.filter { product in
                mappedCategories.contains(product.category.lowercased())
            }
        }

        onProductsUpdated?(filteredProducts)
    }

}

