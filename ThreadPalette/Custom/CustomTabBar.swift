import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack(alignment: .top) {
            Spacer()
            TabBarButton(icon: "circle.fill", title: "Threads", index: 0, selectedTab: $selectedTab)
            Spacer()
            TabBarButton(icon: "scissors", title: "Projects", index: 1, selectedTab: $selectedTab)
            Spacer()
            TabBarButton(icon: "paintpalette.fill", title: "Colors", index: 2, selectedTab: $selectedTab)
            Spacer()
            TabBarButton(icon: "chart.bar.fill", title: "Stats", index: 3, selectedTab: $selectedTab)
            Spacer()
        }
        .padding(.vertical, 20)
        .padding(.bottom, getSafeAreaBottom())
        .background(
            ZStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color("whiteMain"))
                Rectangle()
                    .fill(Color("borderMain"))
                    .frame(height: 1)
            }
        )
    }
}

struct TabBarButton: View {
    let icon: String
    let title: String
    let index: Int
    @Binding var selectedTab: Int

    var body: some View {
        Button(action: {
            selectedTab = index
        }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20, height: 20)
                    .padding(10)
                    .foregroundStyle(selectedTab == index ? Color("accentMain") : Color("textSecondary"))
                Text(title)
                    .font(.system(size: 10))
                    .foregroundStyle(selectedTab == index ? Color("accentMain") : Color("textSecondary"))
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
            }
            .padding(.horizontal, 10)
        }
    }
}

