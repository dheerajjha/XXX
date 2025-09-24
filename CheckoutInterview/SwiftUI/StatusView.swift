//
//  StatusView.swift
//  CheckoutInterview
//

import SwiftUI

struct StatusView: View {
    let status: OrderStatus
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Order Status")
                .font(.title2)
            Text(readableStatus)
                .font(.headline)
        }
        .padding()
        .navigationTitle("Status")
    }
    
    private var readableStatus: String {
        switch status {
        case .preparing_order:
            return "Preparing Order"
        case .delivery_in_progress:
            return "Delivery In Progress"
        case .delivered:
            return "Delivered"
        }
    }
}


