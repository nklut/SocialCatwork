import SwiftUI

struct HomeQuotesItemHGrid: View {

    @ObservedObject var user: UserProfile
    @State private var newQuoteText: String = ""

    var body: some View {
        VStack(spacing: 12) {
            List {
                ForEach(user.quotes) { quote in
                    QuoteItemView(text: quote.text)
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                user.removeQuote(quote)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
                addQuoteView
                    .listRowSeparator(.hidden)
            }
            .listStyle(.plain)
        }
    }

    private var addQuoteView: some View {
        VStack(spacing: 8) {
            TextField("Add new quote", text: $newQuoteText)
                .padding()
                .background(AppStyle.shared.itemBackground)
                .cornerRadius(16)

            Button("Post") {
                guard !newQuoteText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                user.addQuote(newQuoteText)
                newQuoteText = ""
            }
        }
    }
}



#Preview {
    let user = UserProfile(
        name: "Preview User",
        quotes: [
            UserQuote(text: "Cats"),
            UserQuote(text: "Cats rule"),
            UserQuote(text: "Very very long Cat text that should cover 2 lines for the frame testing")
        ]
    )

    HomeQuotesItemHGrid(user: user)
}
