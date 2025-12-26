//
//  ArtistOption.swift
//  CreativeBirdPuzzle
//
//  Artist Data Model
//

import Foundation

struct ArtistOption: Identifiable {
    let id: Int
    let imageName: String
    let name: String
    let imageNames: [String]
    let imageTexts: [String]
}
