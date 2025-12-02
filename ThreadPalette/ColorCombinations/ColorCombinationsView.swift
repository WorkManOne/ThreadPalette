import SwiftUI

struct ColorCombinationsView: View {
    @EnvironmentObject var userService: UserService

    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 15) {
                    ForEach(userService.colorCombinations) { combination in
                        NavigationLink {
                            EditColorCombinationView(combination: combination)
                        } label: {
                            ColorCombinationPreviewView(combination: combination)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, getSafeAreaTop() + 100)
                .padding(.bottom, getSafeAreaBottom() + 200)
            }
            NavigationLink {
                EditColorCombinationView()
            } label: {
                Text("+ Add Combination")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color("whiteMain"))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color("accentMain"))
                    )
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, getSafeAreaBottom() + 120)
        }
        .customHeader(title: "Color Combinations")
    }
}

