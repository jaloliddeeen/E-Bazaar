//
//  ProfileView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 13/09/2026.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    profileHeaderView
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))
                
                if !viewModel.activeOrders.isEmpty {
                    Section(header: Text("Active orders")) {
                        activeOrdersCarousel
                    }
                }
                
                Section {
                    NavigationLink {
                        OrderListView()
                    } label: {
                        Label("Orders", systemImage: "cube.box")
                    }
                    
                    NavigationLink {
                        ChatListView()
                    } label: {
                        HStack {
                            Label("Messages", systemImage: "message")
                            
                            Spacer()
                            
                            if viewModel.unreadMessagesCount > 0 {
                                Text("\(viewModel.unreadMessagesCount)")
                                    .font(.caption.bold())
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.red, in: Capsule())
                            }
                        }
                    }
                    
                    NavigationLink {
                        NotificationSettingsView()
                    } label: {
                        Label("Notification settings", systemImage: "bell")
                    }
                }
                
                Section {
                    NavigationLink {
                        DeliveryAddressesView()
                    } label: {
                        HStack {
                            Label("Delivery addresses", systemImage: "map")
                            Spacer()
                            Text("\(viewModel.savedAddressesCount)")
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    NavigationLink {
                        LinkedCardsView()
                    } label: {
                        HStack {
                            Label("Linked cards", systemImage: "creditcard")
                            Spacer()
                            Text("\(viewModel.linkedCardsCount)")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .listSectionSpacing(.compact)
            .navigationTitle("Profile")
        }
    }
    
    
    private var profileHeaderView: some View {
        NavigationLink {
            SettingsView(profile: viewModel.userProfile) { updatedProfile in
                viewModel.updateProfile(updatedProfile)
            }
        } label: {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color.accentColor.opacity(0.15))
                        .frame(width: 64, height: 64)
                    
                    Text(viewModel.userProfile.initials)
                        .font(.title2.bold())
                        .foregroundStyle(Color.accentColor)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.userProfile.fullName)
                        .font(.subheadline)
                    
                    Text(viewModel.userProfile.email)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            .padding(.vertical, 4)
        }
    }
    
    
    private var activeOrdersCarousel: some View {
        ForEach(viewModel.activeOrders) { order in
            NavigationLink {
                OrderDetailView(order: order)
            } label: {
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Order ID - \(order.id)")
                            .font(.subheadline.bold())
                            .foregroundStyle(.primary)
                        
                        Text(order.status.rawValue)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(order.status.tintColor)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(order.status.tintColor.opacity(0.15), in: Capsule())
                    }
                    
                    Spacer()
                    
                    if let firstItem = order.items.first {
                        Image(systemName: firstItem.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 28, height: 28)
                            .padding(10)
                            .foregroundStyle(Color.accentColor)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
                .padding(.vertical, 4)
            }
        }
            
    }
    
}


struct SettingsView: View {
    @StateObject private var viewModel: SettingsViewModel
    var onSave: (UserProfile) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    init(profile: UserProfile, onSave: @escaping (UserProfile) -> Void) {
        _viewModel = StateObject(wrappedValue: SettingsViewModel(profile: profile))
        self.onSave = onSave
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $viewModel.name)
                TextField("Surname", text: $viewModel.surname)
            }
            
            Section {
                TextField("Phone number", text: $viewModel.phoneNumber)
                    .keyboardType(.numberPad)
                
                TextField("Email", text: $viewModel.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
            }
        }
        .navigationTitle("Profile settings")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    onSave(viewModel.buildProfile())
                    dismiss()
                }
                .fontWeight(.semibold)
                .disabled(!viewModel.isValid)
            }
        }
    }
}



#Preview {
    ProfileView()
}
