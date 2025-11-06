import Foundation
import SwiftUI

struct ListView: View {
  @Environment(AppCoordinator.self) private var coordinator: AppCoordinator
  var body: some View {
    @Bindable var coordinator = coordinator
    // navigation stack for stacking views on top of each other, but not on top of the tab view
    NavigationStack(path: $coordinator.path) {
      Text("uhh")
        .navigationDestination(for: AppRoutes.self) { route in
          coordinator.buildView(for: route)
        }
    }
    .searchable(text: .constant(""))
  }
}
