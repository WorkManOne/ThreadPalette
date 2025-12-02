import Foundation
import SwiftUI

struct PurchaseModel: Identifiable, Hashable, Codable, Equatable {
    var id: UUID = UUID()
    var date: Date = Date()
    var shopName: String = ""
    var threadIds: [UUID] = []
    var quantities: [UUID: Double] = [:]
    var totalPrice: Double = 0.0
    var paymentMethod: PaymentMethod = .cash
    var receiptImageData: Data?
    var notes: String = ""
}

enum PaymentMethod: String, Codable, CaseIterable {
    case cash = "Cash"
    case card = "Card"
    case online = "Online"
    case other = "Other"
}

