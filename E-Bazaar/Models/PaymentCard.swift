//
//  PaymentCard.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import Foundation

struct PaymentCard: Hashable, Codable {
    let cardNumber: String
    let expirationDate: String
    let cvc: String
    let saveForFuture: Bool

    var lastFourDigits: String {
        let digits = cardNumber.filter { $0.isNumber }
        return digits.count >= 4 ? String(digits.suffix(4)) : digits
    }
}
