//
//  CartViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import SwiftUI

@MainActor
final class CartViewModel: ObservableObject {

    @Published var isShowingCheckout = false

    func isEmpty(cart: CartStore) -> Bool {
        cart.lineItems.isEmpty
    }

    func canCheckout(cart: CartStore) -> Bool {
        !cart.selectedLineItems.isEmpty
    }

    func summaryRows(from cart: CartStore) -> [CartSummaryRow] {
        [
            CartSummaryRow(title: "Products (\(cart.selectedItemCount))", value: cart.subTotal),
            CartSummaryRow(title: "Discount", value: -cart.discount),
            CartSummaryRow(title: "Delivery cost", value: cart.deliveryCost),
            CartSummaryRow(title: "Overall", value: cart.overall, isBold: true)
        ]
    }

    func proceedToCheckout(cart: CartStore) {
        guard canCheckout(cart: cart) else { return }
        isShowingCheckout = true
    }

    func remove(_ product: Product, from cart: CartStore) {
        cart.remove(product)
    }
}
