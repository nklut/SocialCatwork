import Foundation
import SwiftUI

final class LoginManager: ObservableObject {
    
    @AppStorage("isLogged") private var isLogged = false
    @AppStorage("loginDate") private var loginDate: Double = 0
    
    @Published var isLoggedIn: Bool = false
    
    init() {
        isLoggedIn = isLogged
        checkLoginExpiration()
    }
 
    func userLogin(login: String, password: String) {
        
        let userLogin = KeychainManager.shared.load("userLogin")
        let userPassword = KeychainManager.shared.load("userPassword")
        
        if userLogin == login && userPassword == password {
            isLogged = true
            isLoggedIn = true
            loginDate = Date().timeIntervalSince1970
            
            print(isLogged, isLoggedIn)
        } else {
            print("Incorrect login/password")
        }

    }
    
    func userSignUp(login: String, password: String) {
        
        let userLogin = KeychainManager.shared.load("userEmail")
        let userPassword = KeychainManager.shared.load("userPassword")
        
        if userLogin == nil {
            KeychainManager.shared.save(login, for: "userLogin")
            KeychainManager.shared.save(password, for: "userPassword")
            isLogged = true
            isLoggedIn = true
            loginDate = Date().timeIntervalSince1970
        } else {
            
            // Request password, then login
            // userLogin(login: userLogin, password: userPassword)
            
            // TEMP PATCH
            print("User exists")
        }
        
        
    }
    
    func logout() {
        isLogged = false
        isLoggedIn = false
    }
    
    func checkLoginExpiration() {
        let currentTime = Date().timeIntervalSince1970
        
        // 3 days, curently 5s for tests
        let expirationInterval: Double = 50 //3 * 24 * 60 * 60
        if currentTime - loginDate >= expirationInterval {
            logout()
        }
    }
}
