import SwiftUI
import SwiftData

struct ContentView: View {
    
    @StateObject private var auth = LoginManager()
    
    var body: some View {
        Group {
            if auth.isLoggedIn {
                MainView()
                    .environmentObject(auth)
            } else {
                LoginView()
                    .environmentObject(auth)
            }
        }
        .onAppear {
            auth.checkLoginExpiration()
        }
    }
}

#Preview {
    ContentView()
}
