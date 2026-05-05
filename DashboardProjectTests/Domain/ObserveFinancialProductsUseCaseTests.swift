//
//  ObserveFinancialProductsUseCaseTests.swift
//  DashboardProjectTests
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import XCTest
@testable import DashboardProject

final class ObserveFinancialProductsUseCaseTests: XCTestCase {
    private var cancellables: Set<AnyCancellable> = []

    override func tearDown() {
        cancellables.removeAll()
        super.tearDown()
    }

    func testExecuteReturnsProductsFromRepository() {
        let products = [Product.mock(name: "Savings")]
        let repository = FinancialRepositorySpy(products: products)
        let useCase = ObserveFinancialProductsUseCase(repository: repository)
        let expectation = expectation(description: "Products emitted")

        useCase.execute()
            .sink { completion in
                if case let .failure(error) = completion {
                    XCTFail("Expected success, got \(error)")
                }
            } receiveValue: { receivedProducts in
                XCTAssertEqual(receivedProducts, products)
                expectation.fulfill()
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
        XCTAssertEqual(repository.observeProductsCallCount, 1)
    }
}

private final class FinancialRepositorySpy: FinancialRepositoryProtocol {
    private let products: [Product]
    private(set) var observeProductsCallCount = 0

    init(products: [Product]) {
        self.products = products
    }

    func observeProducts() -> AnyPublisher<[Product], Error> {
        observeProductsCallCount += 1
        return Just(products)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
