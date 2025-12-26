//
//  ImageSelectionScreen.swift
//  CreativeBirdPuzzle
//
//  Image Selection Screen with 3x3 Grid
//

import SwiftUI

struct ImageSelectionScreen: View {
    let availableImages: [String]
    let availableTexts: [String]
    let artistName: String
    let onImageSelected: (String, String) -> Void
    let onBackPressed: () -> Void
    
    var images: [ImageOption] {
        availableImages.enumerated().map { index, imageName in
            ImageOption(
                id: index + 1,
                imageName: imageName,
                title: "Bild \(index + 1)",
                text: availableTexts.indices.contains(index) ? availableTexts[index] : "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen"
            )
        }
    }
    
    var body: some View {
        ZStack {
            Color(red: 0.98, green: 0.98, blue: 0.96)
                .ignoresSafeArea()
            
            VStack {
                Text(artistName.uppercased())
                    .font(.system(size: 28, weight: .bold, design: .default))
                    .padding(.top, 60)
                    .padding(.bottom, 32)
                
                ScrollView {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        ForEach(images) { image in
                            ImageCard(image: image) {
                                onImageSelected(image.imageName, image.text)
                            }
                        }
                    }
                    .padding(.horizontal, UIScreen.main.bounds.width * 0.1)
                }
            }
            
            // Back Button
            VStack {
                HStack {
                    Spacer()
                    Button(action: onBackPressed) {
                        Image(systemName: "arrow.backward")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                            .padding()
                    }
                }
                Spacer()
            }
        }
    }
}

#Preview {
    ImageSelectionScreen(
        availableImages: ["p1", "p2", "p3"],
        availableTexts: ["Text 1", "Text 2", "Text 3"],
        artistName: "MUSIC",
        onImageSelected: { _, _ in },
        onBackPressed: {}
    )
}
