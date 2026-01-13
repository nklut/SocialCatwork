import SwiftUI

struct FeedItemVGrid: View {

    @State private var catFact: String = "Loading..."
    @State private var imageUrl: String?
    @State private var backgroundColor = Color.random

    private let catNames = [
        "Luna", "Oliver", "Leo", "Milo", "Charlie",
        "Simba", "Bella", "Chloe", "Lucy", "Max"
    ]

    private let name: String = [
        "Luna", "Oliver", "Leo", "Milo", "Charlie",
        "Simba", "Bella", "Chloe", "Lucy", "Max"
    ].randomElement()!

    private let subs: Int = Int.random(in: 0...100_000)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            if let imageUrl {
                AsyncImage(url: URL(string: imageUrl)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 180)
                .clipped()
                .cornerRadius(12)
            }

            Text(name)
                .font(AppStyle.shared.textFont)

            HStack {
                Image(systemName: "person")
                Text("\(subs) Subs")
                    .font(AppStyle.shared.textFont)
            }

            Text(catFact)
                .font(AppStyle.shared.mainHeaderFont)
        }
        .padding(16)
        .background(backgroundColor)
        .cornerRadius(16)
        .task {
            await loadData()
        }
    }

    private func loadData() async {
        async let fact = CatAPI.shared.fetchFact()
        async let image = try? CatImageAPI.shared.fetchRandomImage()

        if let fact = await fact {
            catFact = fact.fact
        }

        if let image = await image {
            imageUrl = image.url
        }
    }
}

extension Color {
    static var random: Color {
        return Color(
            red: Double.random(in: 0...1),
            green: Double.random(in: 0...1),
            blue: Double.random(in: 0...1)
        )
    }
}

#Preview {
    FeedItemVGrid()
}
