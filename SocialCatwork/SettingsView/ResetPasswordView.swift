import SwiftUI

struct ResetPasswordView: View {

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var repeatPassword = ""

    @State private var errorMessage: String?

    @Binding var isPresented: Bool

    var body: some View {
        VStack(spacing: 16) {

            Text("Reset password")
                .font(AppStyle.shared.subHeaderFont)

            SecureField("Current password", text: $currentPassword)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
                .background(RoundedRectangle(cornerRadius: 16).stroke(AppStyle.shared.itemBackground))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.continue)

            SecureField("New password", text: $newPassword)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
                .background(RoundedRectangle(cornerRadius: 16).stroke(AppStyle.shared.itemBackground))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.continue)

            SecureField("Repeat new password", text: $repeatPassword)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
                .background(RoundedRectangle(cornerRadius: 16).stroke(AppStyle.shared.itemBackground))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
            
            // Shows specific error while changing password
            if let errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.footnote)
            }
            
            // Resets the User password or shows the specified error
            Button {
                resetPassword()
            } label: {
                Text("Reset password")
                    .frame(maxWidth: .infinity, maxHeight: 30)
                    .font(AppStyle.shared.textFont)
                    .clipShape(Capsule())
                    .contentShape(Rectangle())
            }

            Spacer()
        }
        .padding()
    }

    // Defines error
    private func resetPassword() {
        guard let storedPassword = KeychainManager.shared.load("userPassword") else {
            errorMessage = "No saved password"
            return
        }

        guard currentPassword == storedPassword else {
            errorMessage = "Current password is incorrect"
            return
        }

        guard !newPassword.isEmpty else {
            errorMessage = "New password can't be empty"
            return
        }

        guard newPassword == repeatPassword else {
            errorMessage = "Passwords do not match"
            return
        }

        KeychainManager.shared.save(newPassword, for: "userPassword")
        isPresented = false
    }
}
