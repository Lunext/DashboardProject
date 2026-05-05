//
//  DashboardView.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

struct DashboardView: View {
    @ObservedObject var viewModel: DashboardViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                DashboardSummaryCard(
                    totalBalanceText: viewModel.totalBalanceText,
                    lastUpdatedText: viewModel.lastUpdatedText
                )

                dashboardContent
            }
            .padding(20)
        }
        .background(Color(red: 0.96, green: 0.97, blue: 0.99))
        .navigationTitle("Financial Dashboard")
        .task {
            viewModel.start()
        }
    }

    @ViewBuilder
    private var dashboardContent: some View {
        switch viewModel.state {
        case .idle, .loading:
            if viewModel.products.isEmpty {
                LoadingDashboardView()
            } else {
                productList
            }
        case .empty:
            EmptyDashboardView()
        case let .failed(message):
            ErrorDashboardView(message: message, retryAction: viewModel.retry)
        default:
            productList
        }
    }

    private var productList: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Products")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Color(red: 0.08, green: 0.13, blue: 0.22))

                Spacer()

                Text("Live updates")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(Color(red: 0.05, green: 0.34, blue: 0.71))
            }

            LazyVStack(spacing: 12) {
                ForEach(viewModel.products) { product in
                    ProductRowView(product: product) {
                        viewModel.selectProduct(product)
                    }
                }
            }
        }
    }
}

private struct DashboardSummaryCard: View {
    let totalBalanceText: String
    let lastUpdatedText: String

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("BPD Overview")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.78))

                    Text(totalBalanceText)
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .minimumScaleFactor(0.65)
                        .foregroundStyle(.white)
                }

                Spacer()

                Image(systemName: "waveform.path.ecg")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.white.opacity(0.16), in: Circle())
            }

            HStack(spacing: 10) {
                Image(systemName: "clock.arrow.circlepath")
                Text("Last update: \(lastUpdatedText)")
            }
            .font(.subheadline.weight(.medium))
            .foregroundStyle(.white.opacity(0.84))
        }
        .padding(24)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.02, green: 0.19, blue: 0.43),
                    Color(red: 0.03, green: 0.42, blue: 0.85)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .shadow(color: Color(red: 0.02, green: 0.19, blue: 0.43).opacity(0.22), radius: 20, y: 12)
    }
}

private struct LoadingDashboardView: View {
    var body: some View {
        VStack(spacing: 12) {
            ProgressView()
            Text("Loading products...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(32)
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

private struct EmptyDashboardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("No products available")
                .font(.headline)
            Text("There are no financial products to show right now.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

private struct ErrorDashboardView: View {
    let message: String
    let retryAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Unable to load products")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Button("Try again", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
