//
//  PillButton.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

struct PillButton: View {
    let title: String
    var systemImage: String? = nil
    var foregroundColor: Color = .white
    var backgroundColor: Color = .navyBlue
    var isLoading: Bool = false
    var isDisabled: Bool = false
    let action: () -> Void

    private var effectiveBackground: Color {
        isDisabled ? Color(.systemGray4) : backgroundColor
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isLoading {
                    ProgressView()
                        .tint(foregroundColor)
                } else if let systemImage {
                    Image(systemName: systemImage)
                }

                Text(title)
            }
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(foregroundColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(effectiveBackground)
            .clipShape(Capsule())
        }
        .disabled(isDisabled || isLoading)
    }
}
