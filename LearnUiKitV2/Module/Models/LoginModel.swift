//
//  LoginModel.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation

struct LoginRequest : Codable {
    let username : String
    let password : String
}

struct LoginResponse : Codable {
    let token : String
}
