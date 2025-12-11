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
        Text("Login")
        TextField("", text: $login)
            .textFieldStyle(.roundedBorder)
            .font(AppStyle.shared.textFont)
        //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
            .padding(.horizontal)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.continue)
        
        Text("Password")
        SecureField("", text: $password)
            .textFieldStyle(.roundedBorder)
            .font(AppStyle.shared.textFont)
        //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
            .padding(.horizontal)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.done)
        VStack {
            Button("Sign Up") {
                auth.userSignUp(login: login, password: password)
                print(auth.isUserExist)
                if auth.isUserExist {
                    showAccountAlert = true
                }
            }
            .frame(maxWidth: .infinity)
            .font(AppStyle.shared.textFont)
            .disabled(login.isEmpty || password.isEmpty)
            .background(.elementsBackground)
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .buttonStyle(.bordered)
            .alert("You already have an account", isPresented: $showAccountAlert) {
                Button("OK", role: .cancel) {
                    dismiss()
                }
            }
        }
        .padding()
        Spacer()
        
    }
}

#Preview {
    SignUpView()
}
