import SwiftUI

struct DetailsView: View {
    private var viewModel: DetailsViewModel

    init(viewModel: DetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            if let pokemon = viewModel.data {
                ImageLoader(url: viewModel.imageUrl)
                Text(pokemon.name)
                    .font(.title)
                    .padding()
            } else {
                Text("No data available")
            }
        }
    }
}
