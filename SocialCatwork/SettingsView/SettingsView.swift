import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var isNotificationsSoundOn: Bool
    
    @State private var userName: String = "Current name"
    @State private var showResetPassword: Bool = false
    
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
                UserImagePicker()
                Text("Username: \(userName)")
                HStack {
                    Button("Reset password") {
                        showResetPassword = true
                    }
                    .padding(.trailing, 15)
                    .sheet(isPresented: $showResetPassword) {
                        ResetPasswordView()
                    }
                }
            }
        }
        
        Text("User settings: Picture, name, username, password")
        Spacer()
        
    }
}

#Preview {
    SettingsView(isNotificationsSoundOn: .constant(true))
}



