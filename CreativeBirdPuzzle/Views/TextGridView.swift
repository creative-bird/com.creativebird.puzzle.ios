//
//  TextGridView.swift
//  CreativeBirdPuzzle
//
//  Information/Text Display Screen
//

import SwiftUI

struct TextGridView: View {
    let text: String
    let onBackPressed: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.98, green: 0.98, blue: 0.96)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .center, spacing: 32) {
                    Text("INFORMATION")
                        .font(.system(size: 32, weight: .bold, design: .default))
                    
                    Text(text)
                        .font(.system(size: 16, design: .default))
                        .lineSpacing(8)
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
    TextGridView(
        text: "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen",
        onBackPressed: {}
    )
}
