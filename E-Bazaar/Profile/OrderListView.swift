//
//  OrderListView.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 20/09/2026.
//

import SwiftUI

struct OrderListView: View {
    
    @StateObject private var viewModel = OrderListViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            Picker("Orders filter", selection: $viewModel.selectedTab) {
                Text("Active(\(viewModel.activeOrdersCount))").tag(OrderTab.active)
                Text("Archive").tag(OrderTab.archive)
                Text("Dispute").tag(OrderTab.dispute)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 16)
            .padding(.top, 4)
            .padding(.bottom, 6)
            .background(Color(.systemGroupedBackground))
            
            if viewModel.filteredOrders.isEmpty {
                ContentUnavailableView(
                    "No \(viewModel.selectedTab.rawValue) Orders",
                    systemImage: "cube.box",
                    description: Text("You don't have any orders under this section")
                )
                .frame(maxHeight: .infinity)
                .background(Color(.systemGroupedBackground))
            } else {
                List {
                    ForEach(viewModel.filteredOrders) { order in
                        Section {
                            NavigationLink {
                                OrderDetailView(order: order)
                            } label: {
                                OrderRowView(order: order)
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .listSectionSpacing(.compact)
                .contentMargins(.top, 16, for: .scrollContent)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Orders")
    }
}

struct OrderRowView: View {
    let order: CustomerOrder
    
    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Order ID - \(order.id)")
                    .font(.headline)
                    .foregroundStyle(.primary)
                
                if order.tab == .archive, let dateString = order.deliveryDateString {
                    Text(dateString)
                        .font(.headline)
                        .foregroundStyle(order.status == .disputed ? .red : .primary)
                    
                    if let firstTitle = order.items.first?.title {
                        Text(firstTitle)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                } else {
                    Text(order.status.rawValue)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(order.status.tintColor)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(order.status.tintColor.opacity(0.1), in: Capsule())
                }
            }
            
            Spacer()
            
            if let firstItem = order.items.first {
                Image(systemName: firstItem.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                    .padding(12)
                    .foregroundStyle(Color.accentColor)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding(.vertical, 4)
    }
}

struct OrderDetailView: View {
    @StateObject private var viewModel: OrderDetailViewModel
    @Environment(\.dismiss) private var dismiss

    init(order: CustomerOrder) {
        _viewModel = StateObject(wrappedValue: OrderDetailViewModel(order: order))
    }

    var body: some View {
        List {
            statusSection
            if viewModel.isDisputed {
                disputeSection
            }
            deliverySection
            productsSection
            priceSummarySection
            helpSection
        }
        .listStyle(.insetGrouped)
        .listSectionSpacing(.compact)
        .contentMargins(.top, 8, for: .scrollContent)
        .contentMargins(.bottom, 12, for: .scrollContent)
        .navigationTitle("Order details")
        .navigationBarTitleDisplayMode(.inline)
        
        .confirmationDialog(
            "Cancel order #\(viewModel.order.id)?",
            isPresented: $viewModel.showCancelConfirmation,
            titleVisibility: .visible
        ) {
            Button("Cancel order", role: .destructive) { dismiss() }
            Button("Keep order", role: .cancel) {}
        } message: {
            Text("Are you sure you want to cancel this order? This action cannot be undone.")
        }
        
        .confirmationDialog(
            "Open dispute for order #\(viewModel.order.id)?",
            isPresented: $viewModel.showDisputeConfirmation,
            titleVisibility: .visible
        ) {
            Button("Open dispute", role: .destructive) { viewModel.showOpenDisputeSheet = true }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Opening a dispute will notify our support team to step in and mediate with the seller.")
        }
        
        .sheet(isPresented: $viewModel.showOpenDisputeSheet) {
            OpenDisputeView(order: viewModel.order) {
                withAnimation { viewModel.markDisputed() }
            }
        }
        
        .confirmationDialog(
            "Cancel dispute?",
            isPresented: $viewModel.showCancelDisputeConfirmation,
            titleVisibility: .visible
        ) {
            Button("Cancel dispute", role: .destructive) {
                withAnimation { viewModel.closeDispute() }
            }
            Button("Keep dispute", role: .cancel) {}
        } message: {
            Text("Are you sure you want to cancel your dispute? This will close the case and you won't be able to reopen it.")
        }
        
        .confirmationDialog(
            "Resolve dispute?",
            isPresented: $viewModel.showResolveDisputeConfirmation,
            titleVisibility: .visible
        ) {
            Button("Mark as resolved") {
                withAnimation { viewModel.closeDispute() }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("By resolving this dispute, you confirm the issue has been settled with the seller.")
        }
    }

    private var statusSection: some View {
        let order = viewModel.order
        return Section {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Order ID - \(order.id)")
                        .font(.headline)

                    Spacer()

                    Text(order.status.rawValue)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(order.status.tintColor, in: Capsule())
                }

                Text(order.statusDescription)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .italic()

                if order.status == .delivered {
                    HStack(spacing: 12) {
                        Button(action: viewModel.repeatOrder) {
                            Text("Repeat order")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                        }
                        .buttonStyle(.bordered)
                        .tint(Color.accentColor)
                        .clipShape(Capsule())

                        Button(action: viewModel.rateProduct) {
                            Text("Rate product")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                        }
                        .buttonStyle(.bordered)
                        .tint(Color.accentColor)
                        .clipShape(Capsule())
                    }
                    .padding(.top, 4)
                }
            }
            .padding(.vertical, 4)
        }
    }

    private var disputeSection: some View {
        Section {
            Text("You disputed this product. Please wait for 48 hours. We will let you know if there is something new")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button(role: .destructive) {
                viewModel.showCancelDisputeConfirmation = true
            } label: {
                Label("Cancel dispute", systemImage: "xmark.circle")
                    .foregroundStyle(.red)
            }

            Button {
                viewModel.showResolveDisputeConfirmation = true
            } label: {
                Label("Resolve dispute", systemImage: "checkmark.circle")
                    .foregroundStyle(.green)
            }
        } header: {
            Text("Dispute")
        }
    }

    private var deliverySection: some View {
        let order = viewModel.order
        return Section {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "box.truck.fill")
                    .foregroundStyle(Color.accentColor)
                    .font(.headline)

                VStack(alignment: .leading, spacing: 2) {
                    Text(order.tab == .archive ? "Delivered" : "Estimated delivery")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(order.estimatedDelivery)
                        .font(.subheadline.weight(.semibold))
                }
            }
            .padding(.vertical, 2)

            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "mappin.circle.fill")
                    .foregroundStyle(.red)
                    .font(.title2)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Delivery address")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(order.deliveryAddress)
                        .font(.subheadline)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(.vertical, 2)

            if let tracking = order.trackingNumber {
                HStack(alignment: .center, spacing: 12) {
                    Image(systemName: "barcode.viewfinder")
                        .foregroundStyle(Color.accentColor)
                        .font(.title3)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Track number")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Text(tracking)
                            .font(.subheadline.weight(.medium))
                    }

                    Spacer()

                    Button(action: viewModel.copyTrackingNumber) {
                        Image(systemName: viewModel.copiedTrackingNumber ? "checkmark" : "doc.on.doc")
                            .foregroundStyle(viewModel.copiedTrackingNumber ? .green : Color.accentColor)
                    }
                    .buttonStyle(.plain)
                    .sensoryFeedback(.success, trigger: viewModel.copiedTrackingNumber)
                }
                .padding(.vertical, 2)
            }
        }
    }

    private var productsSection: some View {
        let order = viewModel.order
        return Section("Products (\(order.totalProductsCount))") {
            ForEach(order.items) { item in
                HStack(spacing: 12) {
                    Image(systemName: item.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 32, height: 32)
                        .padding(10)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .foregroundStyle(Color.accentColor)

                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            // UPDATE: Cleaner & faster for compiler than String(format:)
                            Text(item.price, format: .currency(code: "USD"))
                                .font(.headline)

                            Text("x\(item.quantity)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Text(item.title)
                            .font(.subheadline)
                            .lineLimit(2)

                        Text("Color: \(item.color),    Size: \(item.size)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
        }
    }

    private var priceSummarySection: some View {
        let order = viewModel.order
        return Section {
            HStack {
                Text("Products (\(order.totalProductsCount))")
                    .foregroundStyle(.secondary)
                Spacer()
                Text(order.subtotal, format: .currency(code: "USD"))
            }
            HStack {
                Text("Discount")
                    .foregroundStyle(.secondary)
                Spacer()
                Text(-order.discount, format: .currency(code: "USD"))
                    .foregroundStyle(.green)
            }
            HStack {
                Text("Delivery cost")
                    .foregroundStyle(.secondary)
                Spacer()
                Text(order.deliveryCost, format: .currency(code: "USD"))
            }
            HStack {
                Text("Overall")
                    .font(.headline)
                Spacer()
                Text(order.overallTotal, format: .currency(code: "USD"))
                    .font(.title3.bold())
                    .foregroundColor(Color.accentColor)
            }
        }
    }

    private var helpSection: some View {
        let order = viewModel.order
        return Section("Help with order") {
            NavigationLink {
                ChatDetailView(conversation: ChatConversation(
                    storeName: "Seller Support",
                    storeAvatar: "bubble.left.and.bubble.right.fill",
                    lastMessage: "How can we help with order #\(order.id)?",
                    timeString: "Now"
                ))
            } label: {
                Label("Chat with the seller", systemImage: "message.fill")
                    .foregroundStyle(Color.accentColor)
            }

            if order.tab == .active {
                Button(role: .destructive) {
                    viewModel.showCancelConfirmation = true
                } label: {
                    Label("Cancel the order", systemImage: "xmark.circle.fill")
                        .foregroundStyle(.red)
                }
            } else if !viewModel.isDisputed {
                Button {
                    viewModel.showDisputeConfirmation = true
                } label: {
                    Label("Open dispute", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                }
            }
        }
    }
}

#Preview("Orders list") {
    NavigationStack {
        OrderListView()
    }
}

#Preview("Order details") {
    NavigationStack {
        OrderDetailView(order: CustomerOrder(
            id: "4241",
            status: .initialPreparation,
            statusDescription: "The seller has confirmed your order – he is already collecting the parcel",
            estimatedDelivery: "Until October 23",
            deliveryAddress: "Ölrainstraße 9, Bregenz, Vorarlberg, Austria, 6900",
            tab: .archive,
            items: [
                OrderItem(title: "Teapot Kukmara stainless steel, with a Whistle, 3 liters", price: 10.99, quantity: 1, color: "Black", size: "36-40", imageName: "mug.fill"),
                OrderItem(title: "Pled EMA AD-0881 100% akril, 150*200", price: 22.99, quantity: 5, color: "Black", size: "36-40", imageName: "bed.double.fill")
            ],
            discount: 0.56,
            deliveryCost: 16.78
        ))
    }
}
