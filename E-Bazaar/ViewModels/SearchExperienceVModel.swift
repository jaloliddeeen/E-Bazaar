//
//  SearchExperienceVModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

@MainActor
final class SearchExperienceViewModel: ObservableObject {

    @Published var query = ""
    @Published var recentSearches = ["T-Shirt", "iPhone", "Toys"]
    @Published var isShowingSearchOptions = false
    @Published var sortOrder: SortOrder = .relevance

    let trendingSearches = ["Women’s fashion", "Winter clothes", "Cardigans"]
    private let suggestedSearches = [
        "iPhone 15", "iPhone 15 Pro", "iPhone 15 Pro Max",
        "iPhone 15 Pro Max case", "iPhone 15 case"
    ]
    private let products: [Product]

    init(products: [Product]) {
        self.products = products
    }

    var matchingSuggestions: [String] {
        suggestedSearches.filter { $0.localizedCaseInsensitiveContains(query) }
    }

    var visibleSuggestions: [String] {
        query.isEmpty ? Array(recentSearches.prefix(3)) : matchingSuggestions
    }

    var matchingProducts: [Product] {
        products.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var sortedProducts: [Product] {
        switch sortOrder {
        case .relevance:
            return matchingProducts
        case .priceLowToHigh:
            return matchingProducts.sorted { $0.currentPrice < $1.currentPrice }
        case .priceHighToLow:
            return matchingProducts.sorted { $0.currentPrice > $1.currentPrice }
        case .topRated:
            return matchingProducts.sorted { $0.rating > $1.rating }
        }
    }

    func select(_ term: String) {
        query = term
        saveSearch(term)
    }

    func saveSearch(_ term: String) {
        let trimmedTerm = term.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTerm.isEmpty else { return }

        recentSearches.removeAll { $0.caseInsensitiveCompare(trimmedTerm) == .orderedSame }
        recentSearches.insert(trimmedTerm, at: 0)
    }

    func removeRecentSearches(at offsets: IndexSet) {
        recentSearches.remove(atOffsets: offsets)
    }
}
