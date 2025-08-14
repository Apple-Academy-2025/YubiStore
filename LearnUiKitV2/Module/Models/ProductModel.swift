//
//  Products.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 23/07/25.
//


import Foundation

struct ProductRating: Codable {
    let rate: Double
    let count: Int
}

struct ProductModel: Codable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let imageURL: String
    let rating: ProductRating
    
    enum CodingKeys: String, CodingKey {
          case id, title, price, description, category, rating
          case imageURL = "image"
      }
}
