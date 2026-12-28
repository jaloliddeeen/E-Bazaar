//
//  OpenDisputeView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 22/09/2026.
//

import SwiftUI
import PhotosUI

struct OpenDisputeView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: OpenDisputeViewModel
    var onSubmit: () -> Void

    init(order: CustomerOrder, onSubmit: @escaping () -> Void = {}) {
        _viewModel = StateObject(wrappedValue: OpenDisputeViewModel(order: order))
        self.onSubmit = onSubmit
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    LabeledContent("Order ID", value: viewModel.order.id)
                    LabeledContent("Status", value: viewModel.order.status.rawValue)
                } header: {
                    Text("Order info")
                }
                
                Section {
                    TextField("What's the dispute about", text: $viewModel.disputeTitle)
                } header: {
                    Text("Title")
                }
                
                Section {
                    TextField("Write briefly about the situation", text: $viewModel.detailedDescription, axis: .vertical)
                        .lineLimit(4...8)
                } header: {
                    Text("Dispute description")
                }
                
                Section {
                    ForEach(viewModel.predefinedReasons, id: \.self) { reason in
                        Button {
                            viewModel.toggleReason(reason)
                        } label: {
                            HStack {
                                Text(reason)
                                    .foregroundStyle(Color(.label))
                                
                                Spacer()
                                
                                if viewModel.isReasonSelected(reason) {
                                    Image(systemName: "checkmark")
                                        .font(.body.weight(.semibold))
                                        .foregroundStyle(Color.accentColor)
                                }
                            }
                        }
                    }
                } header: {
                    Text("Tell us the reason")
                } footer: {
                    Text("Select all reasons that apply to your dispute")
                }
                
                Section {
                    let hasPhotos = !viewModel.selectedImages.isEmpty
                    
                    PhotosPicker(
                        selection: $viewModel.selectedPhotoItems,
                        maxSelectionCount: 5,
                        matching: .images,
                        photoLibrary: .shared()
                    ) {
                        Label (
                            hasPhotos ? "Add more photos" : "Add photos",
                            systemImage: "photo.badge.plus"
                        )
                    }
                    
                    if !viewModel.selectedImages.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(viewModel.selectedImages.indices, id: \.self) { index in
                                    Image(uiImage: viewModel.selectedImages[index])
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 72, height: 72)
                                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                                        .overlay(alignment: .topTrailing) {
                                            Button {
                                                withAnimation {
                                                    viewModel.removePhoto(at: index)
                                                }
                                            } label: {
                                                Image(systemName: "xmark.circle.fill")
                                                    .foregroundStyle(.white, Color(.systemGray))
                                                    .font(.title3)
                                            }
                                            .padding(2)
                                        }
                                }
                            }
                            .padding(.vertical, 6)
                        }
                    }
                } header: {
                    Text("Photos")
                } footer: {
                    Text("Attach max 5 photos as evidence")
                }
            }
            .navigationTitle("Open dispute")
            .navigationBarTitleDisplayMode(.inline)
            .listSectionSpacing(.compact)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Submit") {
                        submitDispute()
                    }
                    .fontWeight(.semibold)
                    .disabled(!viewModel.isFormValid)
                }
            }
            
            .onChange(of: viewModel.selectedPhotoItems) { _, newItems in
                viewModel.loadPhotos(from: newItems)
            }
        }
    }
    
    private func submitDispute() {
        onSubmit()
        dismiss()
    }
}

#Preview("Open Dispute") {
    OpenDisputeView(order: CustomerOrder(
        id: "458924",
        status: .delivered,
        statusDescription: "The order has been delivered to the post office",
        estimatedDelivery: "May 13",
        deliveryAddress: "Ölrainstraße 9, Bregenz, Vorarlberg, Austria, 6900",
        tab: .archive,
        items: [
            OrderItem(
                title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters",
                price: 10.99,
                quantity: 1,
                color: "Black",
                size: "36-40",
                imageName: "mug.fill"
            )
        ],
        discount: 0.56,
        deliveryCost: 16.78
    ), onSubmit: {}
    )
}
