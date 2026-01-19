import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @EnvironmentObject var user: UserProfile
    @State private var showResetPassword = false
    
    var body: some View {
        VStack{
            HeaderView(screenName: "Settings")
            
            Form {
                Section {
                    Text("Color schema: \(colorScheme)")
                }
                
                Section {
                    Text("User settings")
                        .font(AppStyle.shared.subHeaderFont)
                    
                    UserImagePicker(imageData: $user.userImage)
                    
                    TextField("Username", text: $user.name)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                    
                    Stepper(
                        "Followers: \(user.followersCount)",
                        value: $user.followersCount,
                        in: 0...1_000_000
                    )
                    
                    Button("Reset password") {
                        showResetPassword = true
                    }
                    .sheet(isPresented: $showResetPassword) {
                        ResetPasswordView(isPresented: $showResetPassword)
                    }
                }
                
            }
            .scrollContentBackground(.hidden)
            .background(.white)
            
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(
            UserProfile(
                name: "Preview User",
                followersCount: 123,
                userImage: UIImage(systemName: "person.circle")?.pngData()
            )
        )
}



