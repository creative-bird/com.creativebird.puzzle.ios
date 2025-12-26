//
//  ImageGridView.swift
//  CreativeBirdPuzzle
//
//  Main Puzzle View - iPhone optimiert
//

import SwiftUI

struct ImageGridView: View {
    let imageName: String
    let imageText: String
    let onBackPressed: () -> Void
    
    @State private var showTextGrid = false
    @State private var tileOrder: [Int] = []
    @State private var draggedIndex: Int?
    @State private var dragOffset: CGSize = .zero
    @State private var dragStartLocation: CGPoint = .zero
    @State private var currentDragLocation: CGPoint = .zero
    @State private var dropTargetIndex: Int?
    @State private var showCompletionAlert = false
    
    @State private var imageParts: [UIImage] = []
    @State private var imageAspectRatio: CGFloat = 1.0
    @State private var puzzleFrameRect: CGRect = .zero
    
    var body: some View {
        ZStack {
            Color(red: 0.98, green: 0.98, blue: 0.96)
                .ignoresSafeArea()
            
            if showTextGrid {
                TextGridView(text: imageText, onBackPressed: {
                    showTextGrid = false
                })
            } else {
                VStack(spacing: 0) {
                    Spacer()
                    
                    if !imageParts.isEmpty {
                        PuzzleGrid(
                            tileOrder: tileOrder,
                            imageParts: imageParts,
                            draggedIndex: draggedIndex,
                            dropTargetIndex: dropTargetIndex,
                            dragStartLocation: dragStartLocation,
                            currentDragLocation: currentDragLocation,
                            aspectRatio: imageAspectRatio,
                            onDragStart: { index, location in
                                draggedIndex = index
                                dragStartLocation = location
                                currentDragLocation = location
                                dropTargetIndex = nil
                            },
                            onDrag: { location, index in
                                currentDragLocation = location
                                updateDropTarget(for: index)
                            },
                            onDragEnd: {
                                handleDragEnd()
                            },
                            onFrameChange: { frame in
                                puzzleFrameRect = frame
                            }
                        )
                        .padding(.horizontal, 20)
                    } else {
                        Text("Lade Bild...")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                }
                
                // Back button
                VStack {
                    HStack {
                        Spacer()
                        Button(action: onBackPressed) {
                            Image(systemName: "arrow.backward")
                                .font(.system(size: 22))
                                .foregroundColor(.primary)
                                .padding(12)
                                .background(Color.white.opacity(0.9))
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding(.trailing, 16)
                        .padding(.top, 50)
                    }
                    Spacer()
                }
                
                // Info button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: { showTextGrid = true }) {
                            Image(systemName: "info.circle")
                                .font(.system(size: 22))
                                .foregroundColor(.primary)
                                .padding(12)
                                .background(Color.white.opacity(0.9))
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding(.trailing, 16)
                        .padding(.bottom, 50)
                    }
                }
            }
        }
        .onAppear {
            loadAndSplitImage()
        }
        .alert("Geschafft!", isPresented: $showCompletionAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Das Bild ist wieder vollständig!")
        }
    }
    
    private func loadAndSplitImage() {
        print("🔍 Lade Bild: \(imageName)")
        
        if let image = UIImage(named: imageName) {
            print("✅ Bild geladen: \(image.size.width)x\(image.size.height)")
            imageAspectRatio = image.size.width / image.size.height
            imageParts = splitImageIntoRows(image: image)
            tileOrder = Array(0..<10).shuffled()
            print("🎲 Puzzle gemischt: \(tileOrder)")
        } else {
            print("❌ Bild '\(imageName)' nicht gefunden!")
            imageAspectRatio = 1.0
            imageParts = createPlaceholderStrips()
            tileOrder = Array(0..<10).shuffled()
        }
    }
    
    private func updateDropTarget(for draggedIdx: Int) {
        guard puzzleFrameRect.height > 0 else { return }
        
        let tileHeight = puzzleFrameRect.height / 10
        
        // Y-Position relativ zum Puzzle-Frame
        let relativeY = currentDragLocation.y - puzzleFrameRect.minY
        
        // Finde das Ziel-Tile basierend auf der aktuellen Position
        for i in 0..<10 {
            if i != draggedIdx {
                let tileTop = CGFloat(i) * tileHeight
                let tileBottom = tileTop + tileHeight
                
                if relativeY >= tileTop && relativeY < tileBottom {
                    if dropTargetIndex != i {
                        let generator = UISelectionFeedbackGenerator()
                        generator.selectionChanged()
                    }
                    dropTargetIndex = i
                    return
                }
            }
        }
        dropTargetIndex = nil
    }
    
    private func handleDragEnd() {
        if let startPos = draggedIndex, let targetPos = dropTargetIndex, targetPos != startPos {
            var newOrder = tileOrder
            let draggedItem = newOrder.remove(at: startPos)
            newOrder.insert(draggedItem, at: targetPos)
            tileOrder = newOrder
            
            print("🔄 Verschoben: \(startPos) → \(targetPos)")
            print("📋 Neue Reihenfolge: \(newOrder)")
            
            if newOrder == Array(0..<10) {
                print("🎉 PUZZLE GELÖST!")
                let generator = UINotificationFeedbackGenerator()
                generator.notificationOccurred(.success)
                showCompletionAlert = true
            }
        }
        
        draggedIndex = nil
        dragStartLocation = .zero
        currentDragLocation = .zero
        dropTargetIndex = nil
    }
    
    private func createPlaceholderStrips() -> [UIImage] {
        let width: CGFloat = 800
        let height: CGFloat = 80
        let colors: [UIColor] = [
            .systemRed, .systemOrange, .systemYellow, .systemGreen, .systemMint,
            .systemCyan, .systemBlue, .systemIndigo, .systemPurple, .systemPink
        ]
        
        var strips: [UIImage] = []
        
        for i in 0..<10 {
            let renderer = UIGraphicsImageRenderer(size: CGSize(width: width, height: height))
            let image = renderer.image { context in
                colors[i].setFill()
                context.fill(CGRect(x: 0, y: 0, width: width, height: height))
                
                let text = "Streifen \(i + 1)" as NSString
                let attributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont.boldSystemFont(ofSize: 40),
                    .foregroundColor: UIColor.white
                ]
                let textSize = text.size(withAttributes: attributes)
                let textRect = CGRect(
                    x: (width - textSize.width) / 2,
                    y: (height - textSize.height) / 2,
                    width: textSize.width,
                    height: textSize.height
                )
                text.draw(in: textRect, withAttributes: attributes)
            }
            strips.append(image)
        }
        
        return strips
    }
}

#Preview {
    ImageGridView(
        imageName: "p1",
        imageText: "Die Kunst besteht etwas völlig verrücktes zu denken und in Verrückten etwas Sinnvolles zu sehen",
        onBackPressed: {}
    )
}
