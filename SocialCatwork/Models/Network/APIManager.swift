
import Foundation

//{"fact":"A cat can sprint at about thirty-one miles per hour.","length":52}
struct CatFact: Codable {
    let fact: String
    let length: Int
}

// [{"id":"1dc","url":"https://cdn2.thecatapi.com/images/1dc.png","width":1024,"height":765}]
struct CatImage: Codable, Identifiable {
    let id: String
    let url: String
    let width: Int
    let height: Int
}

final class CatAPI {
    static let shared = CatAPI()
    private init() {}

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

final class CatImageAPI {
    static let shared = CatImageAPI()
    private init() {}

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
