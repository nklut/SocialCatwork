import SwiftUI

struct FeedView: View {

    let items = 1...100
    let columns: [GridItem] = [
        GridItem(.flexible())
    ]

    var body: some View {

        VStack {
            HeaderView(screenName: "Feed")
            
            // Random subscribers got from API
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(items, id: \.self) { _ in
                        FeedItemVGrid()
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    FeedView()
}
