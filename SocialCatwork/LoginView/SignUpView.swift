import SwiftUI

struct SignUpView: View {
    
    @State private var login = ""
    @State private var password = ""
    @StateObject private var auth = LoginManager()
    
    var body: some View {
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
        
        Button("Sign Up") {
            //print("Loged in with login: \(login) and password: \(password)")
            auth.userSignUp(login: login, password: password)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, )
        .font(AppStyle.shared.textFont)
        .disabled(login.isEmpty || password.isEmpty)
        .background(.elementsBackground)
        .foregroundStyle(.white)
        .clipShape(Capsule())
        .buttonStyle(.bordered)
    }
}

#Preview {
    SignUpView()
}
