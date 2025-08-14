//
//  ProductController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation

class ProductController {
    func getAllProducts(completion: @escaping ([ProductModel]?, String?) -> Void) {
        ProductManager.shared.fetchProducts { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let products):
                    completion(products, nil)
                case .failure(let error):
                    completion(nil, error.localizedDescription)
                }
            }
        }
    }
    
    func getProductDetail(id: Int, completion: @escaping (ProductModel?, String?) -> Void) {
        ProductManager.shared.fetchProductDetail(productId: id) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let product):
                    completion(product, nil)
                case .failure(let error):
                    completion(nil, error.localizedDescription)
                }
            }
        }
    }
}

