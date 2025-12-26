//
//  ArtistSelectionScreen.swift
//  CreativeBirdPuzzle
//
//  Artist Selection Screen
//

import SwiftUI

struct ArtistSelectionScreen: View {
    let onArtistSelected: ([String], [String], String) -> Void
    
    let artists = [
        ArtistOption(
            id: 1,
            imageName: "k1",
            name: "MUSIC",
            imageNames: ["p11", "p33", "p22"],
            imageTexts: [
                "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen",
                "Kreativität ist Intelligenz die Spaß hat",
                "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen"
            ]
        ),
        ArtistOption(
            id: 2,
            imageName: "k2",
            name: "ἀφορίζειν",
            imageNames: ["p1", "p2", "p3"],
            imageTexts: [
                "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen",
                "Kreativität ist Intelligenz die Spaß hat",
                "Kunst wäscht den Staub des Alltags von der Seele"
            ]
        )
    ]
    
    var body: some View {
        ZStack {
            Color(red: 0.98, green: 0.98, blue: 0.96)
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Text("ART")
                    .font(.system(size: 38, weight: .bold, design: .default))
                    .padding(.top, 32)
                
                ScrollView {
                    VStack(spacing: 32) {
                        ForEach(artists) { artist in
                            ArtistCard(artist: artist) {
                                onArtistSelected(artist.imageNames, artist.imageTexts, artist.name)
                            }
                        }
                    }
                    .padding(.horizontal, UIScreen.main.bounds.width * 0.3)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ArtistSelectionScreen(onArtistSelected: { _, _, _ in })
}
