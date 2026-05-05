//
//  DashboardViewModel.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import Foundation

enum DashboardViewState: Equatable {
    case idle
    case loading
    case loaded
    case empty
    case failed(String)
}

enum DashboardBalanceTone: Equatable {
    case positive
    case negative
    case neutral
}

struct DashboardProductViewData: Identifiable, Equatable {
    let id: Product.ID
    let title: String
    let subtitle: String
    let typeText: String
    let balanceText: String
    let lastUpdatedText: String
    let iconName: String
    let balanceTone: DashboardBalanceTone
    let product: Product
}

/// Transforms domain products into dashboard-ready view data and emits navigation intents.
final class DashboardViewModel: ObservableObject {
    @Published private(set) var state: DashboardViewState = .idle
    @Published private(set) var products: [DashboardProductViewData] = []
    @Published private(set) var totalBalanceText: String = Decimal(0).formattedCurrency(code: "DOP")
    @Published private(set) var lastUpdatedText: String = "Not updated yet"

    var navigateToProductDetailPublisher: AnyPublisher<Product, Never> {
        navigateToProductDetailSubject.eraseToAnyPublisher()
    }

    private let observeProductsUseCase: ObserveFinancialProductsUseCaseProtocol
    private let navigateToProductDetailSubject = PassthroughSubject<Product, Never>()
    private var cancellables = Set<AnyCancellable>()
    private var isObserving = false

    init(observeProductsUseCase: ObserveFinancialProductsUseCaseProtocol) {
        self.observeProductsUseCase = observeProductsUseCase
    }

    func start() {
        guard !isObserving else { return }

        isObserving = true
        state = .loading

        observeProductsUseCase.execute()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard case let .failure(error) = completion else { return }

                self?.state = .failed(error.localizedDescription)
            } receiveValue: { [weak self] products in
                self?.apply(products)
            }
            .store(in: &cancellables)
    }

    func retry() {
        cancellables.removeAll()
        isObserving = false
        products = []
        start()
    }

    func selectProduct(_ product: DashboardProductViewData) {
        navigateToProductDetailSubject.send(product.product)
    }

    private func apply(_ products: [Product]) {
        guard !products.isEmpty else {
            self.products = []
            state = .empty
            return
        }

        self.products = products.map(makeViewData)

        let totalBalance = products.reduce(Decimal(0)) { total, product in
            total + product.balance
        }

        totalBalanceText = totalBalance.formattedCurrency(code: products[0].currencyCode)
        lastUpdatedText = products.map(\.lastUpdated).max()?.dashboardTimeText() ?? "Just now"
        state = .loaded
    }

    private func makeViewData(from product: Product) -> DashboardProductViewData {
        DashboardProductViewData(
            id: product.id,
            title: product.name,
            subtitle: product.maskedNumber,
            typeText: product.type.displayName,
            balanceText: product.balance.formattedCurrency(code: product.currencyCode),
            lastUpdatedText: "Updated at \(product.lastUpdated.dashboardTimeText())",
            iconName: iconName(for: product.type),
            balanceTone: balanceTone(for: product.balance),
            product: product
        )
    }

    private func iconName(for type: ProductType) -> String {
        switch type {
        case .checking:
            "building.columns.fill"
        case .savings:
            "banknote.fill"
        case .creditCard:
            "creditcard.fill"
        case .loan:
            "doc.text.fill"
        }
    }

    private func balanceTone(for balance: Decimal) -> DashboardBalanceTone {
        if balance > 0 {
            return .positive
        }

        if balance < 0 {
            return .negative
        }

        return .neutral
    }
}
