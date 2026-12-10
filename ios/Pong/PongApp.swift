import SwiftUI

@main
struct PongApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .ignoresSafeArea()
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
                .onAppear {
                    // Lo schermo non si spegne mentre si gioca.
                    UIApplication.shared.isIdleTimerDisabled = true
                }
        }
    }
}
