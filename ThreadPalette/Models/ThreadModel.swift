import Foundation
import SwiftUI

struct ThreadModel: Identifiable, Hashable, Codable, Equatable {
    var id: UUID = UUID()
    var name: String = ""
    var color: ThreadColor = .red
    var meterage: Double = 0.0
    var weight: ThreadWeight = .medium
    var material: ThreadMaterial = .cotton
    var brand: String = ""
    var price: Double = 0.0
    var remaining: Double = 0.0
    var imageData: Data?
    var notes: String = ""
}

enum ThreadColor: String, Codable, CaseIterable {
    case red = "Red"
    case blue = "Blue"
    case green = "Green"
    case yellow = "Yellow"
    case purple = "Purple"
    case orange = "Orange"
    case pink = "Pink"
    case black = "Black"
    case white = "White"
    case gray = "Gray"
    case brown = "Brown"
    case beige = "Beige"
    
    var color: Color {
        switch self {
        case .red: return Color("redMain")
        case .blue: return Color("blueMain")
        case .green: return Color("greenMain")
        case .yellow: return Color("yellowMain")
        case .purple: return Color("purpleMain")
        case .orange: return Color("orangeMain")
        case .pink: return Color("pinkMain")
        case .black: return Color("blackMain")
        case .white: return Color("whiteMain")
        case .gray: return Color("grayMain")
        case .brown: return Color("brownMain")
        case .beige: return Color("beigeMain")
        }
    }
}

enum ThreadWeight: String, Codable, CaseIterable {
    case fine = "Fine"
    case medium = "Medium"
    case thick = "Thick"
    case extraThick = "Extra Thick"
}

enum ThreadMaterial: String, Codable, CaseIterable {
    case cotton = "Cotton"
    case wool = "Wool"
    case acrylic = "Acrylic"
    case silk = "Silk"
    case linen = "Linen"
    case polyester = "Polyester"
    case blend = "Blend"
}

