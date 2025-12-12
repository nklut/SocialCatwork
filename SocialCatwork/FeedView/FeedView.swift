import SwiftUI

struct FeedView: View {
    
    @State private var catAPI = CatAPI.shared
    @State private var catImageAPI = CatImageAPI.shared
    
    @State private var factText: String = ""
    @State private var imageUrl: String?
    
    var body: some View {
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
    }
}

#Preview {
    FeedView()
}
