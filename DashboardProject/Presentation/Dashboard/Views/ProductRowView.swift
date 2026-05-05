//
//  ProductRowView.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

struct ProductRowView: View {
    let product: DashboardProductViewData
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: product.iconName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Color(red: 0.04, green: 0.31, blue: 0.67))
                    .frame(width: 44, height: 44)
                    .background(Color(red: 0.89, green: 0.94, blue: 1), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                VStack(alignment: .leading, spacing: 5) {
                    Text(product.title)
                        .font(.headline)
                        .foregroundStyle(Color(red: 0.08, green: 0.13, blue: 0.22))

                    Text("\(product.typeText) • \(product.subtitle)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(product.lastUpdatedText)
                        .font(.caption)
                        .foregroundStyle(.secondary.opacity(0.85))
                }

                Spacer(minLength: 12)

                VStack(alignment: .trailing, spacing: 6) {
                    Text(product.balanceText)
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(balanceColor)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)

                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary.opacity(0.7))
                }
            }
            .padding(16)
            .background(.white, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 12, y: 6)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Open details for \(product.title)")
    }

    private var balanceColor: Color {
        switch product.balanceTone {
        case .positive:
            Color(red: 0.00, green: 0.45, blue: 0.25)
        case .negative:
            Color(red: 0.76, green: 0.12, blue: 0.17)
        case .neutral:
            .secondary
        }
    }
}
