//
//  AppCoordinator.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

/// Root coordinator responsible for exposing the initial app flow.
final class AppCoordinator {
    private let dashboardCoordinator: DashboardCoordinator

    init(dashboardCoordinator: DashboardCoordinator) {
        self.dashboardCoordinator = dashboardCoordinator
    }

    func start() -> DashboardCoordinatorView {
        dashboardCoordinator.start()
    }
}
