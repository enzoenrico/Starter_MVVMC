import Foundation

@Observable
class HomeViewModel {
  private let pokemonService: PokemonServiceProtocol

  var data: PokemonModel?
  // This is horrific, add this directly to the data
  // or make a method to generate this better
  var imageUrl: URL?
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
    Task {
      let data = await pokemonService.fetchData(id: Int.random(in: 1...1026))
      self.getPokemonSprite()
      self.data = data
    }
  }

  public func getPokemonSprite() {
    Task {
      guard let data = self.data else {
        print("no data found")
        return
      }
      self.imageUrl = URL(string: data.imageUrl)
    }
  }
}
