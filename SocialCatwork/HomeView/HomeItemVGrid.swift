import SwiftUI

struct HomeItemVGrid: View {
    
    @State private var backgroundColor = Color.random
    
    let item: FeedItem  // Принимаем FeedItem
    
    var body: some View {
        VStack {
            HStack {
                if let url = URL(string: item.imageUrl) {
                    AsyncImage(url: url) { image in
                        image.resizable()
                             .aspectRatio(contentMode: .fill)
                             .frame(width: 100, height: 100)
                             .clipped()
                    } placeholder: {
                        Color.gray.frame(width: 100, height: 100)
                    }
                } else {
                    Color.gray.frame(width: 100, height: 100)
                }
                Spacer()
            }
            .padding(.bottom, 20)
            
            HStack {
                Text(item.name)
                    .font(AppStyle.shared.labelFont)
                Spacer()
            }
            .padding(.bottom, 10)
            
            HStack{
                Image(systemName: "person")
                Text(String(item.subscribers))
                Text("Subs")
                Spacer()
            }
        }
        .padding(.all, 20)
        .background(backgroundColor)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(backgroundColor, lineWidth: 3)
        )
    }
}

#Preview {
    HomeItemVGrid(item: FeedItem(name: "Cat Name", subscribers: 120, imageUrl: "https://cdn2.thecatapi.com/images/1dc.png", quote: "Random cat fact"))
}
