import Foundation
import SwiftUI

final class LoginManager: ObservableObject {
    
    @AppStorage("isLogged") var isLogged = false

    
    func login(login: String, password: String) {
        API.login(login: login, password: password) { token in
            KeychainManager.shared.save(token, for: "authToken")
            isLogged = true
        }

    }
    
    func logout() {
        KeychainManager.shared.delete("authToken")
        isLogged = false
    }
}
