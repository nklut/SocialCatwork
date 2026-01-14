import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var isNotificationsSoundOn: Bool
    
    @EnvironmentObject var user: UserProfile
    @State private var showResetPassword = false
    
    var body: some View {
        HStack {
            Image("logo")
                .resizable()
                .frame(width: 40, height: 40, alignment: .leading)
                .padding()
            Spacer()
        }
        .overlay(
            Text("Settings")
                .font(AppStyle.shared.labelFont)
                .padding()
        )
        Spacer()
        
        Form {
            Section {
                Text("Color schema: \(colorScheme)")
            }
            
            Section {
                Toggle("Notification sound", isOn: $isNotificationsSoundOn)
            }
            
            Section {
                Text("User settings")
                    .font(.headline)

                // Фото пользователя
                UserImagePicker(imageData: $user.userImage)

                // Имя пользователя
                TextField("Username", text: $user.name)
                    .textInputAutocapitalization(.words)

                // Подписчики (пример редактирования)
                Stepper(
                    "Followers: \(user.followersCount)",
                    value: $user.followersCount,
                    in: 0...1_000_000
                )

                // Сброс пароля
                Button("Reset password") {
                    showResetPassword = true
                }
                .sheet(isPresented: $showResetPassword) {
                    ResetPasswordView(isPresented: $showResetPassword)
                }
            }

        }
        Spacer()
        
    }
}

#Preview {
    SettingsView(isNotificationsSoundOn: .constant(true))
        .environmentObject(
            UserProfile(
                name: "Preview User",
                followersCount: 123,
                userImage: UIImage(systemName: "person.circle")?.pngData()
            )
        )
}



