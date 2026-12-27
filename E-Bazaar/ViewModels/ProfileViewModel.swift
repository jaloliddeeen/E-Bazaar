//
//  ProfileViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import SwiftUI

@MainActor
final class ProfileViewModel: ObservableObject {

    // UPDATE: Moved from hardcoded text and @State in ProfileView
    @Published var userProfile = UserProfile(
        name: "Michael",
        surname: "Jackson",
        phoneNumber: "+48 938-231-211",
        email: "michaeljackson@gmail.com"
    )
    @Published var unreadMessagesCount = 1
    @Published var savedAddressesCount = 2
    @Published var linkedCardsCount = 2
    @Published private(set) var activeOrders: [CustomerOrder] = []

    init() {
        loadInitialData()
    }

    func loadInitialData() {
        activeOrders = [
            CustomerOrder(
                id: "6352",
                status: .initialPreparation,
                statusDescription: "The seller has confirmed your order – he is already collecting the parcel",
                estimatedDelivery: "Until October 23",
                deliveryAddress: "Ölrainstraße 9, Bregenz, Vorarlberg, Austria, 6900",
                tab: .active,
                items: [
                    OrderItem(
                        title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters",
                        price: 10.99,
                        quantity: 1,
                        color: "Black",
                        size: "36-48",
                        imageName: "mug.fill"
                    )
                ],
                discount: 0.56,
                deliveryCost: 16.78
            )
        ]
    }

    func updateProfile(_ updated: UserProfile) {
        userProfile = updated
    }
}

@MainActor
final class SettingsViewModel: ObservableObject {

    @Published var name: String
    @Published var surname: String
    @Published var phoneNumber: String
    @Published var email: String

    init(profile: UserProfile) {
        self.name = profile.name
        self.surname = profile.surname
        self.phoneNumber = profile.phoneNumber
        self.email = profile.email
    }

    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !email.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func buildProfile() -> UserProfile {
        UserProfile(
            name: name.trimmingCharacters(in: .whitespaces),
            surname: surname.trimmingCharacters(in: .whitespaces),
            phoneNumber: phoneNumber.trimmingCharacters(in: .whitespaces),
            email: email.trimmingCharacters(in: .whitespaces)
        )
    }
}
