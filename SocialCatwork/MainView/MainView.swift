import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            
            Tab("Home", systemImage: "house") {
                HomeView()
            }
            
            Tab("Feed", systemImage: "newspaper") {
                FeedView()
            }
            
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
        }
    }
}

#Preview {
    MainView()
}
