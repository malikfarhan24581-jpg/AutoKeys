import SwiftUI

@main
struct AutoKeysApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 16) {
                Text("AutoKeys").font(.largeTitle).bold()
                Text("Settings > General > Keyboard > Keyboards > Add New Keyboard > AutoKeys")
                    .multilineTextAlignment(.center)
            }.padding()
        }
    }
}
