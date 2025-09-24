//
//  ContentView.swift
//  CheckoutInterview
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            CheckoutView(viewModel: CheckoutViewModel(service: CheckoutServiceAsync()))
                .navigationTitle("Checkout")
        }
    }
}
