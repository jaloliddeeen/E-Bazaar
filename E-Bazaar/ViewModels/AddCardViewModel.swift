//
//  AddCardViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import SwiftUI

@MainActor
final class AddCardViewModel: ObservableObject {

    @Published var cardNumber = ""
    @Published var expirationDate = ""
    @Published var cvc = ""
    @Published var saveCard = true

    var isValid: Bool {
        let cleanCardNumber = cardNumber.filter { $0.isNumber }
        return cleanCardNumber.count >= 15 && !expirationDate.isEmpty && cvc.count >= 3
    }

    var cardBrand: String? {
        let digits = cardNumber.filter { $0.isNumber }
        if digits.hasPrefix("4") { return "Visa" }
        if digits.hasPrefix("5") { return "MasterCard" }
        return nil
    }

    func updateCardNumber(_ input: String) {
        let formatted = formatCardNumber(input)
        if cardNumber != formatted {
            cardNumber = formatted
        }
    }

    func updateCVC(_ input: String) {
        let digits = input.filter { $0.isNumber }
        let formatted = String(digits.prefix(3))
        if cvc != formatted {
            cvc = formatted
        }
    }

    func buildCard() -> PaymentCard {
        PaymentCard(
            cardNumber: cardNumber,
            expirationDate: expirationDate,
            cvc: cvc,
            saveForFuture: saveCard
        )
    }

    private func formatCardNumber(_ input: String) -> String {
        let digits = input.filter { $0.isNumber }
        var result = ""
        for (index, character) in digits.enumerated() {
            if index > 0 && index % 4 == 0 && index < 16 {
                result.append(" ")
            }
            if index < 16 {
                result.append(character)
            }
        }
        return result
    }
}
