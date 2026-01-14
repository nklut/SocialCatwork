
import SwiftUI
import SwiftData

@main
struct SocialCatworkApp: App {
    
    @StateObject private var user = UserProfile()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(user)
        }
    }
}
