import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @EnvironmentObject var user: UserProfile
    @State private var showResetPassword = false
    
    var body: some View {
        VStack{
            HeaderView(screenName: "Settings")
            
            Form {
                // Shows current colorShema
                Section {
                    Text("Color schema: \(colorScheme)")
                }
                
                // User Settings
                Section {
                    Text("User settings")
                        .font(AppStyle.shared.subHeaderFont)
                    
                    // User avatar image picker
                    UserImagePicker(imageData: $user.userImage)
                    
                    TextField("Username", text: $user.name)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                    // Followers placeholder due to no real backend
                    Stepper(
                        "Followers: \(user.followersCount)",
                        value: $user.followersCount,
                        in: 0...1_000_000
                    )
                    
                    // Password reset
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



