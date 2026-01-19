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
                
                Image(systemName: "person")
                // Signup button calls the sign-up view
                Button("Sign-up") {
                    showSignUpView = true
                }
                .padding(.trailing, 15)
                .sheet(isPresented: $showSignUpView) {
                    SignUpView()
                }
            }
            .overlay(
                Text("Log in")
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
            VStack {
                // Login button, active when fields not empty
                // If user non-exists calls sign-up
                Button {
                    auth.userLogin(login: login, password: password)
                    
                    if auth.isUserExist && !auth.isPassCorrect {
                        showPassAlert = true
                    }
                    
                    if !auth.isUserExist {
                        showSignUpAlert = true
                    }
                    
                } label: {
                    Text("Login")
                        .frame(maxWidth: .infinity, maxHeight: 30)
                        .font(AppStyle.shared.textFont)
                        .clipShape(Capsule())
                        .contentShape(Rectangle())
                }
                .disabled(login.isEmpty || password.isEmpty)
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
            Spacer()
        }
    }
}

#Preview {
    LoginView()
}
