import SwiftUI

struct SignUpView: View {
    
    @State private var login = ""
    @State private var password = ""
    @State private var showAccountAlert: Bool = false
    @Environment(\.dismiss) private var dismiss
    
    @StateObject private var auth = LoginManager()
    
    var body: some View {
        HStack {
            Image("logo")
                .resizable()
                .frame(width: 40, height: 40, alignment: .leading)
                .padding()
            Spacer()
        }
        .overlay(
            Text("Sign Up")
                .font(AppStyle.shared.labelFont)
                .padding()
        )
        Spacer()
        TextField("Login", text: $login)
            .textFieldStyle(.roundedBorder)
            .font(AppStyle.shared.textFont)
            .background(RoundedRectangle(cornerRadius: 16).stroke(AppStyle.shared.itemBackground))
            .padding(.horizontal)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.continue)
        
        SecureField("Password", text: $password)
            .textFieldStyle(.roundedBorder)
            .font(AppStyle.shared.textFont)
            .background(RoundedRectangle(cornerRadius: 16).stroke(AppStyle.shared.itemBackground))
            .padding(.horizontal)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.done)
        
        // Creates User login data if absent. Stored in User Defaults due to backend absence
        VStack {
            Button {
                auth.userSignUp(login: login, password: password)
                print(auth.isUserExist)
                if auth.isUserExist {
                    showAccountAlert = true
                }
            } label: {
                Text("Sign up")
                    .frame(maxWidth: .infinity, maxHeight: 30)
                    .font(AppStyle.shared.textFont)
                    .clipShape(Capsule())
                    .contentShape(Rectangle())
            }
            .disabled(login.isEmpty || password.isEmpty)
            .alert("You already have an account", isPresented: $showAccountAlert) {
                Button("OK", role: .cancel) {
                    dismiss()
                }
            }
        }
        Spacer()
    }
}

#Preview {
    SignUpView()
}
