//
//  DeliveryAddressesVModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import SwiftUI

@MainActor
final class DeliveryAddressesViewModel: ObservableObject {

    @Published private(set) var addresses: [DeliveryAddress] = [
        DeliveryAddress(
            street: "Ölrainstraße 9",
            district: "Bregenz",
            region: "Vorarlberg",
            country: "Austria",
            postcode: "6900",
            fullName: "Maximillian Fischer",
            phoneNumber: "+43 123-456-7890",
            isDefault: true
        ),
        DeliveryAddress(
            street: "Wolfurterstraße 18",
            district: "Lauterach",
            region: "Vorarlberg",
            country: "Austria",
            postcode: "6900",
            fullName: "Maximillian Fischer",
            phoneNumber: "+43 123-456-7890",
            isDefault: false
        )
    ]

    @Published var showAddAddressSheet = false
    @Published var addressToEdit: DeliveryAddress?

    func startEditing(_ address: DeliveryAddress) {
        addressToEdit = address
    }

    func addAddress(_ newAddress: DeliveryAddress) {
        var finalAddress = newAddress
        if addresses.isEmpty { finalAddress.isDefault = true }
        addresses.append(finalAddress)
    }

    func updateAddress(_ updatedAddress: DeliveryAddress, replacing original: DeliveryAddress) {
        guard let index = addresses.firstIndex(where: { $0.id == original.id }) else { return }
        var updated = updatedAddress
        updated.isDefault = original.isDefault
        addresses[index] = updated
    }

    func selectDefault(_ selected: DeliveryAddress) {
        for index in addresses.indices {
            addresses[index].isDefault = (addresses[index].id == selected.id)
        }
    }

    func deleteAddress(_ address: DeliveryAddress) {
        addresses.removeAll { $0.id == address.id }
        if address.isDefault, let firstRemaining = addresses.first {
            selectDefault(firstRemaining)
        }
    }

    func deleteAddress(at offsets: IndexSet) {
        let wasDefaultDeleted = offsets.contains { addresses[$0].isDefault }
        addresses.remove(atOffsets: offsets)
        if wasDefaultDeleted, let firstRemaining = addresses.first {
            selectDefault(firstRemaining)
        }
    }
}
