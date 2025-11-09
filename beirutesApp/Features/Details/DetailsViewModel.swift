import Foundation
@Observable
class DetailsViewModel {
    var data: PokemonModel?
    var imageUrl: URL?

    init(data: PokemonModel?) {
        self.data = data
        if let data = data, let url = URL(string: data.imageUrl) {
            self.imageUrl = url
        }
    }
}
