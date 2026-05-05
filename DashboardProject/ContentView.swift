
//
//  ContentView.swift
//  DashboardProject
//
//  Created by Euren Cuevas on 4/5/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        DependencyContainer.shared.resolve(AppCoordinator.self).start()
    }
}

#Preview {
    ContentView()
}
