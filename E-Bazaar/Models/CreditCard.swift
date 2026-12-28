//
//  CreditCard.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import Foundation

struct CreditCard: Identifiable, Hashable, Codable {
    var id = UUID()
    let brand: String
    let last4: String
    let expiry: String
    var isDefault: Bool

    var displayNumber: String {
        "\(brand) **** \(last4)"
    }
}
