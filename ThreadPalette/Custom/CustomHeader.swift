import SwiftUI

func getSafeAreaBottom() -> CGFloat {
    guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let window = windowScene.windows.first else {
        return 44
    }
    return window.safeAreaInsets.bottom
}

func getSafeAreaTop() -> CGFloat {
    guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let window = windowScene.windows.first else {
        return 44
    }
    return window.safeAreaInsets.top
}

extension View {
    func customHeader(
        title: String,
        image: Image? = nil,
        isDismiss: Bool = false
    ) -> some View {
        self
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea()
            .navigationBarBackButtonHidden(true)
            .navigationTitle("")
            .background(Color("backgroundMain"))
            .overlay {
                CustomHeader(title: title, image: image, isDismiss: isDismiss)
            }
            .onAppear {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let window = windowScene.windows.first,
                   let nav = window.rootViewController?.children.first as? UINavigationController {
                    nav.interactivePopGestureRecognizer?.isEnabled = true
                    nav.interactivePopGestureRecognizer?.delegate = nil
                }
            }
            .onTapGesture {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                                to: nil, from: nil, for: nil)
            }
    }
}

struct CustomHeader: View {
    var title: String
    var image: Image? = nil
    var isDismiss: Bool = false

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "arrow.left")
                        .renderingMode(.template)
                        .resizable()
                        .bold()
                        .scaledToFit()
                        .foregroundStyle(Color("primaryMain"))
                        .frame(width: 20, height: 20)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .opacity(isDismiss ? 1 : 0)
                NavigationLink {
                    SettingsView()
                } label: {
                    Image(systemName: "gearshape.fill")
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(Color("primaryMain"))
                        .frame(width: 20, height: 20)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .opacity(isDismiss ? 0 : 1)
                Text(title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color("textMain"))
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.top, getSafeAreaTop())
            .background(Color("headerMain"))
            .clipShape(
                RoundedCorners(radius: 10, corners: [.bottomLeft, .bottomRight])
            )
            Spacer()
        }
        .ignoresSafeArea(edges: .top)
    }
}

