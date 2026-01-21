import SwiftUI

struct FeedItemVGrid: View {
    
    private let style = AppStyle.shared

    @State private var catFact: String = "Loading..."
    @State private var imageUrl: String?
    @State private var backgroundColor = AppStyle.shared.colors

    private let name = CatNames.random()
    private let subs: Int = Int.random(in: 0...100_000)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // Get image from API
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
            // Get random name from cats list
            Text(name)
                .font(style.labelFont)

            HStack {
                Image(systemName: "person")
                Text("\(subs) Subs")
                    .font(style.textFont)
            }
            
            // Get random quote from API
            Text(catFact)
                .font(style.highlightedTextFont)
        }
        .padding()
        .background(backgroundColor.randomElement())
        .cornerRadius(16)
        .task {
            await loadData()
        }
    }

    // API manager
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

#Preview {
    FeedItemVGrid()
}
