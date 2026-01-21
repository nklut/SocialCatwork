import Foundation

final class UserStorage {

    static let shared = UserStorage()
    private let key = "user_profile"

    private init() {}
    
    // Save to UserDefaults
    func save(_ user: UserProfile) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    // Load from UserDefaults
    func load() -> UserProfile {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let user = try? JSONDecoder().decode(UserProfile.self, from: data)
        else {
            return UserProfile()
        }
        return user
    }
}
