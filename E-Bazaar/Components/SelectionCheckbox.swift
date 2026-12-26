//
//  SelectionCheckbox.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 26/12/2026.
//

import SwiftUI

struct SelectionCheckbox: View {
    @Binding var isOn: Bool
    var accessibilityLabel: String
    
    var body: some View {
        Button { isOn.toggle() } label: {
            Color.clear
                .frame(width: 24, height: 44)
                .contentShape(Rectangle())
                .overlay(
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(isOn ? Color.navyBlue : Color.clear)
                        .frame(width: 24, height: 24)
                        .overlay(
                            RoundedRectangle(cornerRadius: 6, style: .continuous)
                                .stroke(isOn ? Color.clear : Color(.systemGray3), lineWidth: 1.5)
                        )
                )
            
                .overlay{
                    if isOn {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityAddTraits(isOn ? [.isSelected] : [] )
    }
}
