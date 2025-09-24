//
//  CheckoutServiceAsync.swift
//  CheckoutInterview
//

import Foundation

class CheckoutServiceAsync: CheckoutServicing {
    private let session = FakeNetworkSession()
    
    func fetchOrder() async throws -> Order {
        let data = await session.getOrder()
        let decoder = JSONDecoder()
        return try decoder.decode(Order.self, from: data)
    }
    
    func submitOrder(orderId: String) async throws -> SubmissionResponse {
        let data = await session.submitOrder(orderId: orderId)
        let decoder = JSONDecoder()
        return try decoder.decode(SubmissionResponse.self, from: data)
    }
}
