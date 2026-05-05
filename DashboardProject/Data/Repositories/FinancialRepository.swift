//
//  FinancialRepository.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import Foundation

/// Simulated data source that emits product balances immediately and every five seconds.
final class FinancialRepository: FinancialRepositoryProtocol {
    private let baseProducts: [Product]
    private let updateInterval: TimeInterval

    init(baseProducts: [Product] = FinancialRepository.defaultProducts, updateInterval: TimeInterval = 5) {
        self.baseProducts = baseProducts
        self.updateInterval = updateInterval
    }

    func observeProducts() -> AnyPublisher<[Product], Error> {
        Timer.publish(every: updateInterval, on: .main, in: .common)
            .autoconnect()
            .prepend(Date())
            .scan(-1) { tick, _ in tick + 1 }
            .map { [baseProducts] tick in
                let updatedAt = Date()

                return baseProducts.enumerated().map { index, product in
                    product.updating(
                        balance: Self.updatedBalance(for: product, at: index, tick: tick),
                        lastUpdated: updatedAt
                    )
                }
            }
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    private static func updatedBalance(for product: Product, at index: Int, tick: Int) -> Decimal {
        let amount = Decimal((tick + 1) * (index + 2) * 47)
        let direction = (tick + index).isMultiple(of: 2) ? Decimal(1) : Decimal(-1)

        return product.balance + (amount * direction)
    }
}

private extension FinancialRepository {
    static let defaultProducts: [Product] = [
        Product(
            name: "BPD Checking Account",
            type: .checking,
            maskedNumber: "**** 4218",
            balance: 128_450.25,
            currencyCode: "DOP"
        ),
        Product(
            name: "BPD Savings Account",
            type: .savings,
            maskedNumber: "**** 8842",
            balance: 85_430.00,
            currencyCode: "DOP"
        ),
        Product(
            name: "Visa Infinite Card",
            type: .creditCard,
            maskedNumber: "**** 0931",
            balance: -18_250.75,
            currencyCode: "DOP"
        ),
        Product(
            name: "Personal Loan",
            type: .loan,
            maskedNumber: "**** 6104",
            balance: -215_000.00,
            currencyCode: "DOP"
        )
    ]
}
