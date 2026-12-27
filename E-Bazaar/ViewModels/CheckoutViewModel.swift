//
//  CheckoutViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import SwiftUI

@MainActor
final class CheckoutViewModel: ObservableObject {

    let total: Double

    @Published var navigateToAddAddress = false
    @Published var navigateToAddCard = false
    @Published var deliveryAddress: DeliveryAddress? = nil
    @Published var paymentCard: PaymentCard? = nil
    @Published var checkoutStatus: CheckoutStatus? = nil

    init(total: Double) {
        self.total = total
    }

    var canConfirm: Bool {
        deliveryAddress != nil && paymentCard != nil
    }

    func saveAddress(_ address: DeliveryAddress) {
        deliveryAddress = address
    }

    func saveCard(_ card: PaymentCard) {
        paymentCard = card
    }

    func dismissStatus() {
        checkoutStatus = nil
    }

    func processPaymentSimulation() {
        guard canConfirm else { return }
        checkoutStatus = .awaiting

        Task {
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            checkoutStatus = .success(estimatedDelivery: "Nov 23, 2027")
        }
    }

    func completeOrderAndNavigateToHome(cart: CartStore, router: AppRouter) {
        checkoutStatus = nil
        cart.clearCart()
        router.cartPath = NavigationPath()
        router.isShowingCheckout = false
        router.selectedTab = 0
    }

    func completeOrderAndNavigateToOrders(cart: CartStore, router: AppRouter) {
        checkoutStatus = nil
        cart.clearCart()
        router.cartPath = NavigationPath()
        router.selectedTab = 4
    }
}
