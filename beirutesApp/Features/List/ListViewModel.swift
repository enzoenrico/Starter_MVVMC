import Foundation

@Observable
class ListViewModel {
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
  public func getData(id: Int) {
    Task {
      let data = await pokemonService.fetchData(id: id)
      self.data = data
    }
  }

  public func getData(name: String) {
    Task {
      let data = await pokemonService.fetchData(name: name)
      self.data = data
    }
  }
}
