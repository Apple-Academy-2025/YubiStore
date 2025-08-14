//
//  LoginManager.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation
import Alamofire

final class LoginManager {
    static let shared = LoginManager(); private init() {}
    private let baseURL = "https://fakestoreapi.com"
    private let session = Session(interceptor: AuthInterceptor())

    // tetap sama: completion Result<LoginResponse, Error>
    func login(username: String, password: String,
               completion: @escaping (Result<LoginResponse, Error>) -> Void) {

        let body = LoginRequest(username: username, password: password)

        session.request("\(baseURL)/auth/login",
                        method: .post,
                        parameters: body,
                        encoder: JSONParameterEncoder.default,
                        headers: ["Content-Type": "application/json"])
            .validate()
            .responseDecodable(of: LoginResponse.self) { res in
                switch res.result {
                case .success(let data):
                    // TokenStore.shared.token = data.token   // kalau ada token
                    completion(.success(data))
                case .failure(let err):
                    completion(.failure(err))
                }
            }
    }

    // Versi async/await (opsional)
    func login(username: String, password: String) async throws -> LoginResponse {
        let body = LoginRequest(username: username, password: password)
        return try await session.request("\(baseURL)/auth/login",
                                         method: .post,
                                         parameters: body,
                                         encoder: JSONParameterEncoder.default)
            .validate()
            .serializingDecodable(LoginResponse.self)
            .value
    }
}

