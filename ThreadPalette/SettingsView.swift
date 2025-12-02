import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var userService: UserService
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Data Management")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color("textMain"))
                        
                        Button {
                            userService.reset()
                        } label: {
                            HStack {
                                Image(systemName: "trash.fill")
                                    .foregroundStyle(Color("redMain"))
                                Text("Reset All Data")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundStyle(Color("textMain"))
                                Spacer()
                            }
                            .lightFramed(isBordered: true)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Statistics")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color("textMain"))
                        
                        StatRow(title: "Total Threads", value: "\(userService.threads.count)")
                        StatRow(title: "Total Projects", value: "\(userService.projects.count)")
                        StatRow(title: "Color Combinations", value: "\(userService.colorCombinations.count)")
                        StatRow(title: "Purchases", value: "\(userService.purchases.count)")
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 200)
            }
        }
        .customHeader(title: "Settings", isDismiss: true)
    }
}

struct StatRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 16))
                .foregroundStyle(Color("textMain"))
            Spacer()
            Text(value)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color("primaryMain"))
        }
        .lightFramed(isBordered: true)
    }
}

