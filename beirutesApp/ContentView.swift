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
    TabView {
      Tab("Home", systemImage: "house") {
        NavigationStack(path: $coordinator.path) {
          ExampleView()
        }
        .padding()
        // Where we actually render the view from the coordinator
        .navigationDestination(for: AppRoutes.self) { route in
          coordinator.buildView(for: route)
        }
      }
      Tab(role: .search) {
        NavigationStack(path: $coordinator.path) {
          Text("hello")
        }
        .searchable(text: .constant(""))
      }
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
