import SwiftUI

struct LoginView: View {
    
    @State private var login = ""
    @State private var password = ""
    @State private var showSignUpView: Bool = false
    @EnvironmentObject var auth: LoginManager
    
    var body: some View {
              
        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .padding()
                
                Spacer()
                
                HStack {
                    Image(systemName: "person")
                    Button("Sign-up") {
                        showSignUpView = true
                    }
                    .padding(.trailing, 15)
                    .sheet(isPresented: $showSignUpView) {
                        SignUpView()
                    }
                }
                
            }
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
            
            Button("Login") {
                //print("Loged in with login: \(login) and password: \(password)")
                auth.userLogin(login: login, password: password)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, )
            .font(AppStyle.shared.textFont)
            .disabled(login.isEmpty || password.isEmpty)
            .background(.elementsBackground)
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .buttonStyle(.bordered)
         
            Spacer()
        }
    }
}

#Preview {
    LoginView()
}
