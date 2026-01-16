import SwiftUI

struct QuoteItemView: View {

    let text: String

    var body: some View {
        Text("\(text)")
            .font(AppStyle.shared.textFont)
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.blue.opacity(0.15))
            .cornerRadius(16)
            .padding(.horizontal)
    }
}

#Preview {
    QuoteItemView(text: "Very very long Sample text that should cover 2 lines")
}
