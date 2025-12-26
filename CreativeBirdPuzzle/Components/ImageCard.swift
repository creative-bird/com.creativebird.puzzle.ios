//
//  ImageCard.swift
//  CreativeBirdPuzzle
//
//  Image Card Component
//

import SwiftUI

struct ImageCard: View {
    let image: ImageOption
    let onClick: () -> Void
    
    var body: some View {
        Button(action: onClick) {
            Image(image.imageName)
                .resizable()
                .scaledToFill()
                .aspectRatio(1, contentMode: .fit)
                .clipped()
                .background(Color.white)
                .cornerRadius(8)
                .shadow(radius: 4)
        }
    }
}

#Preview {
    ImageCard(
        image: ImageOption(
            id: 1,
            imageName: "p1",
            title: "Bild 1",
            text: "Sample text"
        ),
        onClick: {}
    )
}
