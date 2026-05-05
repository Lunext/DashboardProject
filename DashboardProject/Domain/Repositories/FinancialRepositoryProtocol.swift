//
//  FinancialRepositoryProtocol.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine

/// Provides a reactive stream of financial products.
protocol FinancialRepositoryProtocol {
    func observeProducts() -> AnyPublisher<[Product], Error>
}
