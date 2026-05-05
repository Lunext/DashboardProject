//
//  DependencyContainer.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation
import Swinject

/// Central dependency registry backed by Swinject.
final class DependencyContainer {
    static let shared = DependencyContainer()

    private let container: Container

    init(container: Container = Container()) {
        self.container = container
        registerDependencies()
    }

    func resolve<Service>(_ serviceType: Service.Type) -> Service {
        guard let service = container.resolve(serviceType) else {
            fatalError("Missing dependency registration for \(serviceType)")
        }

        return service
    }

    private func registerDependencies() {
        registerDataLayer()
        registerDomainLayer()
        registerPresentationLayer()
        registerCoordinators()
    }

    private func registerDataLayer() {
        container.register(FinancialRepositoryProtocol.self) { _ in
            FinancialRepository()
        }
        .inObjectScope(.container)
    }

    private func registerDomainLayer() {
        container.register(ObserveFinancialProductsUseCaseProtocol.self) { resolver in
            ObserveFinancialProductsUseCase(
                repository: resolver.resolve(FinancialRepositoryProtocol.self)!
            )
        }
    }

    private func registerPresentationLayer() {
        container.register(DashboardViewModel.self) { resolver in
            DashboardViewModel(
                observeProductsUseCase: resolver.resolve(ObserveFinancialProductsUseCaseProtocol.self)!
            )
        }
    }

    private func registerCoordinators() {
        container.register(DashboardCoordinator.self) { resolver in
            DashboardCoordinator(
                viewModel: resolver.resolve(DashboardViewModel.self)!
            )
        }
        .inObjectScope(.container)

        container.register(AppCoordinator.self) { resolver in
            AppCoordinator(
                dashboardCoordinator: resolver.resolve(DashboardCoordinator.self)!
            )
        }
        .inObjectScope(.container)
    }
}
