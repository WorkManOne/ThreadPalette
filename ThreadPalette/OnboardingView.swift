import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var userService: UserService
    @State private var selectedIndex = 0

    var body: some View {
        VStack {
            TabView(selection: $selectedIndex) {
                VStack(spacing: 20) {
                    Image(systemName: "circle.fill")
                        .resizable()
                        .renderingMode(.template)
                        .foregroundStyle(Color("whiteMain"))
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color("accentMain"))
                                .shadow(color: Color("blackMain").opacity(0.2), radius: 10, y: 10)
                        )

                    Text("ThreadPalette")
                        .foregroundStyle(Color("textMain"))
                        .font(.system(size: 24, weight: .bold))
                        .multilineTextAlignment(.center)
                    Text("Your Complete Thread & Yarn Organizer")
                        .foregroundStyle(Color("primaryMain"))
                        .font(.system(size: 14))
                        .multilineTextAlignment(.center)
                    Text("Track your thread inventory, manage projects, explore color combinations, and keep track of your budget all in one beautifully designed app.")
                        .foregroundStyle(Color("textMain"))
                        .font(.system(size: 14))
                        .multilineTextAlignment(.center)
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color("backgroundSecondary"))
                        )
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .tag(0)
                
                VStack(alignment: .leading, spacing: 20) {
                    Text("Key Features")
                        .foregroundStyle(Color("textMain"))
                        .font(.system(size: 24, weight: .bold))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                    TipView(icon: "circle.fill", title: "Thread Inventory", description: "Organize your thread collection with colors, meterage, weight, and material information.", color: Color("accentMain"))
                    TipView(icon: "scissors", title: "Project Management", description: "Track your active projects, monitor thread usage, and manage completion status.", color: Color("primaryMain"))
                    TipView(icon: "paintpalette.fill", title: "Color Combinations", description: "Save and explore beautiful color combinations for your future projects.", color: Color("accentMain"))
                    TipView(icon: "dollarsign.circle.fill", title: "Budget Tracking", description: "Monitor your spending, set monthly limits, and track purchase history.", color: Color("primaryMain"))
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            Button {
                if selectedIndex == 1 {
                    userService.isFirstLaunch = false
                } else {
                    withAnimation {
                        selectedIndex = selectedIndex + 1
                    }
                }
            } label: {
                Text(selectedIndex == 1 ? "Get started" : "Next")
                    .foregroundStyle(Color("whiteMain"))
                    .font(.system(size: 18, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color("primaryMain"))
                    )
            }
            .padding(.horizontal, 20)
            .padding(.vertical)
            .frame(maxWidth: .infinity)
            .padding(.bottom, getSafeAreaBottom())
            .background(
                ZStack(alignment: .top) {
                    Color("whiteMain")
                    Rectangle()
                        .fill(Color("borderMain"))
                        .frame(height: 1)
                }
            )
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Color("backgroundMain").ignoresSafeArea())
    }
}

struct TipView: View {
    let icon: String
    let title: String
    let description: String
    let color: Color

    var body: some View {
        HStack(alignment: .top) {
            Image(systemName: icon)
                .resizable()
                .renderingMode(.template)
                .foregroundStyle(color)
                .scaledToFit()
                .frame(width: 20, height: 20)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(color.opacity(0.1))
                )
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .foregroundStyle(Color("textMain"))
                    .font(.system(size: 16, weight: .semibold))
                    .multilineTextAlignment(.leading)
                Text(description)
                    .foregroundStyle(Color("primaryMain"))
                    .font(.system(size: 14))
                    .multilineTextAlignment(.leading)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .lightFramed(isBordered: true)
    }
}

