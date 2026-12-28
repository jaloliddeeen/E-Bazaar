//
//  LinkedCardsViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import SwiftUI

@MainActor
final class LinkedCardsViewModel: ObservableObject {

    @Published private(set) var cards: [CreditCard] = [
        CreditCard(brand: "Visa", last4: "3421", expiry: "08/30", isDefault: true),
        CreditCard(brand: "Mastercard", last4: "4211", expiry: "01/32", isDefault: false)
    ]
    @Published var selectedCardForAction: CreditCard? = nil
    @Published var showAddCardSheet = false

    func selectForAction(_ card: CreditCard) {
        selectedCardForAction = card
    }

    func setDefaultCard(_ targetCard: CreditCard) {
        for i in cards.indices {
            cards[i].isDefault = (cards[i].id == targetCard.id)
        }
    }
               
    func deleteCard(_ targetCard: CreditCard) {
        cards.removeAll { $0.id == targetCard.id }
        if targetCard.isDefault, let firstRemaining = cards.first {
            setDefaultCard(firstRemaining)
        }
    }

    func addCard(_ paymentCard: PaymentCard) {
        let digits = paymentCard.cardNumber.filter { $0.isNumber }
        let brand = digits.hasPrefix("4") ? "Visa" : "Mastercard"
        let newCard = CreditCard(
            brand: brand,
            last4: paymentCard.lastFourDigits,
            expiry: paymentCard.expirationDate,
            isDefault: cards.isEmpty
        )
        cards.append(newCard)
    }
}
