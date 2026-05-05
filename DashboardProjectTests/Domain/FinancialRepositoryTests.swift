//
//  FinancialRepositoryTests.swift
//  DashboardProjectTests
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import XCTest
@testable import DashboardProject

final class FinancialRepositoryTests: XCTestCase {
    private var cancellables: Set<AnyCancellable> = []

    override func tearDown() {
        cancellables.removeAll()
        super.tearDown()
    }

    func testObserveProductsEmitsInitialProductsWithoutWaitingForTimer() {
        let product = Product.mock(balance: 100)
        let repository = FinancialRepository(baseProducts: [product], updateInterval: 60)
        let expectation = expectation(description: "Initial products emitted")

        repository.observeProducts()
            .sink { completion in
                if case let .failure(error) = completion {
                    XCTFail("Expected success, got \(error)")
                }
            } receiveValue: { products in
                XCTAssertEqual(products.count, 1)
                XCTAssertEqual(products[0].id, product.id)
                expectation.fulfill()
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }
}
