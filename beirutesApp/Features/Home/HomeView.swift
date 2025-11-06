//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 04/11/25.
//
import Foundation
import SwiftUI

struct HomeView: View {
  @Environment(AppCoordinator.self) private var coordinator
  @State private var viewModel: HomeViewModel = HomeViewModel()

  var body: some View {
    @Bindable var coordinator = coordinator
    NavigationStack(path: $coordinator.path) {
      VStack {
        Image(
          .beirute
        )
        .resizable()
        .aspectRatio(contentMode: .fit)
        Text("Get a random pokemon")
          .font(.title)
        Button(
          action: {
            coordinator.push(.home)
          },
          label: {
            Label(
              "Fetch pokemon",
              systemImage: viewModel.isLoading || viewModel.data != nil
                ? "arrow.2.circlepath.circle.fill" : "arrow.2.circlepath.circle")
          }
        )
        .buttonStyle(.borderedProminent)
      }
      .navigationDestination(for: AppRoutes.self) { route in
        coordinator.buildView(for: route)
      }
    }
    .enableInjection()
  }

  #if DEBUG
    @ObserveInjection var forceRedraw
  #endif
}
