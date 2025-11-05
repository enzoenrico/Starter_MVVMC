//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 04/11/25.
//
import Foundation
import SwiftUI

struct ExampleView: View {
  @State private var viewModel: ExampleViewModel = ExampleViewModel()

  var body: some View {
    Button(
      action: {
        viewModel.getData()
        print(viewModel.data)
      },
      label: {
        Label(
          viewModel.data?.name ?? "",
          systemImage: viewModel.isLoading || viewModel.data != nil
            ? "arrow.2.circlepath.circle.fill" : "arrow.2.circlepath.circle")
      }
    )
    .buttonStyle(.borderedProminent)
  }
}
