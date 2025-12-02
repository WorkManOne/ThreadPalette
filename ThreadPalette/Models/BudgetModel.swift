import Foundation
import SwiftUI

struct BudgetModel: Identifiable, Hashable, Codable, Equatable {
    var id: UUID = UUID()
    var month: Date = Date()
    var monthlyLimit: Double = 0.0
    var spent: Double = 0.0
    var categories: [BudgetCategory: Double] = [:]
    var notes: String = ""
}

enum BudgetCategory: String, Codable, CaseIterable {
    case threads = "Threads"
    case tools = "Tools"
    case accessories = "Accessories"
    case patterns = "Patterns"
    case other = "Other"
}

