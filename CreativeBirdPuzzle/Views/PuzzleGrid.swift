//
//  PuzzleGrid.swift
//  CreativeBirdPuzzle
//
//  Puzzle Grid mit Finger-basiertem Drag & Drop
//

import SwiftUI

struct PuzzleGrid: View {
    let tileOrder: [Int]
    let imageParts: [UIImage]
    let draggedIndex: Int?
    let dropTargetIndex: Int?
    let dragStartLocation: CGPoint
    let currentDragLocation: CGPoint
    let aspectRatio: CGFloat
    let onDragStart: (Int, CGPoint) -> Void
    let onDrag: (CGPoint, Int) -> Void
    let onDragEnd: () -> Void
    let onFrameChange: (CGRect) -> Void
    
    var body: some View {
        GeometryReader { geometry in
            let tileHeight = geometry.size.height / 10
            let frameInGlobal = geometry.frame(in: .global)
            
            ZStack(alignment: .topLeading) {
                // Main Grid
                VStack(spacing: 0) {
                    ForEach(0..<10, id: \.self) { row in
                        let imageIndex = tileOrder[row]
                        let isBeingDragged = draggedIndex == row
                        let isDropTarget = dropTargetIndex == row && dropTargetIndex != draggedIndex
                        
                        ZStack {
                            if !isBeingDragged {
                                Image(uiImage: imageParts[imageIndex])
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: tileHeight)
                                    .clipped()
                                
                                if isDropTarget {
                                    Color.gray.opacity(0.5)
                                }
                            } else {
                                // Leerer Platzhalter mit leicht sichtbarer Outline
                                Color.gray.opacity(0.1)
                            }
                        }
                        .frame(height: tileHeight)
                        .frame(maxWidth: .infinity)
                        .border(Color(red: 0.94, green: 0.93, blue: 0.90), width: 1)
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0, coordinateSpace: .global)
                                .onChanged { value in
                                    if draggedIndex == nil {
                                        // Start des Drags
                                        onDragStart(row, value.location)
                                    } else if draggedIndex == row {
                                        // Drag läuft
                                        onDrag(value.location, row)
                                    }
                                }
                                .onEnded { _ in
                                    if draggedIndex == row {
                                        onDragEnd()
                                    }
                                }
                        )
                    }
                }
                .onChange(of: geometry.frame(in: .global)) { newFrame in
                    onFrameChange(newFrame)
                }
                .onAppear {
                    onFrameChange(frameInGlobal)
                }
                
                // Dragged tile overlay - folgt dem Finger
                if let draggedIdx = draggedIndex, draggedIdx < tileOrder.count {
                    let imageIndex = tileOrder[draggedIdx]
                    
                    // Berechne die Y-Position des Tiles im globalen Koordinatensystem
                    let tileYInFrame = CGFloat(draggedIdx) * tileHeight
                    let tileYGlobal = frameInGlobal.minY + tileYInFrame
                    
                    // Offset zwischen Finger und Tile-Top
                    let offsetY = currentDragLocation.y - tileYGlobal
                    
                    Image(uiImage: imageParts[imageIndex])
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: tileHeight)
                        .clipped()
                        .border(Color.blue, width: 3)
                        .shadow(color: Color.black.opacity(0.5), radius: 12, x: 0, y: 6)
                        .position(
                            x: geometry.size.width / 2,
                            y: tileYInFrame + tileHeight / 2 + offsetY
                        )
                        .zIndex(1000)
                        .allowsHitTesting(false)
                }
            }
        }
        .aspectRatio(aspectRatio, contentMode: .fit)
    }
}
