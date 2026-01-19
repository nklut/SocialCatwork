
import SwiftUI
import SwiftData

@main
struct SocialCatworkApp: App {
    
    @StateObject private var user = UserStorage.shared.load()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(user)
        }
    }
}
