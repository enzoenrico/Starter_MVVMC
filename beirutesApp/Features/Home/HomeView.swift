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
    // NavigationStack(path: $coordinator.path) {
    NavigationStack(path: $coordinator.path) {
      VStack {
        ImageLoader(url: viewModel.imageUrl)
          .onTapGesture {
            print("pushed")
            coordinator.push(
              .details(viewModel.data)
            )
          }
        Text(viewModel.data?.name ?? "")
          .font(.body)
          .bold()
        Text("Get a random pokemon")
          .font(.title)
        Button(
          action: {
            viewModel.getData()
          },
          label: {
            Label(
              "Fetch pokemon",
              systemImage: viewModel.isLoading || viewModel.data != nil
                ? "arrow.2.circlepath.circle.fill" : "arrow.2.circlepath.circle"
            )
          }
        )
        .buttonStyle(.borderedProminent)
      }
      .navigationDestination(for: Routes.self) { route in
        coordinator.buildView(for: route)
      }
    }
    .enableInjection()
  }

  #if DEBUG
    @ObserveInjection var forceRedraw
  #endif
}
