import SwiftUI

struct QuoteItemView: View {

    let text: String

    var body: some View {
        HStack {
            Text("\(text)")
                .font(AppStyle.shared.textFont)
            Spacer()
        }
        Divider()
    }
}

#Preview {
    QuoteItemView(text: "Very very long Sample text that should cover 2 lines of random text")
}
