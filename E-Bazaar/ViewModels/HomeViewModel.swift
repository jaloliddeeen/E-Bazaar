//
//  HomeViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var banners: [BannerItem] = []
    @Published private(set) var categories: [ProductCategory] = []
    @Published private(set) var products: [Product] = []
    @Published private(set) var isLoadingMore = false
    @Published private(set) var canLoadMore = true

    private let pageSize = 8
    private let maxProducts = 24

    init() {
        loadInitialData()
    }

    func loadInitialData() {
        banners = [
            BannerItem(
                title: "Music sounds better in headphones",
                colors: [.pink, .purple]
            )
        ]

        categories = [
            ProductCategory(name: "Books", emoji: "📚"),
            ProductCategory(name: "Home", emoji: "🏠"),
            ProductCategory(name: "Kids' Toys", emoji: "🧸"),
            ProductCategory(name: "Clothes", emoji: "👕"),
            ProductCategory(name: "Gadgets", emoji: "📱"),
            ProductCategory(name: "Shoes", emoji: "👟"),
            ProductCategory(name: "Beauty", emoji: "💄"),
            ProductCategory(name: "Sports", emoji: "⚽️")
        ]

        products = Self.sampleProducts()
        canLoadMore = products.count < maxProducts
    }

    func loadMoreProducts() {
        guard !isLoadingMore, canLoadMore else { return }
        isLoadingMore = true

        // Replace this block with your real API/service call later
        Task {
            try? await Task.sleep(nanoseconds: 600_000_000)
            let more = Array(Self.sampleProducts().prefix(pageSize))
            products.append(contentsOf: more)
            canLoadMore = products.count < maxProducts
            isLoadingMore = false
        }
    }

    private static func sampleProducts() -> [Product] {
        [
            Product(name: "ABS Home Theater Systems Remote Control...", imageName: "product1", currentPrice: 430.0, originalPrice: 489.0, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: true),
            Product(name: "Men’s Water Resistant Windbreaker with Stand Collar", imageName: "product5", currentPrice: 48.99, originalPrice: 58.99, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: true),
            Product(name: "Gaming Chair Ergonomic Office Seat...", imageName: "product3", currentPrice: 145.99, originalPrice: 189.99, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: true),
            Product(name: "Cross-country adidas Men's hoodie SUPER...", imageName: "product4", currentPrice: 92.30, originalPrice: 139.99, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: true),
            Product(name: "ABS Home Theater Systems Remote Control...", imageName: "product1", currentPrice: 430.0, originalPrice: 489.0, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: true),
            Product(name: "Children smart watch Smart, smart watch for...", imageName: "product2", currentPrice: 19.99, originalPrice: 27.55, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: false),
            Product(name: "Gaming Chair Ergonomic Office Seat...", imageName: "product3", currentPrice: 145.99, originalPrice: 189.99, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: false),
            Product(name: "Cross-country adidas Men's hoodie SUPER...", imageName: "product4", currentPrice: 92.30, originalPrice: 139.99, rating: 4.8, purchaseCount: 25, discount: "-12%", isTop: false)
        ]
    }
}
