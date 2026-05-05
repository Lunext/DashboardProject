//
//  ObserveFinancialProductsUseCase.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine

/// Observes dashboard products without exposing data-layer details to presentation code.
protocol ObserveFinancialProductsUseCaseProtocol {
    func execute() -> AnyPublisher<[Product], Error>
}

struct ObserveFinancialProductsUseCase: ObserveFinancialProductsUseCaseProtocol {
    private let repository: FinancialRepositoryProtocol

    init(repository: FinancialRepositoryProtocol) {
        self.repository = repository
    }

    func execute() -> AnyPublisher<[Product], Error> {
        repository.observeProducts()
    }
}
