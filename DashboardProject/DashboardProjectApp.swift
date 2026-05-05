//
//  DashboardProjectApp.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

@main
struct DashboardProjectApp: App {
    private let appCoordinator: AppCoordinator

    init() {
        appCoordinator = DependencyContainer.shared.resolve(AppCoordinator.self)
    }

    var body: some Scene {
        WindowGroup {
            appCoordinator.start()
        }
    }
}
