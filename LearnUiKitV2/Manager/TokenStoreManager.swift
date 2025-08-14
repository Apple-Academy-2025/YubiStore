//
//  TokenStoreManager.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 14/08/25.
//

import Foundation
import Alamofire

final class TokenStore {
    static let shared = TokenStore()
    private init() {}
    var token: String?
}

final class AuthInterceptor: RequestInterceptor {
    func adapt(_ urlRequest: URLRequest,
               for session: Session,
               completion: @escaping (Result<URLRequest, Error>) -> Void) {
        var req = urlRequest
        if let token = TokenStore.shared.token {
            req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        completion(.success(req))
    }
}

