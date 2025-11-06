import Foundation
import SwiftUI

enum AppRoutes: Identifiable {
  case home
  case list
  case details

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
  var selectedTab: AppRoutes { get }

  func push(_ path: AppRoutes)
  func pop()
}

@Observable
final class AppCoordinator: CoordinatorProtocol {
  var path: NavigationPath = NavigationPath()
  var selectedTab: AppRoutes = .home

  // MARK: - Routing functions
  func push(
    _ path: AppRoutes
  ) {
    self.path.append(path)
  }

  func pop() {
    self.path.removeLast()
  }
}

extension AppCoordinator {
  @ViewBuilder
  func buildView(for route: AppRoutes) -> some View {
    switch route {
    case .home:
      Text("hello")
    case .list:
      Text("babai")
    case .details:
      Text("Details")
    }
  }
}
