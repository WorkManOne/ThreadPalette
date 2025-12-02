import Foundation
import SwiftUI

struct ColorCombinationModel: Identifiable, Hashable, Codable, Equatable {
    var id: UUID = UUID()
    var name: String = ""
    var colorIds: [UUID] = []
    var description: String = ""
    var imageData: Data?
    var category: CombinationCategory = .casual
    var rating: Int = 5
    var tags: [String] = []
}

enum CombinationCategory: String, Codable, CaseIterable {
    case casual = "Casual"
    case elegant = "Elegant"
    case vibrant = "Vibrant"
    case pastel = "Pastel"
    case monochrome = "Monochrome"
    case seasonal = "Seasonal"
}

