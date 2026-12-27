//
//  CheckoutView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 08/09/2026.
//

import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var router: AppRouter
    @EnvironmentObject var cart: CartStore
    @StateObject private var viewModel: CheckoutViewModel
    
    init(total: Double) {
        _viewModel = StateObject(wrappedValue: CheckoutViewModel(total: total))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                sectionCard(title: "Delivery address") {
                    if let address = viewModel.deliveryAddress {
                        HStack(alignment: .center, spacing: 12) {
                            Text(address.formattedString)
                                .font(.subheadline)
                                .foregroundColor(.primary)
                                .lineLimit(3)
                            
                            Spacer()
                            
                            Button("Change") {
                                viewModel.navigateToAddAddress = true
                            }
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color(.systemBackground), in: Capsule())
                        }
                    } else {
                        Button {
                            viewModel.navigateToAddAddress = true
                        } label: {
                            HStack {
                                Image(systemName: "plus")
                                Text("Add delivery address")
                                Spacer()
                            }
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.accentColor)
                            .frame(height: 36)
                        }
                        .buttonStyle(.plain)
                    }
                }
                 
                sectionCard(title: "Payment method") {
                    if let card = viewModel.paymentCard {
                        HStack(alignment: .center, spacing: 12) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("•••• •••• •••• \(card.lastFourDigits)")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundColor(.primary)
                                
                                Text("Expires \(card.expirationDate)")
                                    .font(.footnote)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Button("Change") {
                                viewModel.navigateToAddCard = true
                            }
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color(.systemBackground), in: Capsule())
                        }
                    } else {
                        Button {
                            viewModel.navigateToAddCard = true
                        } label: {
                            HStack {
                                Image(systemName: "plus")
                                Text("Add a card")
                                Spacer()
                            }
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.accentColor)
                            .frame(height: 36)
                        }
                        .buttonStyle(.plain)
                    }
                }
                 
                totalRow
            }
            .padding(20)
        }
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom, spacing: 0) { confirmButton }
        .navigationDestination(isPresented: $viewModel.navigateToAddAddress) {
            AddAddressSheet(addressToEdit: viewModel.deliveryAddress) { savedAddress in
                viewModel.saveAddress(savedAddress)
            }
        }
        .navigationDestination(isPresented: $viewModel.navigateToAddCard) {
            AddCardView { savedCard in
                viewModel.saveCard(savedCard)
            }
        }
        .overlay {
            if let status = viewModel.checkoutStatus {
                CheckoutStatusOverlay(
                    status: status,
                    onClose: {
                        viewModel.dismissStatus()
                    },
                    onPrimaryAction: {
                        viewModel.completeOrderAndNavigateToHome(cart: cart, router: router)
                    },
                    onSecondaryAction: {
                        viewModel.completeOrderAndNavigateToOrders(cart: cart, router: router)
                    }
                )
            }
        }
    }
    
     
    private func sectionCard(title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.headline)
            content()
        }
        .padding(16)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
     
    private var totalRow: some View {
        HStack {
            Text("Total to be paid:").font(.headline)
            Spacer()
            Text(viewModel.total, format: .currency(code: "USD")).font(.headline)
        }
        .padding(.horizontal, 4)
    }
     
    private var confirmButton: some View {
        PillButton(
            title: "Confirm the order",
            isDisabled: !viewModel.canConfirm
        ) {
            viewModel.processPaymentSimulation()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.bar)
    }
}

#Preview {
    NavigationStack {
        CheckoutView(total: 334.21)
            .environmentObject(AppRouter())
            .environmentObject(CartStore())
    }
}
