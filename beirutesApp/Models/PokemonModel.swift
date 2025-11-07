//
//  ContentView.swift
//  beirutesApp
//
//  Created by Enzo Enrico on 04/11/25.
//

import CoreImage
import Foundation
import SwiftUI

struct PokemonModel: Codable, Hashable {
  var id: Int
  let name: String
  let imageUrl: String

  enum CodingKeys: String, CodingKey {
    case id
    case name
    case sprites
  }

  enum SpriteKeys: String, CodingKey {
    case frontDefault = "front_default"
  }

  init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    id = try container.decode(
      Int.self,
      forKey: .id
    )
    name = try container.decode(
      String.self,
      forKey: .name
    )
    let spritesContainer = try container.nestedContainer(
      keyedBy: SpriteKeys.self,
      forKey: .sprites
    )
    imageUrl = try spritesContainer.decode(String.self, forKey: .frontDefault)
  }

  func encode(to encoder: any Encoder) throws {
    var container = encoder.container(keyedBy: CodingKeys.self)
    try container.encode(id, forKey: .id)
    try container.encode(name, forKey: .name)

    var spritesContainer = container.nestedContainer(
      keyedBy: SpriteKeys.self,
      forKey: .sprites
    )
    try container.encode(
      imageUrl,
      forKey: .sprites
    )
  }

}
