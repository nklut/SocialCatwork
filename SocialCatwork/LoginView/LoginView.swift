import SwiftUI

struct LoginView: View {
    
    @State private var login = ""
    @State private var password = ""
    @State private var showSignUpView: Bool = false
    @State private var showPassAlert: Bool = false
    @State private var showSignUpAlert: Bool = false
    
    @EnvironmentObject var auth: LoginManager
    
    var body: some View {
              
        VStack {
            HStack {
                Image("logo")
                    .resizable()
                    .frame(width: 40, height: 40, alignment: .leading)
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
            .overlay(
                Text("Log in")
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
                Button("Login") {
                    
                    auth.userLogin(login: login, password: password)
                    
                    if auth.isUserExist && !auth.isPassCorrect {
                        showPassAlert = true
                    }
                    
                    if !auth.isUserExist {
                        showSignUpAlert = true
                    }
                    
                }
                .frame(maxWidth: .infinity)
                .font(AppStyle.shared.textFont)
                .disabled(login.isEmpty || password.isEmpty)
                .background(.elementsBackground)
                .foregroundStyle(.white)
                .clipShape(Capsule())
                .buttonStyle(.bordered)
                .alert("Account not found", isPresented: $showSignUpAlert) {
                    HStack {
                        Button("Yes") {
                            showSignUpView = true
                        }
                        .sheet(isPresented: $showSignUpView) {
                            SignUpView()
                        }
                        
                        Button("Cancel", role: .cancel) {}
                    }
                } message: {
                    Text("You dont have an account yet. Want to create one?")
                }
                .alert("Wrong password", isPresented: $showPassAlert) {
                    Button("OK", role: .cancel) { }
                }
            }
            .padding()
            
            Spacer()
        }
    }
}

#Preview {
    LoginView()
}
