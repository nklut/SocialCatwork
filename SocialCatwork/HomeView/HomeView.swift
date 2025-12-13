import SwiftUI

struct HomeView: View {
    
    let items = 1...20
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    let subs = 10
    
    
    var body: some View {
        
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
        
        ScrollView {
            HStack{
                Text("You")
                    .padding(.leading)
                    .font(AppStyle.shared.mainHeaderFont)
                Spacer()
            }
            .padding(.all, 10)
            
            homeItemVGrid(item: 10, subs: 10)
                .padding(.all, 10)
            
            HStack{
                Text("Following")
                    .padding(.leading)
                    .font(AppStyle.shared.mainHeaderFont)
                Spacer()
            }
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(items, id: \.self) { item in
                    homeItemVGrid(item: item, subs: subs)
                }
            }
            .padding()
        }
        
        
    }
}


#Preview {
    HomeView()
}
