import SwiftUI
import SwiftData

struct ContentView: View {
    
    @StateObject var loginManager = LoginManager()
    
    var body: some View {
        if loginManager.isLogged {
            MainView()
        } else {
            LoginView()
        }
    }
}

#Preview {
    ContentView()
}
