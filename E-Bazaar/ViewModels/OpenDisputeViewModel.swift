//
//  OpenDisputeViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import SwiftUI
import PhotosUI

@MainActor
final class OpenDisputeViewModel: ObservableObject {

    let order: CustomerOrder

    @Published var disputeTitle: String = ""
    @Published var detailedDescription: String = ""
    @Published var selectedReasons: Set<String> = []
    @Published var selectedPhotoItems: [PhotosPickerItem] = []
    @Published var selectedImages: [UIImage] = []

    let predefinedReasons: [String] = [
        "It's not what I expected",
        "It's broken",
        "It looks very bad",
        "My address was wrong",
        "Delivery box was wrong"
    ]

    init(order: CustomerOrder) {
        self.order = order
    }

    var isFormValid: Bool {
        !disputeTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !detailedDescription.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !selectedReasons.isEmpty
    }

    func isReasonSelected(_ reason: String) -> Bool {
        selectedReasons.contains(reason)
    }

    func toggleReason(_ reason: String) {
        if selectedReasons.contains(reason) {
            selectedReasons.remove(reason)
        } else {
            selectedReasons.insert(reason)
        }
    }

    func loadPhotos(from items: [PhotosPickerItem]) {
        Task {
            var loadedImages: [UIImage] = []
            for item in items {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let img = UIImage(data: data) {
                    loadedImages.append(img)
                }
            }
            withAnimation {
                selectedImages = loadedImages
            }
        }
    }

    func removePhoto(at index: Int) {
        guard selectedImages.indices.contains(index) else { return }
        selectedImages.remove(at: index)
        if index < selectedPhotoItems.count {
            selectedPhotoItems.remove(at: index)
        }
    }
}
