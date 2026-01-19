import SwiftUI

struct HomeUserView: View {
    
    @EnvironmentObject var user: UserProfile
    
    var body: some View {
        
        // User data
        VStack {
            HStack {
                Text("Me")
                    .font(AppStyle.shared.mainHeaderFont)
                Spacer()
            }
            // Image stored in User Defaults. Can be changed in Settings
            HStack {
                if let data = user.userImage,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .frame(width: 100, height: 100)
                }
                // Name stored in User Defaults. Can be changed in Settings
                Text(user.name)
                    .font(AppStyle.shared.subHeaderFont)
                Spacer()
            }
            // Followers amount stored in User Defaults.
            // Can be changed in Settings(placeholder due to absence of actual backend)
            HStack {
                Text("Followers: \(user.followersCount)")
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
