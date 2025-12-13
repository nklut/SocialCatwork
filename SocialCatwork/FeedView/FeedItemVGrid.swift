import SwiftUI

struct FeedItemVGrid: View {
    
    @State private var backgroundColor = Color.random
    
    let item: Int
    let subs: Int
    

    
    var body: some View {
        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 100, height: 100, alignment: .leading)
                VStack {
                    HStack{
                        Text("Cat Name")
                            .font(AppStyle.shared.textFont)
                        Spacer()
                    }
                    HStack{
                        Image(systemName: "person")
                        Text(String(subs))
                            .font(AppStyle.shared.textFont)
                        Text("Subs")
                            .font(AppStyle.shared.textFont)
                        Spacer()
                    }
                }
            }
            
            Text("Here goes random cat quote")
                .font(AppStyle.shared.mainHeaderFont)
            
            
            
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

extension Color {
    static var random: Color {
        return Color(
            red: Double.random(in: 0...1),
            green: Double.random(in: 0...1),
            blue: Double.random(in: 0...1)
        )
    }
}

#Preview {
    FeedItemVGrid(item: 10, subs: 120)
}
