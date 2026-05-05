//
//  ProductDetailView.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: iconName)
                        .font(.title.weight(.semibold))
                        .foregroundStyle(.white)
                        .frame(width: 64, height: 64)
                        .background(Color(red: 0.04, green: 0.31, blue: 0.67), in: RoundedRectangle(cornerRadius: 20, style: .continuous))

                    Text(product.name)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(Color(red: 0.08, green: 0.13, blue: 0.22))

                    Text(product.type.displayName)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Current Balance")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text(product.balance.formattedCurrency(code: product.currencyCode))
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(balanceColor)
                        .minimumScaleFactor(0.7)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(22)
                .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))

                VStack(spacing: 0) {
                    DetailRow(title: "Product number", value: product.maskedNumber)
                    Divider()
                    DetailRow(title: "Currency", value: product.currencyCode)
                    Divider()
                    DetailRow(title: "Last updated", value: product.lastUpdated.dashboardTimeText())
                }
                .padding(.horizontal, 18)
                .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            }
            .padding(20)
        }
        .background(Color(red: 0.96, green: 0.97, blue: 0.99))
        .navigationTitle("Product Detail")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var iconName: String {
        switch product.type {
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

    private var balanceColor: Color {
        product.balance < 0 ? Color(red: 0.76, green: 0.12, blue: 0.17) : Color(red: 0.00, green: 0.45, blue: 0.25)
    }
}

private struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color(red: 0.08, green: 0.13, blue: 0.22))
        }
        .padding(.vertical, 16)
    }
}
