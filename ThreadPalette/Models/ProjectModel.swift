import Foundation
import SwiftUI

struct ProjectModel: Identifiable, Hashable, Codable, Equatable {
    var id: UUID = UUID()
    var name: String = ""
    var description: String = ""
    var status: ProjectStatus = .planned
    var threadIds: [UUID] = []
    var threadUsage: [UUID: Double] = [:]
    var startDate: Date = Date()
    var completionDate: Date?
    var imageData: Data?
    var notes: String = ""
    var priority: Int = 5
}

enum ProjectStatus: String, Codable, CaseIterable {
    case planned = "Planned"
    case inProgress = "In Progress"
    case onHold = "On Hold"
    case completed = "Completed"
    case cancelled = "Cancelled"
    
    var color: Color {
        switch self {
        case .planned: return Color("blueMain")
        case .inProgress: return Color("greenMain")
        case .onHold: return Color("yellowMain")
        case .completed: return Color("grayMain")
        case .cancelled: return Color("redMain")
        }
    }
}

