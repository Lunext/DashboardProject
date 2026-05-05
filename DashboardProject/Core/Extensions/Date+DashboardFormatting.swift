//
//  Date+DashboardFormatting.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import Foundation

extension Date {
    /// Formats the date for compact dashboard timestamps.
    func dashboardTimeText(locale: Locale = .current) -> String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.dateStyle = .none
        formatter.timeStyle = .short

        return formatter.string(from: self)
    }
}
