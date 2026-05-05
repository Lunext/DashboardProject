//
//  Product.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation

/// Represents a financial product displayed in the dashboard.
struct Product: Identifiable, Equatable {
    let id: UUID
    let name: String
    let type: ProductType
    let maskedNumber: String
    let balance: Decimal
    let currencyCode: String
    let lastUpdated: Date

    init(
        id: UUID = UUID(),
        name: String,
        type: ProductType,
        maskedNumber: String,
        balance: Decimal,
        currencyCode: String,
        lastUpdated: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.type = type
        self.maskedNumber = maskedNumber
        self.balance = balance
        self.currencyCode = currencyCode
        self.lastUpdated = lastUpdated
    }

    /// Returns a copy of the product with updated balance information.
    func updating(balance: Decimal, lastUpdated: Date) -> Product {
        Product(
            id: id,
            name: name,
            type: type,
            maskedNumber: maskedNumber,
            balance: balance,
            currencyCode: currencyCode,
            lastUpdated: lastUpdated
        )
    }
}
