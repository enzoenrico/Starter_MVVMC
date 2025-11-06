//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 04/11/25.
//
import Foundation
import SwiftUI

struct ExampleView: View {
  @Environment(AppCoordinator.self) private var coordinator
  @State private var viewModel: ExampleViewModel = ExampleViewModel()

  var body: some View {
    @Bindable var coordinator = coordinator
    VStack {
      Text(String(describing: coordinator.path))
      Button(
        action: {
          // viewModel.getData()
          // print(viewModel.data)
          coordinator.push(.list)
          print(coordinator.path)
        },
        label: {
          Label(
            viewModel.data?.name ?? "",
            systemImage: viewModel.isLoading || viewModel.data != nil
              ? "arrow.2.circlepath.circle.fill" : "arrow.2.circlepath.circle")
        }
      )
    }
    .buttonStyle(.borderedProminent)
      .enableInjection()
  }

  #if DEBUG
  @ObserveInjection var forceRedraw
  #endif
}
