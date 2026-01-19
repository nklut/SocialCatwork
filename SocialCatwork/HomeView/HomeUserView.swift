import SwiftUI

struct HomeUserView: View {
    
    @EnvironmentObject var user: UserProfile
    
    var body: some View {
        VStack {
            HStack {
                Text("Me")
                    .font(AppStyle.shared.mainHeaderFont)
                Spacer()
            }
            HStack {
                if let data = user.userImage,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .frame(width: 100, height: 100)
                }
                Text(user.name)
                    .font(AppStyle.shared.subHeaderFont)
                Spacer()
            }
            HStack {
                Text("Followers: \(user.followersCount)")
                    .padding(.horizontal)
                    .font(AppStyle.shared.textFont)
                Spacer()
            }
        }
    }
}

#Preview {
    let user = UserProfile(
        name: "Sample Username",
        followersCount: 128,
        userImage: UIImage(systemName: "person.circle.fill")?.pngData()
    )

    HomeUserView()
        .environmentObject(user)
}
