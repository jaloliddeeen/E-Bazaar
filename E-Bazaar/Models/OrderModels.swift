//
//  OrderModels.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import SwiftUI

enum OrderTab: String, CaseIterable, Identifiable, Codable {
    case active = "Active"
    case archive = "Archive"
    case dispute = "Dispute"

    var id: String { rawValue }
}

enum OrderStatus: String, CaseIterable, Codable {
    case initialPreparation = "Initial preparation"
    case processingPayment = "Processing the payment"
    case waitingForPayment = "Waiting for payment"
    case delivered = "Delivered"
    case disputed = "Disputed"
    case cancelled = "Cancelled"

    var tintColor: Color {
        switch self {
        case .initialPreparation:
            return Color.accentColor
        case .processingPayment:
            return .blue
        case .waitingForPayment:
            return .orange
        case .delivered:
            return .green
        case .cancelled, .disputed:
            return .red
        }
    }
}

struct OrderItem: Identifiable, Hashable, Codable {
    var id = UUID()
    let title: String
    let price: Double
    let quantity: Int
    let color: String
    let size: String
    let imageName: String
}

struct CustomerOrder: Identifiable, Hashable, Codable {
    let id: String
    let status: OrderStatus
    let statusDescription: String
    let estimatedDelivery: String
    let deliveryAddress: String
    let tab: OrderTab
    let items: [OrderItem]
    let discount: Double
    let deliveryCost: Double
    var deliveryDateString: String? = nil
    var trackingNumber: String? = nil

    var subtotal: Double {
        items.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }

    var totalProductsCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var overallTotal: Double {
        subtotal - discount + deliveryCost
    }
}
