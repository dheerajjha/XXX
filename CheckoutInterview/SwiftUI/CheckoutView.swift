//
//  OrderView.swift
//  CheckoutInterview
//

import SwiftUI

struct CheckoutView: View {
    @StateObject var viewModel: CheckoutViewModel
    @State private var navigateToStatus: Bool = false
    
    init(viewModel: CheckoutViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if viewModel.isLoading && viewModel.order == nil {
                ProgressView()
            }
            
            if let order = viewModel.order {
                Text("Order #\(order.id)")
                    .font(.headline)
                List(order.items, id: \.self) { item in
                    HStack {
                        Text(item.name)
                        Spacer()
                        Text(item.display_price ?? "Free")
                            .foregroundColor(.secondary)
                    }
                }
                .listStyle(.plain)
            }
            
            if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            }
            
            Spacer()
            Button(action: {
                Task {
                    await viewModel.submit()
                    if viewModel.submissionStatus != nil {
                        navigateToStatus = true
                    }
                }
            }) {
            if viewModel.isLoading && viewModel.order != nil {
                HStack(spacing: 8) {
                    ProgressView()
                    Text("Submitting...")
                }
                .frame(maxWidth: .infinity)
            } else {
                Text("Submit")
                    .frame(maxWidth: .infinity)
            }
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.order == nil || viewModel.isLoading)
        }
        .padding()
        .background(
            NavigationLink(
                destination: StatusView(status: viewModel.submissionStatus ?? .preparing_order),
                isActive: $navigateToStatus,
                label: { EmptyView() }
            )
            .hidden()
        )
        .task {
            await viewModel.load()
        }
    }
}
