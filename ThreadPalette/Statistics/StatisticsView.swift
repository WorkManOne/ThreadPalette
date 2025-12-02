import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject var userService: UserService

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Overview")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color("textMain"))
                        
                        StatCard(title: "Total Threads", value: "\(userService.threads.count)", icon: "circle.fill", color: Color("accentMain"))
                        StatCard(title: "Active Projects", value: "\(userService.projects.filter { $0.status == .inProgress }.count)", icon: "scissors", color: Color("primaryMain"))
                        StatCard(title: "Color Combinations", value: "\(userService.colorCombinations.count)", icon: "paintpalette.fill", color: Color("accentMain"))
                        StatCard(title: "Total Purchases", value: "\(userService.purchases.count)", icon: "cart.fill", color: Color("primaryMain"))
                    }
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Thread Inventory")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color("textMain"))
                        
                        let totalMeterage = userService.threads.reduce(0) { $0 + $1.meterage }
                        StatCard(title: "Total Meterage", value: String(format: "%.0f m", totalMeterage), icon: "ruler.fill", color: Color("accentMain"))
                        
                        let totalRemaining = userService.threads.reduce(0) { $0 + $1.remaining }
                        StatCard(title: "Remaining", value: String(format: "%.0f m", totalRemaining), icon: "minus.circle.fill", color: Color("primaryMain"))
                        
                        let totalValue = userService.threads.reduce(0) { $0 + $1.price }
                        StatCard(title: "Total Value", value: String(format: "$%.2f", totalValue), icon: "dollarsign.circle.fill", color: Color("accentMain"))
                    }
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Projects")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color("textMain"))
                        
                        StatCard(title: "Completed", value: "\(userService.projects.filter { $0.status == .completed }.count)", icon: "checkmark.circle.fill", color: Color("greenMain"))
                        StatCard(title: "In Progress", value: "\(userService.projects.filter { $0.status == .inProgress }.count)", icon: "clock.fill", color: Color("yellowMain"))
                        StatCard(title: "Planned", value: "\(userService.projects.filter { $0.status == .planned }.count)", icon: "list.bullet", color: Color("blueMain"))
                    }
                    
                    NavigationLink {
                        PurchasesView()
                    } label: {
                        Text("View Purchase History")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color("whiteMain"))
                            .colorFramed(color: Color("primaryMain"))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 120)
            }
        }
        .customHeader(title: "Statistics")
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .resizable()
                .renderingMode(.template)
                .foregroundStyle(color)
                .scaledToFit()
                .frame(width: 30, height: 30)
                .padding(15)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(color.opacity(0.1))
                )
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.system(size: 14))
                    .foregroundStyle(Color("textSecondary"))
                Text(value)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(Color("textMain"))
            }
            Spacer()
        }
        .lightFramed(isBordered: true)
    }
}

