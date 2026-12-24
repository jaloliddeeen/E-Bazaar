//
//  HomeModels.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

struct BannerItem: Identifiable {
    let id: UUID
    let title: String
    let colors: [Color]

    init(id: UUID = UUID(), title: String, colors: [Color]) {
        self.id = id
        self.title = title
        self.colors = colors
    }
}

struct ProductCategory: Identifiable, Hashable {
    let id: UUID
    let name: String
    let emoji: String

    init(id: UUID = UUID(), name: String, emoji: String) {
        self.id = id
        self.name = name
        self.emoji = emoji
    }
}

struct Product: Identifiable, Hashable {
    let id: UUID
    let name: String
    let imageName: String
    let currentPrice: Double
    let originalPrice: Double
    let rating: Double
    let purchaseCount: Int
    let discount: String
    let isTop: Bool

    init(
        id: UUID = UUID(),
        name: String,
        imageName: String,
        currentPrice: Double,
        originalPrice: Double,
        rating: Double,
        purchaseCount: Int,
        discount: String,
        isTop: Bool
    ) {
        self.id = id
        self.name = name
        self.imageName = imageName
        self.currentPrice = currentPrice
        self.originalPrice = originalPrice
        self.rating = rating
        self.purchaseCount = purchaseCount
        self.discount = discount
        self.isTop = isTop
    }
}
