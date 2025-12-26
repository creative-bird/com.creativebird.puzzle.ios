//
//  SplashScreen.swift
//  CreativeBirdPuzzle
//
//  Splash Screen with 2 second delay
//

import SwiftUI

struct SplashScreen: View {
    let onSplashFinished: () -> Void
    
    var body: some View {
        ZStack {
            // Background color
            Color(red: 0.84, green: 0.81, blue: 0.72)
                .ignoresSafeArea()
            
            // Background image
            Image("splash_background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            // Logo
            Image("logocenter")
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
            
            // Copyright
            VStack {
                Spacer()
                Text("© CreativeBird")
                    .font(.system(size: 14, weight: .bold, design: .default))
                    .foregroundColor(.white)
                    .padding(.bottom, 32)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                onSplashFinished()
            }
        }
    }
}

#Preview {
    SplashScreen(onSplashFinished: {})
}
