//
//  ProductDetailsViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

@MainActor
final class ProductDetailsViewModel: ObservableObject {

    let product: Product

    @Published var selectedColor = "Grey"
    @Published var selectedSize = "M"
    @Published var quantity = 1

    let colors = ["Grey", "Black", "Green"]
    let sizes = ["S", "M", "L", "XL", "XXL", "XXXL"]
    let quantityRange = 1...10

    let description = "A versatile, comfortable product designed for everyday use. Choose your preferred color and size before adding it to the cart."
    let specifications = [
        ProductSpecification(title: "Material", value: "Premium blend"),
        ProductSpecification(title: "Delivery", value: "14 days")
    ]
    let sellerName = "Super gadgets"

    init(product: Product) {
        self.product = product
    }

    var shareText: String {
        "Check out \(product.name) for $\(String(format: "%.2f", product.currentPrice))."
    }

    func selectSize(_ size: String) {
        selectedSize = size
    }

    func toggleCart(in cart: CartStore) {
        cart.toggle(product, quantity: quantity)
    }
}
