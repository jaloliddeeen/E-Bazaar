//
//  DeliveryAddressesView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 15/09/2026.
//

import SwiftUI

struct DeliveryAddressesView: View {
    @StateObject private var viewModel = DeliveryAddressesViewModel()
    
    var body: some View {
        List {
            Section {
                ForEach(viewModel.addresses) { address in
                    AddressRow(address: address) {
                        withAnimation { viewModel.selectDefault(address) }
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            withAnimation { viewModel.deleteAddress(address) }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        .tint(.red)
                        
                        Button {
                            viewModel.startEditing(address)
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.indigo)
                    }
                }
                .onDelete { offsets in
                    withAnimation { viewModel.deleteAddress(at: offsets) }
                }
            } footer: {
                Text("Tap an address to set it as default. Swipe left to edit or delete.")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Delivery addresses")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.showAddAddressSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $viewModel.showAddAddressSheet) {
            AddAddressSheet { newAddress in
                withAnimation { viewModel.addAddress(newAddress) }
            }
            
        }
        .sheet(item: $viewModel.addressToEdit) { address in
            AddAddressSheet(addressToEdit: address) { updatedAddress in
                withAnimation { viewModel.updateAddress(updatedAddress, replacing: address) }
            }
        }
    }
}



struct AddressRow: View {
    let address: DeliveryAddress
    let onSelect: () -> Void
    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(address.fullName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(address.formattedString)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(address.phoneNumber)
                    .font(.footnote)
                    .foregroundStyle(.tertiary)
            }
            
            Spacer()
            if address.isDefault {
                Image(systemName: "checkmark")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Color.navyBlue)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onSelect()
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(address.fullName), \(address.formattedString), phone \(address.phoneNumber). \(address.isDefault ? "Default address." : "")")
        .accessibilityHint("Double tap to set as default delivery address.")
    }
}

#Preview("Delivery Addresses") {
    NavigationStack {
        DeliveryAddressesView()
    }
}
