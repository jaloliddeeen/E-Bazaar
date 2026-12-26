//
//  AddAddressSheet.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 09/09/2026.
//

import SwiftUI

struct AddAddressSheet: View {
    var onSave: (DeliveryAddress) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: AddAddressViewModel
    
    init(addressToEdit: DeliveryAddress? = nil, onSave: @escaping (DeliveryAddress) -> Void) {
        self.onSave = onSave
        _viewModel = StateObject(wrappedValue: AddAddressViewModel(addressToEdit: addressToEdit))
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    FormSelectionRow(label: "Country", placeholder: "Choose your country", value: viewModel.countryName) {
                        viewModel.isPickingCountry = true
                    }

                    FormSelectionRow(label: "Region", placeholder: "Choose your region", value: viewModel.region) {
                        viewModel.isPickingRegion = true
                    }
                    .disabled(viewModel.selectedCountry == nil)
                    .opacity(viewModel.selectedCountry == nil ? 0.5 : 1)

                    FormSelectionRow(label: "District", placeholder: "Choose your district", value: viewModel.district) {
                        viewModel.isPickingDistrict = true
                    }
                    .disabled(viewModel.region == nil)
                    .opacity(viewModel.region == nil ? 0.5 : 1)
                }
                
                Section {
                    FormTextRow(label: "Address", placeholder: "Enter your address", text: $viewModel.street)
                    FormTextRow(label: "Postcode", placeholder: "Enter your postcode", text: $viewModel.postcode, keyboardType: .numberPad)
                }
                
                Section(header: Text("Recipient")) {
                    FormTextRow(label: "Full name", placeholder: "Enter your full name", text: $viewModel.fullName)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Phone number")
                            .font(.subheadline.weight(.medium))
                        
                        HStack(spacing: 8) {
                            Text(viewModel.dialCode)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 12)
                                .frame(height: 48)
                                .background(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .stroke(Color(.systemGray4), lineWidth: 1)
                                )
                            
                            TextField("Phone number", text: $viewModel.phoneNumber)
                                .keyboardType(.phonePad)
                                .padding(.horizontal, 16)
                                .frame(height: 48)
                                .background(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .stroke(Color(.systemGray4), lineWidth: 1)
                                )
                        }
                    }
                }
            }
            .navigationTitle("Add address")
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                addButton
            }
            .listSectionSpacing(.compact)
            .sheet(isPresented: $viewModel.isPickingCountry) {
                StringPickerSheet(
                    title: "Country",
                    options: viewModel.availableCountries,
                    selection: $viewModel.countryName
                )
                .onChange(of: viewModel.countryName) { _, _ in
                    viewModel.countryDidChange()
                }
            }
            .sheet(isPresented: $viewModel.isPickingRegion) {
                StringPickerSheet(
                    title: "Region",
                    options: viewModel.availableRegions,
                    selection: $viewModel.region
                )
                .onChange(of: viewModel.region) { _, _ in
                    viewModel.regionDidChange()
                }
            }
            .sheet(isPresented: $viewModel.isPickingDistrict) {
                StringPickerSheet(
                    title: "District",
                    options: viewModel.availableDistricts,
                    selection: $viewModel.district
                )
            }
        }
    }
    
    private var addButton: some View {
        Button {
            let address = viewModel.buildAddress()
            onSave(address)
            dismiss()
        } label: {
            Text(viewModel.saveButtonTitle)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(viewModel.isValid ? Color.navyBlue : Color(.systemGray4))
                .clipShape(Capsule())
        }
        .disabled(!viewModel.isValid)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.bar)
    }
}

#Preview {
    AddAddressSheet { _ in }
}
