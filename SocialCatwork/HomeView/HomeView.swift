import SwiftUI

struct HomeView: View {

    @EnvironmentObject var user: UserProfile

    @State private var cats: [HomeCatItem] = []

    private let columns = [GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack {
                HeaderView(screenName: "Home")
                
                HomeUserView()
                    .padding()
                
 
                HStack {
                    Text("Followers")
                        .padding(.leading)
                        .font(AppStyle.shared.mainHeaderFont)
                    Spacer()
                }
                // Random followers
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 10) {
                        ForEach(cats) { cat in
                            HomeItemHGrid(
                                imageURL: cat.imageURL,
                                name: cat.name
                            )
                            .containerRelativeFrame(.horizontal, count: 3, spacing: 10)
                        }
                    }
                }
                .frame(height: 100)
                .safeAreaPadding(.horizontal, 16)

                HStack {
                    Text("My Cat quotes")
                        .padding()
                        .font(AppStyle.shared.mainHeaderFont)
                    Spacer()
                }

                HomeQuotesItemHGrid(user: user)
            }
        }
        .task {
            if cats.isEmpty {
                await loadCats()
            }
        }
    }
    // API manager, loading cats-followers
    private func loadCats() async {
        var result: [HomeCatItem] = []

        for _ in 0..<10 {
            do {
                let image = try await CatImageAPI.shared.fetchRandomImage()
                if let url = URL(string: image.url) {
                    result.append(
                        HomeCatItem(
                            imageURL: url,
                            name: CatNames.random()
                        )
                    )
                }
            } catch {
                print("Cat load error:", error)
            }
        }
        cats = result
    }
}

#Preview {
    HomeView()
        .environmentObject(UserProfile())
}
