import Foundation

// Cat quote
struct CatFact: Codable {
    let fact: String
    let length: Int
}

// Get random cat fun fact. API manager
final class CatAPI {
    static let shared = CatAPI()
    private init() {}

    // Get cat quote data
    func fetchFact() async -> CatFact? {
        let url = URL(string: "https://catfact.ninja/fact")!

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode(CatFact.self, from: data)
        } catch {
            print("Ошибка:", error)
            return nil
        }
    }
}

// Cat Image
struct CatImage: Codable, Identifiable {
    let id: String
    let url: String
    let width: Int
    let height: Int
}

// Get random cat image. API manager
final class CatImageAPI {
    static let shared = CatImageAPI()
    private init() {}

    // Get random image from API
    func fetchRandomImage() async throws -> CatImage {
        let url = URL(string: "https://api.thecatapi.com/v1/images/search")!

        let (data, _) = try await URLSession.shared.data(from: url)

        let images = try JSONDecoder().decode([CatImage].self, from: data)

        guard let first = images.first else {
            throw NSError(domain: "NoImage", code: -1)
        }

        return first
    }
}
