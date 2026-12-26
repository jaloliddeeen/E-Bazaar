//
//  ShopCategory.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import Foundation

struct ShopCategory: Identifiable, Hashable {
    let id: String
    let name: String
    let emoji: String
}

enum CategorySampleData {
    private static let homeNames = [
        "Stainless steel whistling kettle",
        "Soft cotton throw blanket",
        "Bamboo kitchen organizer",
        "Ceramic dinnerware set"
    ]

    private static let allProducts: [Product] = {
        (0..<12).map { index in
            Product(
                name: homeNames[index % homeNames.count],
                imageName: "product\((index % 4) + 1)",
                currentPrice: [10.99, 22.99, 18.49, 34.99][index % 4],
                originalPrice: [15.99, 29.99, 24.99, 44.99][index % 4],
                rating: 4.6,
                purchaseCount: 25,
                discount: "-12%",
                isTop: index.isMultiple(of: 3)
            )
        }
    }()

    static func products(for category: ShopCategory) -> [Product] {
        allProducts
    }
}
