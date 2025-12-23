import SwiftUI

struct MainView: View {
    
    @AppStorage("isNotificationsSoundOn") private var isNotificationsSoundOn: Bool = true
    
    var body: some View {
        TabView {
            
            Tab("Home", systemImage: "house") {
                HomeView()
            }
            
            Tab("Feed", systemImage: "newspaper") {
                FeedView()
            }
            
            Tab("Settings", systemImage: "gear") {
                SettingsView(isNotificationsSoundOn: $isNotificationsSoundOn)
            }
        }
    }
}

#Preview {
    MainView()
}
