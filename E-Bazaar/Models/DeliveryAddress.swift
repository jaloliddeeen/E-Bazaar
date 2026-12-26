//
//  DeliveryAddress.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import Foundation

struct DeliveryAddress: Hashable, Identifiable, Codable {
    var id: UUID = UUID()
    let street: String
    let district: String
    let region: String
    let country: String
    let postcode: String
    let fullName: String
    let phoneNumber: String
    var isDefault: Bool = false

    var formattedString: String {
        "\(street), \(district), \(region), \(country), \(postcode)"
    }
}
