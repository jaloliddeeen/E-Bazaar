//
//  OrderViewModels.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import SwiftUI

@MainActor
final class OrderListViewModel: ObservableObject {

    @Published var selectedTab: OrderTab = .active
    @Published private(set) var orders: [CustomerOrder] = [
        CustomerOrder(
            id: "4241",
            status: .initialPreparation,
            statusDescription: "The seller has confirmed your order – he is already collecting the parcel",
            estimatedDelivery: "Until October 23",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Vorarlberg, Austria, 6900",
            tab: .active,
            items: [
                OrderItem(title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters", price: 10.99, quantity: 1, color: "Black", size: "36-48", imageName: "mug.fill")
            ],
            discount: 0.56,
            deliveryCost: 16.78
        ),
        CustomerOrder(
            id: "0987",
            status: .processingPayment,
            statusDescription: "We are verifying your transaction with your bank.",
            estimatedDelivery: "Until October 25",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Austria",
            tab: .active,
            items: [
                OrderItem(title: "Wireless Bluetooth Headphones", price: 45.00, quantity: 1, color: "Silver", size: "One Size", imageName: "headphones")
            ],
            discount: 5.00,
            deliveryCost: 0.00
        ),
        CustomerOrder(
            id: "458926",
            status: .waitingForPayment,
            statusDescription: "Please complete the checkout before your reservation expires.",
            estimatedDelivery: "Until October 27",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Austria",
            tab: .active,
            items: [
                OrderItem(title: "Smart Watch Series 8", price: 199.99, quantity: 1, color: "Midnight", size: "45mm", imageName: "applewatch")
            ],
            discount: 0.00,
            deliveryCost: 10.00
        ),
        CustomerOrder(
            id: "458924",
            status: .delivered,
            statusDescription: "The order has been delivered to the post office",
            estimatedDelivery: "May 13",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Vorarlberg, Austria, 6900",
            tab: .archive,
            items: [
                OrderItem(title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters", price: 10.99, quantity: 1, color: "Black", size: "36-40", imageName: "mug.fill"),
                OrderItem(title: "Pled EMA AD-0881 100% akril, 150*200", price: 22.99, quantity: 5, color: "Black", size: "36-40", imageName: "bed.double.fill")
            ],
            discount: 0.56,
            deliveryCost: 16.78,
            deliveryDateString: "Delivered on 22.09.2023",
            trackingNumber: "RA2335846384LB"
        ),
        CustomerOrder(
            id: "458925",
            status: .disputed,
            statusDescription: "A dispute has been opened for this order.",
            estimatedDelivery: "September 15",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Austria",
            tab: .archive,
            items: [
                OrderItem(title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters", price: 10.99, quantity: 1, color: "Black", size: "36-40", imageName: "mug.fill")
            ],
            discount: 0.00,
            deliveryCost: 10.00,
            deliveryDateString: "Disputed",
            trackingNumber: "RA2335846385LB"
        ),
        CustomerOrder(
            id: "458927",
            status: .delivered,
            statusDescription: "Package safely dropped at reception.",
            estimatedDelivery: "August 20",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Austria",
            tab: .archive,
            items: [
                OrderItem(title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters", price: 10.99, quantity: 1, color: "Black", size: "36-40", imageName: "mug.fill")
            ],
            discount: 2.00,
            deliveryCost: 5.00,
            deliveryDateString: "Delivered on 22.09.2023",
            trackingNumber: "RA2335846386LB"
        )
    ]

    var filteredOrders: [CustomerOrder] {
        orders.filter { $0.tab == selectedTab }
    }

    var activeOrdersCount: Int {
        orders.filter { $0.tab == .active }.count
    }
}

@MainActor
final class OrderDetailViewModel: ObservableObject {

    let order: CustomerOrder

    @Published var showCancelConfirmation = false
    @Published var showDisputeConfirmation = false
    @Published var copiedTrackingNumber = false
    @Published var showOpenDisputeSheet = false
    @Published var showCancelDisputeConfirmation = false
    @Published var showResolveDisputeConfirmation = false

    @Published private(set) var isDisputed: Bool

    init(order: CustomerOrder) {
        self.order = order
        self.isDisputed = (order.status == .disputed)
    }

    func copyTrackingNumber() {
        guard let tracking = order.trackingNumber else { return }
        UIPasteboard.general.string = tracking
        copiedTrackingNumber = true
    }

    func markDisputed() {
        isDisputed = true
    }

    func closeDispute() {
        isDisputed = false
    }

    func repeatOrder() {
        // Adds items back to Cart
    }

    func rateProduct() {
        // Opens product rating view/sheet
    }
}
