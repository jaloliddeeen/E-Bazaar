//
//  ProductDetailsView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 04/09/2026.
//

import Foundation
import SwiftUI

struct ProductSpecification: Identifiable {
    let id = UUID()
    let title: String
    let value: String
}

struct ProductDetailsView: View {
    @StateObject private var viewModel: ProductDetailsViewModel
    @EnvironmentObject private var cart: CartStore
    @EnvironmentObject private var wishlist: WishlistStore
    
    init(product: Product) {
        _viewModel = StateObject(wrappedValue: ProductDetailsViewModel(product: product))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                imageGallery
                productSummary
                options
                productInformation
                sellerInformation
            }
            .padding(.bottom, 24)
        }
        .navigationTitle("Product")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                FavoriteButton(product: viewModel.product)
                    .accessibilityLabel(wishlist.contains(viewModel.product) ? "Remove from wishlist" : "Add to wishlist")
                
                ShareLink(item: viewModel.shareText) {
                    Image(systemName: "square.and.arrow.up")
                }
                .foregroundColor(.black)
                .accessibilityLabel("Share item")
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            addToCartBar
        }
    }
    
    
    private var imageGallery: some View {
        TabView {
            Image(viewModel.product.imageName)
        }
        .tabViewStyle(.page)
        .frame(height: 400)
        .background(Color(.secondarySystemBackground))
        .accessibilityLabel("Product image")
    }
    
    
    private func productImage(_ imageName: String) -> some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(24)
            .accessibilityLabel(viewModel.product.name)
    }
    
    
    private var productSummary: some View {
        let product = viewModel.product
        
        return VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("$\(product.currentPrice, format: .number.precision(.fractionLength(2)))")
                    .font(.title.bold())
                
                Text("$\(product.originalPrice, format: .number.precision(.fractionLength(2)))")
                    .foregroundStyle(.secondary)
                    .strikethrough()
                
                if product.isTop {
                    Text("TOP")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.orange, in: Capsule())
                }
                
                Text(product.discount)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.red, in: Capsule())
            }
            
            Text(product.name)
                .font(.title3.weight(.semibold))
            
            Label {
                Text("\(product.rating, format: .number.precision(.fractionLength(1)))   •   \(product.purchaseCount) ratings")
                    .foregroundStyle(.secondary)
            } icon: {
                Image(systemName: "star.fill").foregroundStyle(.yellow)
            }
        }
        .padding(.horizontal, 20)
    }
    
    
    private var options: some View {
        VStack(alignment: .leading, spacing: 20) {
            Divider()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Color").font(.headline)
                Picker("Color", selection: $viewModel.selectedColor) {
                    ForEach(viewModel.colors, id: \.self) { color in
                        Text(color).tag(color)
                    }
                }
                .pickerStyle(.segmented)
            }
            
            Divider()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Size").font(.headline)
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 46), spacing: 10)], spacing: 10) {
                    ForEach(viewModel.sizes, id: \.self) { size in
                        let isSelected = viewModel.selectedSize == size
                        Button(size) { viewModel.selectSize(size) }
                            .font(.subheadline.weight(.semibold))
                            .frame(minWidth: 46, minHeight: 44)
                            .background(
                                isSelected ? Color.navyBlue : Color.clear,
                                in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                            )
                            .foregroundStyle(isSelected ? .white : Color.primary)
                            .overlay {
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(Color.navyBlue.opacity(isSelected ? 0 : 0.3))
                            }
                            .accessibilityLabel("Size \(size)")
                            .accessibilityAddTraits(isSelected ? .isSelected : [])
                    }
                }
            }
            
            Divider()
            
            Stepper(value: $viewModel.quantity, in: 1...10) {
                Text("Quantity: \(viewModel.quantity)").font(.headline)
            }
        }
        .padding(.horizontal, 20)
    }
    
    
    private var productInformation: some View {
        VStack(alignment: .leading, spacing: 0) {
            Divider()
            
            DisclosureGroup("About this product") {
                Text(viewModel.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 8)
            }
            .padding(.vertical, 16)

            Divider()
            
            DisclosureGroup("Specifications") {
                ForEach(viewModel.specifications) { spec in
                    LabeledContent(spec.title, value: spec.value)
                }
            }
            .padding(.vertical, 16)
            Divider()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        
        .padding(.horizontal, 20)
    }
    
    
    private var sellerInformation: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sold by").font(.headline)
            
            NavigationLink {
                Text("Seller profile")
                    .navigationTitle("Seller")
            } label: {
                Label(viewModel.sellerName, systemImage: "storefront")
                   .foregroundStyle(.primary)
                   .frame(maxWidth: .infinity, alignment: .leading)
                   .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding(.horizontal, 20)
    }
    
    
    private var addToCartBar: some View {
        let isInCart = cart.contains(viewModel.product)
        
        return Button {
            viewModel.toggleCart(in: cart)
        } label: {
            Label(
                isInCart ? "Remove from cart" : "Add to cart",
                systemImage: isInCart ? "cart.badge.minus" : "plus"
            )
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(isInCart ? .red : .white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(isInCart ? Color(.systemBackground) : Color.navyBlue)
            .clipShape(Capsule())
            .overlay(
                RoundedRectangle(cornerRadius: 50)
                    .stroke(isInCart ? Color.red : Color.clear, lineWidth: 1.5)
            )
            
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.bar)
    }
}


#Preview {
    NavigationStack {
        ProductDetailsView(
            product: Product(
                name: "Men’s Water Resistant Windbreaker with Stand Collar",
                imageName: "product5",
                currentPrice: 48.99,
                originalPrice: 58.99,
                rating: 4.6,
                purchaseCount: 1240,
                discount: "-12%",
                isTop: true
            )
        )
    }
    .environmentObject(CartStore())
    .environmentObject(WishlistStore())
}
