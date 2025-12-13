import SwiftUI

struct homeItemVGrid: View {
    
    @State private var backgroundColor = Color.random
    
    let item: Int
    let subs: Int
    

    
    var body: some View {
        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 100, height: 100, alignment: .leading)
                Spacer()
            }
            .padding(.bottom, 20)
            HStack {
                Text("Cat Name")
                    .font(AppStyle.shared.labelFont)
                Spacer()
            }
            .padding(.bottom, 10)
            HStack{
                Image(systemName: "person")
                Text(String(subs))
                Text("Subs")
                Spacer()
            }
        }
        .padding(.all, 20)
        .background(backgroundColor) // Optional: Give the background a color
        .cornerRadius(16) // Optional: Round the background as well
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(backgroundColor, lineWidth: 3) // Draw the rounded border with a specified color and width
        )
    }
}

#Preview {
    homeItemVGrid(item: 10, subs: 120)
}
