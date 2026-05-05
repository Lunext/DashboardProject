//
//  Decimal+CurrencyFormatting.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation

extension Decimal {
    /// Formats the decimal as a currency value using the provided ISO currency code.
    func formattedCurrency(code: String, locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = code
        formatter.locale = locale
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2

        return formatter.string(from: NSDecimalNumber(decimal: self)) ?? "\(self) \(code)"
    }
}
