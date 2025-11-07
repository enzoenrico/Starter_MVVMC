import Foundation
import SwiftUI

enum Routes: Identifiable, Hashable {
  case home
  case list
  case details(_ pokemon: PokemonModel?)

  var id: String {
    switch self {
    case .home:
      return "Home"
    case .list:
      return "List"
    case .details:
      return "Details"
    }
  }
}

protocol CoordinatorProtocol {
  // Should I separate a path per tab?
  var path: NavigationPath { get }
  var selectedTab: Routes { get }

  func push(_ path: Routes)
  func pop()
}

@Observable
final class AppCoordinator: CoordinatorProtocol {
  var path: NavigationPath = NavigationPath()
  var selectedTab: Routes = .home

  // MARK: - Routing functions
  // TODO: change how this works, i need a array of available routes per app section, and a global one
  func push(
    _ path: Routes
  ) {
    self.path.append(path)
  }

  func pop() {
    self.path.removeLast()
  }
}

extension AppCoordinator {
  @ViewBuilder
  func buildView(for route: Routes) -> some View {
    switch route {
    case .home:
      Text("hello")
    case .list:
      Text("babai")
    case .details(let pokemon):
      Text(pokemon?.name ?? "ypu fuced up")
    }
  }
}
