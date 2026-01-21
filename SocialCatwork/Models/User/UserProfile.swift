import Foundation
import SwiftUI


final class UserProfile: ObservableObject, Codable {

    // Autosave variable on value changed from UI Action
    @Published var name: String {
        didSet { UserStorage.shared.save(self) }
    }

    @Published var followersCount: Int {
        didSet { UserStorage.shared.save(self) }
    }

    @Published var userImage: Data? {
        didSet { UserStorage.shared.save(self) }
    }

    @Published var quotes: [UserQuote] {
        didSet { UserStorage.shared.save(self) }
    }
    
    // User Profile variables
    enum CodingKeys: String, CodingKey {
        case name
        case followersCount
        case userImage
        case quotes
    }

    init(
        name: String = "User Name",
        followersCount: Int = 0,
        userImage: Data? = UIImage(systemName: "person.circle.fill")?.pngData(),
        quotes: [UserQuote] = []
    ) {
        self.name = name
        self.followersCount = followersCount
        self.userImage = userImage
        self.quotes = quotes
    }
    
    
    // Used by UserStorage on JSONDecoder call
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        name = try container.decode(String.self, forKey: .name)
        followersCount = try container.decode(Int.self, forKey: .followersCount)
        userImage = try container.decodeIfPresent(Data.self, forKey: .userImage)
        quotes = try container.decodeIfPresent([UserQuote].self, forKey: .quotes) ?? []
    }
    
    // Save specific or multiple variables to Profile
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encode(followersCount, forKey: .followersCount)
        try container.encode(userImage, forKey: .userImage)
        try container.encode(quotes, forKey: .quotes)
    }
    
    // Save quote
    func addQuote(_ text: String) {
        let quote = UserQuote(text: text)
        quotes.insert(quote, at: 0)
    }
    
    // Remove quote
    func removeQuote(_ quote: UserQuote) {
        quotes.removeAll { $0.id == quote.id }
    }

}
