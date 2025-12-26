//
//  ArtistCard.swift
//  CreativeBirdPuzzle
//
//  Artist Card Component
//

import SwiftUI

struct ArtistCard: View {
    let artist: ArtistOption
    let onClick: () -> Void
    
    var body: some View {
        Button(action: onClick) {
            VStack(spacing: 0) {
                Image(artist.imageName)
                    .resizable()
                    .scaledToFill()
                    .aspectRatio(1, contentMode: .fit)
                    .clipped()
                
                Text(artist.name)
                    .font(.system(size: 16, weight: .bold, design: .default))
                    .foregroundColor(.primary)
                    .padding()
            }
            .background(Color.white)
            .cornerRadius(8)
            .shadow(radius: 4)
        }
    }
}

#Preview {
    ArtistCard(
        artist: ArtistOption(
            id: 1,
            imageName: "k1",
            name: "MUSIC",
            imageNames: ["p11", "p33", "p22"],
            imageTexts: ["Text 1", "Text 2", "Text 3"]
        ),
        onClick: {}
    )
}
