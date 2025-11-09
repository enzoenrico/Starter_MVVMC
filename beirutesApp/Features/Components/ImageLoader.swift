import SwiftUI

struct ImageLoader: View {
    var url: URL?
    var body: some View {
        AsyncImage(url: url) { img in
            img
                .interpolation(.none)
                .resizable()
        } placeholder: {
            ProgressView()
                .progressViewStyle(.automatic)
        }
        .scaledToFit()
    }
}
