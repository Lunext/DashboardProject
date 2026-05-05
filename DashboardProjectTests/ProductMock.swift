//
//  ProductMock.swift
//  DashboardProjectTests
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation
@testable import DashboardProject

extension Product {
    static func mock(
        id: UUID = UUID(uuidString: "8F30179E-A559-4A38-940D-D21BE389CF20")!,
        name: String = "Mock Product",
        type: ProductType = .savings,
        maskedNumber: String = "**** 0000",
        balance: Decimal = -150,
        currencyCode: String = "DOP",
        lastUpdated: Date = Date(timeIntervalSince1970: 1_714_000_000)
    ) -> Product {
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
