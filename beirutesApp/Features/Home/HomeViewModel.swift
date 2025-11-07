import Foundation

@Observable
class HomeViewModel {
  private let pokemonService: PokemonServiceProtocol

  var data: PokemonModel?
  var isLoading: Bool {
    pokemonService.isLoading
  }

  init(
    service: PokemonServiceProtocol = PokemonService(),
    data: PokemonModel? = nil
  ) {
    self.pokemonService = service
    self.data = data
  }

  // MARK: - public functions
  public func getData() {
    self.data = nil
    Task {
      let data = await pokemonService.fetchData(id: Int.random(in: 1...1026))
      self.data = data
    }
  }
}
