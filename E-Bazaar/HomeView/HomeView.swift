//
//  HomeView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 31/08/2026.
//

import SwiftUI

extension Color {
    static let navyBlue = Color(red: 0.11, green: 0.16, blue: 0.35)
    static let cardBackground = Color(red: 242.0 / 255.0, green: 242.0 / 255.0, blue: 242.0 / 255.0)
}

struct HomeView: View {
    @Binding var selectedTab: Int
    @EnvironmentObject var router: AppRouter
    @State private var viewModel = HomeViewModel()
    
    let gridColumns = [GridItem(.flexible()), GridItem(.flexible())]
    let categoryColumns = Array(repeating: GridItem(.flexible()), count: 4)
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HomeTabBar(products: viewModel.products)
                
                ScrollView {
                    VStack(spacing: 36) {
                        VStack(spacing: 24) {
                            bannerCarousel
                            categoriesGrid
                            
                            PillButton(
                                title: "See all categories",
                                systemImage: "square.grid.2x2",
                                foregroundColor: .navyBlue,
                                backgroundColor: Color(.systemGray6)
                            ) {
                                selectedTab = 1
                            }
                            .padding(.horizontal)
                        }
                        
                        VStack(spacing: 32) {
                            productSection
                            loadMoreButton
                        }
                    }
                    
                }
                .navigationBarHidden(true)
            }
        }
    }
    
    
    private var bannerCarousel: some View {
        TabView {
            ForEach(viewModel.banners) { banner in
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(LinearGradient(colors: banner.colors, startPoint: .leading, endPoint: .trailing))
                    
                    Text("Music sounds better in headphones")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                        .padding()
                }
            }
            .padding(.horizontal)
        }
        .frame(height: 150)
        .tabViewStyle(.page)
        .padding(.vertical)
    }
    
    
    private var categoriesGrid: some View {
        LazyVGrid(columns: categoryColumns, spacing: 20) {
            ForEach(viewModel.categories) { category in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                            router.selectedCategoryName = category.name
                            selectedTab = 1
                        }
                } label: {
                    VStack(spacing: 8) {
                        Text(category.emoji)
                            .font(.system(size: 32))
                            .frame(width: 70, height: 70)
                            .background(Color(.systemGray6), in: Circle())
                        
                        Text(category.name)
                            .font(.body)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    }
                }
                .buttonStyle(BouncyButtonStyle())
            }
        }
        .padding(.horizontal)
    }
    
    
    private var productSection: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Top products on sale")
                    .font(.title2.bold())
                Image(systemName: "chevron.right")
                    .font(.body.bold())
            }
            .padding(.horizontal)
            
            LazyVGrid(columns: gridColumns, spacing: 24) {
                ForEach(viewModel.products) { product in
                    ProductCardView(product: product)
                }
            }
            .padding(.horizontal)
        }
    }
    
    @ViewBuilder
    private var loadMoreButton: some View {
        if viewModel.canLoadMore {
            PillButton(
                title: viewModel.isLoadingMore ? "Loading..." : "Load 8 more",
                systemImage: "arrow.clockwise",
                isLoading: viewModel.isLoadingMore
            ) {
                viewModel.loadMoreProducts()
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }
}


struct ProductCardView: View {
    let product: Product
    @EnvironmentObject private var cart: CartStore
    
    var body: some View {
        let isInCart = cart.contains(product)
        
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .top) {
                Color.cardBackground
                    .frame(height: 160)
                    .cornerRadius(12)
                
                
                NavigationLink {
                    ProductDetailsView(product: product)
                } label: {
                    ZStack {
                        Color(.systemGray6)
                        Image(product.imageName)
                            .resizable()
                            .scaledToFill()
                    }
                    .frame(height: 160)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                
                HStack(alignment: .top) {
                    if product.isTop {
                        Text("Top")
                            .font(.caption.bold())
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 4)
                            .background(Color.yellow)
                            .clipShape(Capsule())
                    }
                        
                    Text(product.discount)
                        .font(.caption.bold())
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 4)
                        .background(Color.red)
                        .clipShape(Capsule())
                    
                    Spacer()
                    
                    FavoriteButton(product: product)
                }
                .padding(8)
            }
            
            HStack(spacing: 6) {
                Text("$\(String(format: "%.2f", product.currentPrice))")
                    .font(.body.bold())
                
                Text("$\(String(format: "%.2f", product.originalPrice))")
                    .font(.caption.bold())
                    .foregroundColor(.gray)
                    .strikethrough()
            }
                        
            Text(product.name)
                .font(.caption)
                .lineLimit(2)
                .frame(height: 32, alignment: .leading)
            
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                
                Text(String(format: "%.1f", product.rating))
                    .font(.caption.bold())
                
                Text("\(product.purchaseCount) people bought")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
                
            Button {
                cart.toggle(product)
            } label: {
                HStack {
                    Image(systemName: cart.contains(product) ? "cart.badge.minus" : "plus")
                    Text(cart.contains(product) ? "Remove from cart" : "Add to cart")
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(cart.contains(product) ? .red : Color.navyBlue)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.navyBlue, lineWidth: 1)
                )
            }
            .padding(.top, 8)
        }
    }
}

struct FavoriteButton: View {
    let product: Product
    @EnvironmentObject var wishlist: WishlistStore
    
    var body: some View {
        Button {
            wishlist.toggle(product)
        } label: {
            Image(systemName: wishlist.contains(product) ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundColor(wishlist.contains(product) ? .red : .black)
        }
        .buttonStyle(.plain)
    }
}


struct MainTabView: View {
    @StateObject private var cart = CartStore()
    @StateObject private var wishlist = WishlistStore()
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        TabView(selection: $router.selectedTab) {
            
            HomeView(selectedTab: $router.selectedTab)
                .tabItem {
                    Label("Home", systemImage: "storefront")
                }
                .tag(0)
            
            NavigationStack {
                CategoriesView()
            }
                .tabItem {
                    Label("Categories", systemImage: "square.grid.2x2")
                }
                .tag(1)
            
            NavigationStack(path: $router.cartPath) {
                CartView()
            }
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }
                .badge(cart.totalItems == 0 ? nil : String(cart.totalItems))
                .tag(2)
                        
            NavigationStack {
                WishlistView()
            }
                .tabItem {
                    Label("Wishlist", systemImage: "heart")
                }
                .tag(3)
            
            NavigationStack {
                ProfileView()
            }
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(4)
        }
        .tint(Color.blue)
        .environmentObject(cart)
        .environmentObject(wishlist)
        
    }
}

struct BouncyButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppRouter())
}
