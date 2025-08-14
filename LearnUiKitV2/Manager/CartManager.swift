//
//  CartManager.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import Foundation

class CartManager {
    
    static let shared = CartManager()
    private init() {}
    
    private(set) var cartItems : [ProductModel] = []
    
    func addItem(_ product : ProductModel){
        cartItems.append(product)
    }
    
    func removeItem(at index : Int){
        cartItems.remove(at: index)
    }
    
    func clearCart(){
        cartItems.removeAll()
    }
}
