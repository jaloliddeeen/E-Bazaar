//
//  PillButton.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 24/12/2026.
//

import SwiftUI

struct PillButton: View {
    let title: String
    let systemImage: String
    var foregroundColor: Color = .white
    var backgroundColor: Color = .navyBlue
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isLoading {
                    ProgressView()
                        .tint(foregroundColor)
                } else {
                    Image(systemName: systemImage)
                }

                Text(title)
            }
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(foregroundColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(backgroundColor)
            .cornerRadius(25)
        }
        .disabled(isLoading)
    }
}
