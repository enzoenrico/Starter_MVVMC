//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 03/11/25.
//

import SwiftUI

struct ContentView: View {
  @Environment(AppCoordinator.self) private var coordinator
  var body: some View {
    @Bindable var coordinator = coordinator
    TabView(selection: $coordinator.selectedTab) {
      Tab(value: AppRoutes.home) {
          HomeView()
      } label: {
        Label("Home", systemImage: "house.fill")
      }

      Tab(value: AppRoutes.list, role: .search) {
        ListView()
      }
    }
    .onChange(of: coordinator.selectedTab) {
      print(coordinator.selectedTab)
    }
    .enableInjection()
  }

  #if DEBUG
    @ObserveInjection var forceRedraw
  #endif
}

#Preview {
  ContentView()
}
