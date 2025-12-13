import SwiftUI

struct FeedView: View {
    
    @State private var catAPI = CatAPI.shared
    @State private var catImageAPI = CatImageAPI.shared
    
    @State private var factText: String = ""
    @State private var imageUrl: String?
    
    let items = 1...20
    let columns: [GridItem] = [
        GridItem(.flexible())
    ]
    let subs = 10
    
    var body: some View {
        
        HStack {
            Image("logo")
                .resizable()
                .frame(width: 40, height: 40, alignment: .leading)
                .padding()
            Spacer()
        }
        .overlay(
            Text("Feed")
                .font(AppStyle.shared.labelFont)
                .padding()
        )
        Spacer()
        
        Text(factText)
        
        if let url = imageUrl, let imageURL = URL(string: url) {
            AsyncImage(url: imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 300)
            } placeholder: {
                ProgressView()
            }
        } else {
            Text("Нажми кнопку, чтобы загрузить фото")
        }
        
        Button("Get info") {
            Task {
                if let fact = await catAPI.fetchFact() {
                    print("Hey")
                    factText = fact.fact
                } else {
                    factText = "Ошибка загрузки данных"
                }
            }
        }
        
        Button("Get img") {
            
            Task {
                do {
                    let img = try await catImageAPI.fetchRandomImage()
                    imageUrl = img.url
                } catch {
                    print("Ошибка:", error)
                }
            }
            
        }
        
        ScrollView {
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(items, id: \.self) { item in
                    FeedItemVGrid(item: item, subs: subs)
                }
            }
            .padding()
        }
        Spacer()
        
    }
}

#Preview {
    FeedView()
}
