import SwiftUI

struct HomeQuotesItemHGrid: View {

    @ObservedObject var user: UserProfile
    @State private var newQuoteText: String = ""

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            
            // Show quotes saved in User Defaults
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 12) {
                    ForEach(user.quotes) { quote in
                        QuoteItemView(text: quote.text)
                            .padding(.horizontal)
                    }
                    addQuoteView
                }
            }
        }
    }
    
    // Post new quote and save to User Defaults
    private var addQuoteView: some View {
        VStack(spacing: 8) {
            TextField("Add new quote", text: $newQuoteText)
                .textFieldStyle(.plain)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(AppStyle.shared.itemBackground)
                .cornerRadius(16)
                .padding(.horizontal)

            Button("Post") {
                guard !newQuoteText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                user.addQuote(newQuoteText)
                newQuoteText = ""
            }
            .font(AppStyle.shared.textFont)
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
