//
//  LinkedCardsView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 13/09/2026.
//

import SwiftUI

struct LinkedCardsView: View {
    @StateObject private var viewModel = LinkedCardsViewModel()
    
    var body: some View {
        List {
            Section {
                ForEach(viewModel.cards) { card in
                    HStack(spacing: 16) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(card.brand == "Visa" ? Color.blue : Color.orange.opacity(0.8))
                                .frame(width: 48, height: 32)
                            
                            Text(card.brand.prefix(4))
                                .font(.caption.bold())
                                .foregroundColor(.white)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 8) {
                                Text(card.displayNumber)
                                    .font(.subheadline.weight(.semibold))
                                
                                if card.isDefault {
                                    Text("Default")
                                        .font(.caption.bold())
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(Color(.systemGray5), in: Capsule())
                                        .foregroundStyle(.secondary)
                                }
                            }
                            
                            Text(card.expiry)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                        
                        Button {
                            viewModel.selectForAction(card)
                        } label: {
                            Image(systemName: "ellipsis")
                                .font(.body.bold())
                                .foregroundStyle(.secondary)
                                .frame(width: 32, height: 32)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.vertical, 4)
                }
            }
            
            Section {
                Button {
                    viewModel.showAddCardSheet = true
                } label: {
                    HStack {
                        Spacer()
                        Label("Add new", systemImage: "plus")
                            .font(.headline)
                            .foregroundStyle(Color.accentColor)
                        Spacer()
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Linked cards")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showAddCardSheet) {
            NavigationStack {
                AddCardView { savedCard in
                    withAnimation { viewModel.addCard(savedCard)}
                }
            }
        }
        
        .confirmationDialog(
            viewModel.selectedCardForAction?.displayNumber ?? "",
            isPresented: Binding(
                get: { viewModel.selectedCardForAction != nil },
                set: { if !$0 { viewModel.selectedCardForAction = nil } }
            ),
            titleVisibility: .visible
        ) {
            if let card = viewModel.selectedCardForAction {
                if !card.isDefault {
                    Button("Set as default") {
                        withAnimation { viewModel.setDefaultCard(card) }
                    }
                }

                Button("Delete card", role: .destructive) {
                    withAnimation { viewModel.deleteCard(card) }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        LinkedCardsView()
    }
}
