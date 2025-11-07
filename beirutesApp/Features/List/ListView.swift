import Foundation
import SwiftUI

struct ListView: View {
  @Environment(AppCoordinator.self) private var coordinator: AppCoordinator
  @State private var searchText = ""

  private var viewModel: ListViewModel = ListViewModel()
  var body: some View {
    @Bindable var coordinator = coordinator
    // navigation stack for stacking views on top of each other, but not on top of the tab view
    NavigationStack(path: $coordinator.path) {
      Text(viewModel.data?.name ?? "Search for a pokemon's name")
        .onChange(of: searchText) {
          // viewModel.getData(name: searchText)
        }
        .navigationDestination(for: Routes.self) { route in
          coordinator.buildView(for: route)
        }
    }
    .searchable(text: $searchText, prompt: "Search for a pokemon")
    .onSubmit(of: .search) {
      viewModel.getData(name: searchText)
    }
    .onChange(of: viewModel.data) {
      coordinator.push(.details(viewModel.data))
    }
    .enableInjection()
  }

  // #if DEBUG
  //   @ObserveInjection var forceRedraw
  // #endif

}
