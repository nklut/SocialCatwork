import SwiftUI

struct HomeItemHGrid: View {
    
    
    
    var body: some View {
        VStack {
            Image("logo")
                .resizable()
                .frame(width: 40, height: 40)
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        }
    }
}

#Preview {
    HomeItemHGrid()
}
