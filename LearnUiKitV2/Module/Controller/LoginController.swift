//
//  LoginController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation

class LoginController {
    func login(username: String, password: String, completion: @escaping (Bool, String?) -> Void) {
        LoginManager.shared.login(username: username, password: password) { result in
            switch result {
            case .success(let response):
                // Simpan token
                UserDefaults.standard.set(response.token, forKey: "authToken")
                completion(true, nil)
            case .failure(let error):
                completion(false, error.localizedDescription)
            }
        }
    }
}
