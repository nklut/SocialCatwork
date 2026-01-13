import Foundation

struct FeedItem: Identifiable, Equatable {
    var id = UUID()
    let name: String
    let subscribers: Int
    let imageUrl: String
    let quote: String
}

