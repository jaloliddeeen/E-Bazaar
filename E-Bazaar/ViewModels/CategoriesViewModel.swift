//
//  CategoriesViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

@MainActor
final class CategoriesViewModel: ObservableObject {

    @Published var searchText = ""

    let categories: [ShopCategory] = [
        ShopCategory(id: "books", name: "Books", emoji: "📚"),
        ShopCategory(id: "home", name: "Home & Kitchen", emoji: "🏠"),
        ShopCategory(id: "toys", name: "Kids’ Toys", emoji: "🧸"),
        ShopCategory(id: "clothes", name: "Clothes", emoji: "👕"),
        ShopCategory(id: "gadgets", name: "Gadgets", emoji: "📱"),
        ShopCategory(id: "shoes", name: "Shoes", emoji: "👟"),
        ShopCategory(id: "beauty", name: "Beauty", emoji: "💄"),
        ShopCategory(id: "sports", name: "Sports", emoji: "⚽️"),
        ShopCategory(id: "baby", name: "For Babies", emoji: "👶"),
        ShopCategory(id: "pets", name: "Pet Supplies", emoji: "🐾"),
        ShopCategory(id: "games", name: "Video Games", emoji: "🎮"),
        ShopCategory(id: "tools", name: "Tools", emoji: "🛠️"),
        ShopCategory(id: "health", name: "Healthcare", emoji: "🩺"),
        ShopCategory(id: "auto", name: "For Auto", emoji: "🚗"),
        ShopCategory(id: "fishing", name: "Fishing", emoji: "🎣"),
        ShopCategory(id: "food", name: "Food", emoji: "🥬"),
        ShopCategory(id: "hygiene", name: "Hygiene", emoji: "🧴"),
        ShopCategory(id: "office", name: "For Office", emoji: "✏️"),
        ShopCategory(id: "garden", name: "Garden", emoji: "🪴")
    ]

    var filteredCategories: [ShopCategory] {
        guard !searchText.isEmpty else { return categories }
        return categories.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
}

@MainActor
final class CategoryProductViewModel: ObservableObject {

    let category: ShopCategory
    private let pageSize = 8

    @Published private(set) var visibleProductCount = 4
    @Published private(set) var products: [Product] = []

    init(category: ShopCategory) {
        self.category = category
        self.products = CategorySampleData.products(for: category)
    }

    var visibleProducts: ArraySlice<Product> {
        products.prefix(visibleProductCount)
    }

    var totalFoundCount: Int {
        products.count * 16
    }

    var canLoadMore: Bool {
        visibleProductCount < products.count
    }

    func loadMore() {
        visibleProductCount = min(visibleProductCount + pageSize, products.count)
    }
}
