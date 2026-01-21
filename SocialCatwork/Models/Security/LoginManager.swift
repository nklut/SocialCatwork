import Foundation
import SwiftUI

final class LoginManager: ObservableObject {

    // Store Login info in UserDefaults
    @AppStorage("isLogged") private var isLogged = false
    @AppStorage("loginDate") private var loginDate: Double = 0

    // User login statuses. UI variables
    @Published var isLoggedIn: Bool = false
    @Published var isUserExist: Bool = false
    @Published var isPassCorrect: Bool = false

    // Check login expiration, set status to current in UserDefaults
    init() {
        checkLoginExpiration()
        isLoggedIn = isLogged
    }

    // Define Login status
    func userLogin(login: String, password: String) {
        
        //Get user data from KeyChain
        let userLogin = KeychainManager.shared.load("userLogin")
        let userPassword = KeychainManager.shared.load("userPassword")

        // Login And Pass are correct -> "Login succesful" and login datetime fixated
        if userLogin == login && userPassword == password {
            isLogged = true
            isLoggedIn = true
            isUserExist = true
            isPassCorrect = true
            loginDate = Date().timeIntervalSince1970
        // Pass incorrect but user exists
        } else if userLogin == login {
            isUserExist = true
            isPassCorrect = false
        // Both incorrect == user not found
        } else {
            isUserExist = false
            isPassCorrect = false
        }
    }

    
    func userSignUp(login: String, password: String) {
        
        // Get user login from KeyChain
        let userLogin = KeychainManager.shared.load("userLogin")

        // If user not exists. Save data to Keychain and set status to "Logged in"
        if userLogin == nil {
            KeychainManager.shared.save(login, for: "userLogin")
            KeychainManager.shared.save(password, for: "userPassword")
            isLogged = true
            isLoggedIn = true
            loginDate = Date().timeIntervalSince1970
        } else {
            isUserExist = true
        }
    }
    // Reset Login status to "Not logged in"
    func logout() {
        isLogged = false
        isLoggedIn = false
        isUserExist = false
        isPassCorrect = false
    }
    
    // Timer for auto log out
    func checkLoginExpiration() {
        guard isLogged else { return }
        
        let currentTime = Date().timeIntervalSince1970
        // 3 days in seconds
        let expirationInterval: Double = 3 * 24 * 60 * 60

        if currentTime - loginDate >= expirationInterval {
            logout()
        }
    }
}
