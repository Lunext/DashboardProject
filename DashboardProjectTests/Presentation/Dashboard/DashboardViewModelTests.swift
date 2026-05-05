//
//  DashboardViewModelTests.swift
//  DashboardProjectTests
//
//  Created by Euren Cuevas on 4/5/26.
//

import Combine
import XCTest
@testable import DashboardProject

final class DashboardViewModelTests: XCTestCase {
    private var cancellables: Set<AnyCancellable> = []

    override func tearDown() {
        cancellables.removeAll()
        super.tearDown()
    }

    func testStartTransformsProductsIntoViewData() {
        let date = Date(timeIntervalSince1970: 1_714_000_000)
        let product = Product.mock(name: "BPD Checking", type: .checking, maskedNumber: "**** 1234", balance: 2500, lastUpdated: date)
        let useCase = ObserveFinancialProductsUseCaseFake(result: .success([product]))
        let viewModel = DashboardViewModel(observeProductsUseCase: useCase)
        let expectation = expectation(description: "Products transformed")

        viewModel.$products
            .dropFirst()
            .sink { products in
                guard let item = products.first else { return }

                XCTAssertEqual(item.title, "BPD Checking")
                XCTAssertEqual(item.subtitle, "**** 1234")
                XCTAssertEqual(item.typeText, ProductType.checking.displayName)
                XCTAssertEqual(item.balanceText, Decimal(2500).formattedCurrency(code: "DOP"))
                XCTAssertEqual(item.balanceTone, .positive)
                expectation.fulfill()
            }
            .store(in: &cancellables)

        viewModel.start()

        wait(for: [expectation], timeout: 1)
        XCTAssertEqual(viewModel.state, .loaded)
        XCTAssertEqual(viewModel.totalBalanceText, Decimal(2500).formattedCurrency(code: "DOP"))
    }

    func testSelectProductEmitsNavigationIntent() {
        let product = Product.mock(name: "Visa Infinite", type: .creditCard)
        let viewData = DashboardProductViewData(
            id: product.id,
            title: product.name,
            subtitle: product.maskedNumber,
            typeText: product.type.displayName,
            balanceText: product.balance.formattedCurrency(code: product.currencyCode),
            lastUpdatedText: product.lastUpdated.dashboardTimeText(),
            iconName: "creditcard.fill",
            balanceTone: .negative,
            product: product
        )
        let useCase = ObserveFinancialProductsUseCaseFake(result: .success([]))
        let viewModel = DashboardViewModel(observeProductsUseCase: useCase)
        let expectation = expectation(description: "Navigation intent emitted")

        viewModel.navigateToProductDetailPublisher
            .sink { selectedProduct in
                XCTAssertEqual(selectedProduct, product)
                expectation.fulfill()
            }
            .store(in: &cancellables)

        viewModel.selectProduct(viewData)

        wait(for: [expectation], timeout: 1)
    }

    func testStartSetsFailedStateWhenUseCaseFails() {
        let useCase = ObserveFinancialProductsUseCaseFake(result: .failure(TestError.expected))
        let viewModel = DashboardViewModel(observeProductsUseCase: useCase)
        let expectation = expectation(description: "Error state emitted")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case let .failed(message) = state {
                    XCTAssertEqual(message, TestError.expected.localizedDescription)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.start()

        wait(for: [expectation], timeout: 1)
    }
}

private final class ObserveFinancialProductsUseCaseFake: ObserveFinancialProductsUseCaseProtocol {
    private let result: Result<[Product], Error>

    init(result: Result<[Product], Error>) {
        self.result = result
    }

    func execute() -> AnyPublisher<[Product], Error> {
        switch result {
        case let .success(products):
            Just(products)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case let .failure(error):
            Fail(error: error)
                .eraseToAnyPublisher()
        }
    }
}

private enum TestError: LocalizedError {
    case expected

    var errorDescription: String? {
        "Expected failure"
    }
}
