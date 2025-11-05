//
//  ContentView.swift
//  beirutesApp

//  Created by Enzo Enrico on 5/11/25.
//

import Foundation

protocol ExampleServiceProtocol {
  var foundData: ExampleModel? { get set }
  var isLoading: Bool { get set }

  func fetchData() async -> ExampleModel?
}

@Observable
class ExampleService: ExampleServiceProtocol {
  var foundData: ExampleModel?
  var isLoading: Bool = false

  private var session: URLSession = URLSession.shared
  let baseUrl: String = "https://pokeapi.co/api/v2/pokemon/1/"

  // MARK: - Public functions

  func fetchData() async -> ExampleModel? {
    self.isLoading = true
    print("task sleep")
    try? await Task.sleep(for: .seconds(2))
    guard let url = URL(string: baseUrl) else {
      self.isLoading = false
      return nil
    }
    guard let (data, _) = try? await session.data(from: url) else {
      self.isLoading = false
      return nil
    }

    let decoded = try? JSONDecoder().decode(ExampleModel.self, from: data)
    self.foundData = decoded
    self.isLoading = false
    // should i do this?
    return decoded
  }

}
