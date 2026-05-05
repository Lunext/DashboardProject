//
//  DashboardCoordinator.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import SwiftUI

/// Coordinates dashboard navigation while keeping navigation decisions outside the ViewModel.
final class DashboardCoordinator: ObservableObject {
    @Published var navigationPath = NavigationPath()

    let viewModel: DashboardViewModel

    private var productsByID: [Product.ID: Product] = [:]
    private var cancellables = Set<AnyCancellable>()

    init(viewModel: DashboardViewModel) {
        self.viewModel = viewModel
        bindNavigation()
    }

    func start() -> DashboardCoordinatorView {
        DashboardCoordinatorView(coordinator: self)
    }

    func product(for id: Product.ID) -> Product? {
        productsByID[id]
    }

    private func bindNavigation() {
        viewModel.navigateToProductDetailPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] product in
                self?.productsByID[product.id] = product
                self?.navigationPath.append(product.id)
            }
            .store(in: &cancellables)
    }
}

struct DashboardCoordinatorView: View {
    @ObservedObject var coordinator: DashboardCoordinator

    var body: some View {
        NavigationStack(path: $coordinator.navigationPath) {
            DashboardView(viewModel: coordinator.viewModel)
                .navigationDestination(for: Product.ID.self) { productID in
                    if let product = coordinator.product(for: productID) {
                        ProductDetailView(product: product)
                    } else {
                        Text("Product not found")
                    }
                }
        }
    }
}
