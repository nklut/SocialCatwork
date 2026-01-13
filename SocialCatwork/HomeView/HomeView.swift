import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 40, height: 40, alignment: .leading)
                    .padding()
                Spacer()
            }
            .overlay(
                Text("Home")
                    .font(AppStyle.shared.labelFont)
                    .padding()
            )
            Spacer()
        }
    }
}

#Preview {
    HomeView()
}
