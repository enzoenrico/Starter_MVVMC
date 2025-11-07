//
//  ContentView.swift
//  beirutesApp

//  Created by Enzo Enrico on 5/11/25.
//

import Foundation

protocol PokemonServiceProtocol {
  var foundData: PokemonModel? { get set }
  var isLoading: Bool { get set }

  func fetchData(id: Int) async -> PokemonModel?
  func fetchData(name: String) async -> PokemonModel?
}

@Observable
class PokemonService: PokemonServiceProtocol {

  var foundData: PokemonModel?
  var isLoading: Bool = false

  private var session: URLSession = URLSession.shared
  private var searchParam: String = ""

  private let baseUrl: String = "https://pokeapi.co/api/v2/pokemon/"

  // MARK: - Public functions

  func fetchData(name: String) async -> PokemonModel? {
    self.searchParam = name
    return await self.fetchData()
  }

  func fetchData(id: Int) async -> PokemonModel? {
    self.searchParam = String(id)
    return await self.fetchData()
  }

  private func fetchData() async -> PokemonModel? {
    self.isLoading = true
    guard let url = URL(string: baseUrl + searchParam) else {
      self.isLoading = false
      return nil
    }
    print(url)
    guard let (data, _) = try? await session.data(from: url) else {
      self.isLoading = false
      return nil
    }

    let decoded = try? JSONDecoder().decode(
      PokemonModel.self,
      from: data
    )
    self.foundData = decoded
    self.isLoading = false

    // TODO: should i do this?
    return decoded
  }

}
