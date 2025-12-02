import SwiftUI

@main
struct ThreadPaletteApp: App {
    @ObservedObject var userService = UserService()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userService)
                .preferredColorScheme(.light)
                .fullScreenCover(isPresented: .constant(userService.isFirstLaunch)) {
                    OnboardingView()
                        .environmentObject(userService)
                }
        }
    }
}
