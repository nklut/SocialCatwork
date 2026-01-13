import SwiftUI

struct FeedView: View {

    let items = 1...100
    let columns: [GridItem] = [
        GridItem(.flexible())
    ]

    var body: some View {

        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .padding()
                Spacer()
            }
            .overlay(
                Text("Feed")
                    .font(AppStyle.shared.labelFont)
            )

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
