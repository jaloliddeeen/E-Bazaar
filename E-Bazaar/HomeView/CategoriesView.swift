//
//  CategoriesView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 06/09/2026.
//

import SwiftUI

struct CategoriesView: View {
    @StateObject private var viewModel = CategoriesViewModel()
 
    var body: some View {
        ScrollView {
            LazyVGrid (
                columns: Array(repeating: GridItem(.flexible(), spacing: 14), count: 4),
                spacing: 22
            ) {
                ForEach(viewModel.filteredCategories) { category in
                    NavigationLink {
                        CategoryProductView(category: category)
                    } label: {
                        categoryTile(category)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(category.name)
                }
            }
            .padding(16)
        }
        .navigationTitle("Categories")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $viewModel.searchText, prompt: "Search categories")
    }
    
    private func categoryTile(_ category: ShopCategory) -> some View {
        VStack(spacing: 8) {
            Text(category.emoji)
                .font(.system(size: 34))
                .frame(maxWidth: .infinity)
                .frame(height: 76)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            
            Text(category.name)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .frame(maxWidth: .infinity, minHeight: 36, alignment: .top)
        }
        .contentShape(Rectangle())
    }
    
}



struct CategoryProductView: View {
    @StateObject private var viewModel: CategoryProductViewModel

    init(category: ShopCategory) {
        _viewModel = StateObject(wrappedValue: CategoryProductViewModel(category: category))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Found \(viewModel.products.count * 16) products")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)

                LazyVGrid(
                    columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible())],
                    spacing: 28
                ) {
                    ForEach(viewModel.visibleProducts) { product in
                        ProductCardView(product: product)
                    }
                }
                .padding(.horizontal, 16)
                
                
                if viewModel.canLoadMore {
                    PillButton(
                        title: "Load 8 more",
                        systemImage: "arrow.clockwise"
                    ) {
                        viewModel.loadMore()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
            .padding(.vertical, 16)
        }
        .navigationTitle(viewModel.category.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    NavigationStack {
        CategoriesView()
    }
    .environmentObject(CartStore())
}
