//
//  ProductType.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation

/// Supported financial product categories.
enum ProductType: String, CaseIterable, Equatable {
    case checking
    case savings
    case creditCard
    case loan

    var displayName: String {
        switch self {
        case .checking:
            "Checking Account"
        case .savings:
            "Savings Account"
        case .creditCard:
            "Credit Card"
        case .loan:
            "Loan"
        }
    }
}
