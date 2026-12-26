//
//  CartModels.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import Foundation

enum CartRoute: Hashable {
    case checkout(total: Double)
}

struct CartSummaryRow: Identifiable {
    let id = UUID()
    let title: String
    let value: Double
    var isBold: Bool = false
}
