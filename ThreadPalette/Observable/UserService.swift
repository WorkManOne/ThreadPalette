import Foundation
import SwiftUI

class UserService: ObservableObject {
    @AppStorage("isFirstLaunch") var isFirstLaunch: Bool = true
    
    @Published var threads: [ThreadModel] {
        didSet {
            UserDefaults.standard.set(try? JSONEncoder().encode(threads), forKey: "threads")
        }
    }
    
    @Published var projects: [ProjectModel] {
        didSet {
            UserDefaults.standard.set(try? JSONEncoder().encode(projects), forKey: "projects")
        }
    }
    
    @Published var colorCombinations: [ColorCombinationModel] {
        didSet {
            UserDefaults.standard.set(try? JSONEncoder().encode(colorCombinations), forKey: "colorCombinations")
        }
    }
    
    @Published var purchases: [PurchaseModel] {
        didSet {
            UserDefaults.standard.set(try? JSONEncoder().encode(purchases), forKey: "purchases")
        }
    }
    
    init() {
        let userDefaults = UserDefaults.standard
        
        if let data = userDefaults.data(forKey: "threads"),
           let decoded = try? JSONDecoder().decode([ThreadModel].self, from: data) {
            threads = decoded
        } else {
            threads = []
        }
        
        if let data = userDefaults.data(forKey: "projects"),
           let decoded = try? JSONDecoder().decode([ProjectModel].self, from: data) {
            projects = decoded
        } else {
            projects = []
        }
        
        if let data = userDefaults.data(forKey: "colorCombinations"),
           let decoded = try? JSONDecoder().decode([ColorCombinationModel].self, from: data) {
            colorCombinations = decoded
        } else {
            colorCombinations = []
        }
        
        if let data = userDefaults.data(forKey: "purchases"),
           let decoded = try? JSONDecoder().decode([PurchaseModel].self, from: data) {
            purchases = decoded
        } else {
            purchases = []
        }
    }
    
    func reset() {
        isFirstLaunch = true
        threads = []
        projects = []
        colorCombinations = []
        purchases = []
    }
}

