import SwiftUI

final class UserProfile: ObservableObject, Codable {

    @Published var name: String
    @Published var followersCount: Int
    @Published var userImage: Data?

    enum CodingKeys: String, CodingKey {
        case name
        case followersCount
        case userImage
    }

    init(
        name: String = "User Name",
        followersCount: Int = 0,
        userImage: Data? = UIImage(named: "logo")?.pngData()
    ) {
        self.name = name
        self.followersCount = followersCount
        self.userImage = userImage
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        name = try container.decode(String.self, forKey: .name)
        followersCount = try container.decode(Int.self, forKey: .followersCount)
        userImage = try container.decodeIfPresent(Data.self, forKey: .userImage)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encode(followersCount, forKey: .followersCount)
        try container.encode(userImage, forKey: .userImage)
    }
}

final class UserStorage {

    static let shared = UserStorage()
    private let key = "user_profile"

    private init() {}

    func save(_ user: UserProfile) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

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
