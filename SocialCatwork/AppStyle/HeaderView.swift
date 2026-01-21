import SwiftUI

struct HeaderView: View {
    
    @State var screenName: String
    
    // Header for different App Views
    var body: some View {
        HStack {
            Image("logo")
                .resizable()
                .frame(width: 40, height: 40)
                .padding()
            Spacer()
        }
        .overlay(
            Text(screenName)
                .font(AppStyle.shared.labelFont)
        )
    }
}

#Preview {
    HeaderView(screenName: "Feed")
}
