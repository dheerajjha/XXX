//
//  CheckoutViewModel.swift
//  CheckoutInterview
//

import Foundation

@MainActor
final class CheckoutViewModel: ObservableObject {
	@Published var order: Order?
	@Published var isLoading: Bool = false
	@Published var errorMessage: String?
	@Published var submissionStatus: OrderStatus?

	private let service: CheckoutServicing

	init(service: CheckoutServicing) {
		self.service = service
	}

	func load() async {
		isLoading = true
		errorMessage = nil
		do {
			order = try await service.fetchOrder()
		} catch {
			errorMessage = (error as NSError).localizedDescription
		}
		isLoading = false
	}

	func submit() async {
		guard let orderId = order?.id else { return }
		isLoading = true
		errorMessage = nil
		do {
			let response = try await service.submitOrder(orderId: orderId)
			submissionStatus = response.status
		} catch {
			errorMessage = (error as NSError).localizedDescription
		}
		isLoading = false
	}
}


