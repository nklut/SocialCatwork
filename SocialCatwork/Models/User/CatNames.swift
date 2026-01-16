enum CatNames {
    static let all = [
        "Milo", "Luna", "Oliver", "Leo", "Bella",
        "Simba", "Chloe", "Max", "Nala", "Kitty",
        "Oscar", "Cleo", "Charlie", "Lucy", "Tiger"
    ]

    static func random() -> String {
        all.randomElement() ?? "Cat"
    }
}
