//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 04/11/25.
//
import Foundation

@Observable
class ExampleViewModel {
  private let exampleService: ExampleServiceProtocol

  var data: ExampleModel?
  var isLoading: Bool {
    exampleService.isLoading
  }

  init(
    service: ExampleServiceProtocol = ExampleService(),
    data: ExampleModel? = nil
  ) {
    self.exampleService = service
    self.data = data
  }

  // MARK: - public functions
  public func getData() {
    self.data = nil
    Task {
      let data = await exampleService.fetchData()
      self.data = data
    }
  }
}
