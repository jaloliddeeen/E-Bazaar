//
//  SearchExperienceView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 02/09/2026.
//

import SwiftUI

enum SortOrder: String, CaseIterable, Identifiable {
    case relevance, priceLowToHigh, priceHighToLow, topRated

    var id: Self { self }

    var title: String {
        switch self {
        case .relevance: "Relevance"
        case .priceLowToHigh: "Price low to high"
        case .priceHighToLow: "Price high to low"
        case .topRated: "Top rated"
        }
    }
}

struct SearchExperienceView: View {
    @StateObject private var viewModel: SearchExperienceVModel

    init(products: [Product]) {
        _viewModel = StateObject(wrappedValue: SearchExperienceVModel(products: products))
    }
    
    var body: some View {
        Group {
            if viewModel.query.isEmpty {
                discoveryContent
            } else {
                resultsContent
            }
        }
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
        .searchable (
            text: $viewModel.query,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: "Products, categories and brand"
        )
        .searchSuggestions { searchSuggestions }
        .onSubmit(of: .search) { viewModel.saveSearch(viewModel.query) }
        .toolbar {
            if !viewModel.query.isEmpty {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { viewModel.isShowingSearchOptions = true } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                    .accessibilityLabel("Sort results")
                }
            }
        }
        .confirmationDialog("Sort results", isPresented: $viewModel.isShowingSearchOptions, titleVisibility: .visible) {
            ForEach(SortOrder.allCases) { order in
                Button(order.title) { viewModel.sortOrder = order }
            }
        }
    }
    
    
    private var discoveryContent: some View {
        List {
            Section("Recent searches") {
                ForEach(viewModel.recentSearches, id: \.self) { term in
                    Button { viewModel.select(term) } label: {
                        Label(term, systemImage: "clock.arrow.circlepath")
                    }
                    .foregroundStyle(.primary)
                }
                .onDelete { offsets in viewModel.recentSearches.remove(atOffsets: offsets) }
            }
            
            Section("Trending now") {
                ForEach(viewModel.trendingSearches, id: \.self) { term in
                    Button { viewModel.select(term) } label: {
                        Label(term, systemImage: "magnifyingglass")
                    }
                    .foregroundStyle(.primary)
                }
            }
        }
        .listStyle(.insetGrouped)
    }
    
    
    
    private var resultsContent: some View {
        ScrollView {
            if viewModel.sortedProducts.isEmpty {
                emptyResults
            } else {
                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 16),
                        GridItem(.flexible())
                    ],
                    spacing: 28
                ) {
                    ForEach(viewModel.sortedProducts) { product in
                        ProductCardView(product: product)
                    }
                }
                .padding(16)
                .padding(.bottom, 24)
            }
        }
        .background(Color(.systemBackground))
        .accessibilityLabel("Search results for \(viewModel.query)")
    }
    
    
    private var emptyResults: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 36))
                .foregroundStyle(.secondary)
            
            Text("No products found").font(.headline)
            Text("Try a broader search or a different spelling.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.top, 96)
        .padding(.horizontal, 24)
    }
    
    
    private var searchSuggestions: some View {
        ForEach(viewModel.visibleSuggestions, id: \.self) { term in
            Label(term, systemImage: "magnifyingglass")
                .searchCompletion(term)
        }
    }
}

#Preview {
    NavigationStack {
        SearchExperienceView(products: [])
    }
}
