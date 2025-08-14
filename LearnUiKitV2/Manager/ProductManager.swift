//
//  ProductManager.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation
import Alamofire

final class ProductManager {
    static let shared = ProductManager(); private init() {}
    private let baseURL = "https://fakestoreapi.com"
    private let session = Session(interceptor: AuthInterceptor())

    func fetchProducts(completion: @escaping (Result<[ProductModel], Error>) -> Void) {
        session.request("\(baseURL)/products", method: .get)
            .validate()
            .responseDecodable(of: [ProductModel].self) { res in
                switch res.result {
                case .success(let items): completion(.success(items))
                case .failure(let err):   completion(.failure(err))
                }
            }
    }

    func fetchProductDetail(productId: Int,
                            completion: @escaping (Result<ProductModel, Error>) -> Void) {
        session.request("\(baseURL)/products/\(productId)", method: .get)
            .validate()
            .responseDecodable(of: ProductModel.self) { res in
                switch res.result {
                case .success(let item): completion(.success(item))
                case .failure(let err):  completion(.failure(err))
                }
            }
    }

    // Versi async/await (opsional)
    func fetchProducts() async throws -> [ProductModel] {
        try await session.request("\(baseURL)/products")
            .validate()
            .serializingDecodable([ProductModel].self)
            .value
    }

    func fetchProductDetail(productId: Int) async throws -> ProductModel {
        try await session.request("\(baseURL)/products/\(productId)")
            .validate()
            .serializingDecodable(ProductModel.self)
            .value
    }
}


