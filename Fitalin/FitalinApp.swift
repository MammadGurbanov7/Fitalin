import SwiftUI

@main
struct FitalinApp: App {
    @StateObject private var trainingVM = TrainingViewModel()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(trainingVM)
        }
    }
}
