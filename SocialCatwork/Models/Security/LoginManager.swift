import Foundation
import SwiftUI

final class LoginManager: ObservableObject {
    
    @AppStorage("isLogged") private var isLogged = false
    @AppStorage("loginDate") private var loginDate: Double = 0
    
    @Published var isLoggedIn: Bool = false
    @Published var isUserExist: Bool = false
    @Published var isPassCorrect: Bool = false
    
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
            isUserExist = true
            isPassCorrect = true
            loginDate = Date().timeIntervalSince1970
        } else if userLogin == login && userPassword != password {
            isUserExist = true
            isPassCorrect = false
        } else {
            isUserExist = false
            isPassCorrect = false
        }

    }
    
    func userSignUp(login: String, password: String) {
        
        let userLogin = KeychainManager.shared.load("userLogin")
        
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
    
    func logout() {
        isLogged = false
        isLoggedIn = false
        isUserExist = false
        isPassCorrect = false
    }
    
    func checkLoginExpiration() {
        let currentTime = Date().timeIntervalSince1970
        
        // 7 days default, curently 50s for tests
        let expirationInterval: Double = 50 //7 * 24 * 60 * 60
        if currentTime - loginDate >= expirationInterval {
            logout()
        }
    }
}
