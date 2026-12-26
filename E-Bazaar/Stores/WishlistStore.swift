//
//  WishlistStore.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import Foundation

final class WishlistStore: ObservableObject {
    @Published private(set) var products: [UUID: Product] = [:]
    
    var items: [Product] {
        Array(products.values)
    }
    
    func contains(_ product: Product) -> Bool {
        products[product.id] != nil
    }
    
    func add(_ product: Product) {
        products[product.id] = product
    }

    func remove(_ product: Product) {
        products[product.id] = nil
    }

    func toggle(_ product: Product) {
        if contains(product) {
            remove(product)
        } else {
            add(product)
        }
    }
}
