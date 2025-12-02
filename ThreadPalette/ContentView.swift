import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        NavigationStack {
            ZStack {
                Color("backgroundMain").ignoresSafeArea()
                TabView(selection: $selectedTab) {
                    ThreadsView()
                        .tag(0)
                    ProjectsView()
                        .tag(1)
                    ColorCombinationsView()
                        .tag(2)
                    StatisticsView()
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                VStack {
                    Spacer()
                    CustomTabBar(selectedTab: $selectedTab)
                }
            }
            .ignoresSafeArea()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(UserService())
}
