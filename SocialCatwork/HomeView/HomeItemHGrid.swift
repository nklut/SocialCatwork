import SwiftUI

struct HomeItemHGrid: View {

    let imageURL: URL
    let name: String

    var body: some View {
        
        // Get random Image from API
        VStack(spacing: 8) {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: 80, height: 80)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                case .failure:
                    Image(systemName: "photo")

                @unknown default:
                    EmptyView()
                }
            }
            // Get random name from cats list
            Text(name)
                .font(AppStyle.shared.textFont)
        }
    }
}

#Preview {
    HomeItemHGrid(
        imageURL: URL(string: "https://cdn2.thecatapi.com/images/MTY3ODIyMQ.jpg")!,
        name: "Milo"
    )
    .padding()
}
