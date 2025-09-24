//
//  OrderModels.swift
//  CheckoutInterview
//

import Foundation

struct Order: Decodable, Identifiable {
	let id: String
	let items: [OrderItem]
}

struct OrderItem: Decodable, Hashable {
	let name: String
	let display_price: String?
}

enum OrderStatus: String, Decodable, CaseIterable {
	case preparing_order
	case delivery_in_progress
	case delivered
}

struct SubmissionResponse: Decodable {
	let status: OrderStatus
}

protocol CheckoutServicing {
	func fetchOrder() async throws -> Order
	func submitOrder(orderId: String) async throws -> SubmissionResponse
}


