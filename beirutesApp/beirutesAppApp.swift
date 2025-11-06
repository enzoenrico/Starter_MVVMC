//
//  beirutesAppApp.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 03/11/25.
//

import SwiftUI

@main
struct beirutesAppApp: App {
  @State private var coordinator = AppCoordinator()
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(coordinator)
    }
  }
}
