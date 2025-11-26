import SwiftUI

struct LoginView: View {
    
    @State private var login = ""
    @State private var password = ""
    
    var body: some View {
        
        VStack {
            TextField("Login", text: $login)
                .textFieldStyle(.roundedBorder)
                .font(.system(size: 20, weight: .regular))
                //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.default)
                .submitLabel(.continue)
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
                .font(.system(size: 20, weight: .regular))
            //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.default)
                .submitLabel(.done)
            
            Button("Login") {
                print("Loged in with login: \(login) and password: \(password)")
                
            }
            .font(.system(size: 20, weight: .semibold))
            .disabled(login.isEmpty || password.isEmpty)
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
