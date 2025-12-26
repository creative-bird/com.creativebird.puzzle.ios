//
//  ContentView.swift
//  CreativeBirdPuzzle
//
//  Main Navigation Controller
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    @State private var availableImages: [String]?
    @State private var availableTexts: [String]?
    @State private var selectedArtistName: String?
    @State private var selectedImageName: String?
    @State private var selectedImageText: String?
    
    var body: some View {
        ZStack {
            if showSplash {
                SplashScreen(onSplashFinished: {
                    showSplash = false
                })
            } else if availableImages == nil {
                ArtistSelectionScreen(onArtistSelected: { images, texts, artistName in
                    availableImages = images
                    availableTexts = texts
                    selectedArtistName = artistName
                })
            } else if selectedImageName == nil {
                ImageSelectionScreen(
                    availableImages: availableImages!,
                    availableTexts: availableTexts!,
                    artistName: selectedArtistName ?? "",
                    onImageSelected: { imageName, imageText in
                        selectedImageName = imageName
                        selectedImageText = imageText
                    },
                    onBackPressed: {
                        availableImages = nil
                        availableTexts = nil
                        selectedArtistName = nil
                    }
                )
            } else {
                ImageGridView(
                    imageName: selectedImageName!,
                    imageText: selectedImageText ?? "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen",
                    onBackPressed: {
                        selectedImageName = nil
                        selectedImageText = nil
                    }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
