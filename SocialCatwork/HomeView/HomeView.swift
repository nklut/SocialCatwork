import SwiftUI

struct HomeView: View {
    
    let columns = [
        GridItem(.flexible())
    ]
    
    @State private var quote: String = ""
    @State private var quotes: [String] = []
    
    var body: some View {
        
        ScrollView {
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
                
                HStack {
                    Text("Me")
                        .padding()
                        .font(AppStyle.shared.mainHeaderFont)
                    Spacer()
                }
                
                HomeUserView()
                
                
                HStack {
                    Text("Followers")
                        .padding(.leading)
                        .font(AppStyle.shared.mainHeaderFont)
                    Spacer()
                }
                
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 10) {
                        ForEach(0..<10, id: \.self) { _ in
                            HomeItemHGrid()
                                .containerRelativeFrame(.horizontal, count: 3, spacing: 10)
                        }
                    }
                }
                .frame(height: 100)
                .safeAreaPadding(.horizontal, 16)
            }
            
            TextField("New Quote", text: $quote)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("Post") {
                guard !quote.isEmpty else { return }
                quotes.append(quote)
                quote = ""
            }
            
            
            HStack {
                Text("My Cat quotes")
                    .padding(.leading)
                    .font(AppStyle.shared.mainHeaderFont)
                Spacer()
            }
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(0..<10, id: \.self) { _ in
                        HomeQuotesItemHGrid()
                    }
                }
                .padding(.horizontal)
            }
            .safeAreaPadding(.vertical, 16)
        }
        Spacer()
    }
}

#Preview {
    HomeView()
        .environmentObject(UserProfile())
}
