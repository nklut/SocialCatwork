import SwiftUI

struct HomeQuotesItemHGrid: View {

    @ObservedObject var user: UserProfile
    @State private var newQuoteText: String = ""

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 12) {
                    ForEach(user.quotes) { quote in
                        QuoteItemView(text: quote.text)
                    }

                    addQuoteView
                }
            }
        }
    }

    private var addQuoteView: some View {
        VStack(spacing: 8) {
            TextField("Add new quote", text: $newQuoteText)
                .textFieldStyle(.roundedBorder)

            Button("Post") {
                guard !newQuoteText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                user.addQuote(newQuoteText)
                newQuoteText = ""
            }
            .font(.caption)
        }
        .padding()
        .background(Color.gray.opacity(0.15))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}


#Preview {
    let user = UserProfile(
        name: "Preview User",
        quotes: [
            UserQuote(text: "Cats"),
            UserQuote(text: "Cats rule"),
            UserQuote(text: "Cats rule the world")
        ]
    )

    HomeQuotesItemHGrid(user: user)
        .padding()
}
