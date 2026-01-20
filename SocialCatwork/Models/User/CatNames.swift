
// Placeholder names, Cause no actual backend
enum CatNames {
    static let all = [
        "Milo", "Luna", "Oliver", "Leo", "Барсик",
        "Simba", "Мурзик", "Max", "Nala", "Kitty",
        "Муся", "Cleo", "Charlie", "Нюша", "Tiger"
    ]

    static func random() -> String {
        all.randomElement() ?? "Cat"
    }
}
