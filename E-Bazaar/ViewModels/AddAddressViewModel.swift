//
//  AddAddressViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import SwiftUI

@MainActor
final class AddAddressViewModel: ObservableObject {

    @Published var countryName: String?
    @Published var region: String?
    @Published var district: String?
    @Published var street = ""
    @Published var postcode = ""
    @Published var fullName = ""
    @Published var phoneNumber = ""

    @Published var isPickingCountry = false
    @Published var isPickingRegion = false
    @Published var isPickingDistrict = false

    private let addressToEdit: DeliveryAddress?

    init(addressToEdit: DeliveryAddress? = nil) {
        self.addressToEdit = addressToEdit

        if let address = addressToEdit {
            countryName = address.country
            region = address.region
            district = address.district
            street = address.street
            postcode = address.postcode
            fullName = address.fullName

            let code = LocationSampleData.countries.first { $0.name == address.country }?.dialCode ?? "+48"
            let prefix = "\(code) "
            phoneNumber = address.phoneNumber.hasPrefix(prefix)
                ? String(address.phoneNumber.dropFirst(prefix.count))
                : address.phoneNumber
        }
    }

    var isEditing: Bool { addressToEdit != nil }
    var navigationTitle: String { isEditing ? "Edit address" : "Add address" }
    var saveButtonTitle: String { isEditing ? "Save changes" : "Add address" }

    var selectedCountry: Country? {
        LocationSampleData.countries.first { $0.name == countryName }
    }

    var dialCode: String {
        selectedCountry?.dialCode ?? "+48"
    }

    var availableCountries: [String] {
        LocationSampleData.countries.map(\.name)
    }

    var availableRegions: [String] {
        guard let selectedCountry else { return [] }
        return LocationSampleData.regions(for: selectedCountry)
    }

    var availableDistricts: [String] {
        guard let region else { return [] }
        return LocationSampleData.districts(for: region)
    }

    var isValid: Bool {
        countryName != nil && region != nil && district != nil &&
        !street.trimmingCharacters(in: .whitespaces).isEmpty &&
        !postcode.trimmingCharacters(in: .whitespaces).isEmpty &&
        !fullName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !phoneNumber.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func countryDidChange() {
        region = nil
        district = nil
    }

    func regionDidChange() {
        district = nil
    }

    func buildAddress() -> DeliveryAddress {
        DeliveryAddress(
            id: addressToEdit?.id ?? UUID(),
            street: street.trimmingCharacters(in: .whitespaces),
            district: district ?? "",
            region: region ?? "",
            country: countryName ?? "",
            postcode: postcode.trimmingCharacters(in: .whitespaces),
            fullName: fullName.trimmingCharacters(in: .whitespaces),
            phoneNumber: "\(dialCode) \(phoneNumber.trimmingCharacters(in: .whitespaces))",
            isDefault: addressToEdit?.isDefault ?? false
        )
    }
}
