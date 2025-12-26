//
//  ImageUtils.swift
//  CreativeBirdPuzzle
//
//  Image Splitting Utilities
//

import UIKit

/// Splits an image into 10 horizontal rows
/// - Parameter image: The source image to split
/// - Returns: Array of 10 UIImage objects, one for each row
func splitImageIntoRows(image: UIImage) -> [UIImage] {
    guard let cgImage = image.cgImage else { return [] }
    
    let height = cgImage.height / 10
    let width = cgImage.width
    var parts: [UIImage] = []
    
    for row in 0..<10 {
        let y = row * height
        if let croppedCGImage = cgImage.cropping(to: CGRect(x: 0, y: y, width: width, height: height)) {
            parts.append(UIImage(cgImage: croppedCGImage))
        }
    }
    
    return parts
}
