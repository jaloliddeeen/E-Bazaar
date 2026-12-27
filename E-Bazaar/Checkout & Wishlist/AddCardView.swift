//
//  AddCardView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 10/09/2026.
//

import SwiftUI

struct AddCardView: View {
    var onSave: (PaymentCard) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = AddCardViewModel()

    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Card number")
                        .font(.subheadline).fontWeight(.medium)
                    
                    HStack {
                        TextField("Type 16 digit number", text: $viewModel.cardNumber)
                            .keyboardType(.numberPad)
                            .onChange(of: viewModel.cardNumber) { _, newValue in
                                viewModel.updateCardNumber(newValue)
                            }
                        
                        if let brand = viewModel.cardBrand {
                            Text(brand)
                                .font(.caption2.weight(.bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.blue, in: RoundedRectangle(cornerRadius: 6))
                        }
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 52)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color(.systemGray), lineWidth: 1)
                    )
                }
                
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Expiration date")
                            .font(.subheadline.weight(.medium))
                        
                        TextField("MM/YY", text: $viewModel.expirationDate)
                            .keyboardType(.numberPad)
                            .padding(.horizontal, 16)
                            .frame(height: 52)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .stroke(Color(.systemGray4), lineWidth: 1)
                            )
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("CVC")
                            .font(.subheadline.weight(.medium))
                        
                        SecureField("XXX", text: $viewModel.cvc)
                            .keyboardType(.numberPad)
                            .padding(.horizontal, 16)
                            .frame(height: 52)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .stroke(Color(.systemGray4), lineWidth: 1)
                            )
                            .onChange(of: viewModel.cvc) { _, newValue in
                                viewModel.updateCVC(newValue)
                            }
                    }
                }
                
                Toggle("Save card for future payments", isOn: $viewModel.saveCard)
                    .font(.subheadline)
                    .tint(.accentColor)
                    .padding(.top, 4)
            }
            .padding(20)
        }
        .navigationTitle("Adding card")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            addButton
        }
    }
    
    
    private var addButton: some View {
        PillButton(
            title: "Add",
            isDisabled: !viewModel.isValid
        ) {
            let card = viewModel.buildCard()
            onSave(card)
            dismiss()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.bar)
    }
}

#Preview {
    NavigationStack {
        AddCardView { _ in }
    }
}
